#!/usr/bin/env bash
set -euo pipefail

repository="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
temporary="$(mktemp -d)"
trap 'rm -rf "$temporary"' EXIT

fake_bin="${temporary}/bin"
install_dir="${temporary}/stack"
docker_log="${temporary}/docker.log"
python_log="${temporary}/python.log"
mkdir -p "$fake_bin"

cat > "${fake_bin}/docker" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
printf '%q ' "$@" >> "$FAKE_DOCKER_LOG"
printf '\n' >> "$FAKE_DOCKER_LOG"
EOF
chmod +x "${fake_bin}/docker"

cat > "${fake_bin}/python3" <<'EOF'
#!/usr/bin/env bash
printf 'called\n' >> "$FAKE_PYTHON_LOG"
exit 99
EOF
chmod +x "${fake_bin}/python3"

PATH="${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$install_dir" \
    --download-only \
    --yes > "${temporary}/install.log"

for file in \
  docker-compose.yml \
  docker-compose.arm64.yml \
  docker-compose.recommender.yml \
  docker-compose.twitch.yml \
  .env.example \
  .env \
  scripts/install-stack.sh \
  scripts/bootstrap-env.sh \
  scripts/bootstrap-garage.sh \
  scripts/initialize-stack.sh \
  scripts/run-stack-init.sh \
  scripts/setup-stack.sh \
  scripts/validate-stack.sh; do
  test -s "${install_dir}/${file}"
done

grep -q '^compose version ' "$docker_log"
grep -q 'compose .*config -q ' "$docker_log"
grep -q '\[install\] Download-only complete\.' "${temporary}/install.log"
test ! -e "$python_log"

downloader_access_key="$(grep '^DOWNLOADER_S3_ACCESS_KEY=' "${install_dir}/.env" | cut -d= -f2-)"
downloader_secret_key="$(grep '^DOWNLOADER_S3_SECRET_KEY=' "${install_dir}/.env" | cut -d= -f2-)"
remote_login_token="$(grep '^YOUTUBE_REMOTE_LOGIN_INTERNAL_TOKEN=' "${install_dir}/.env" | cut -d= -f2-)"
bilibili_session_key="$(grep '^BILIBILI_SESSION_ENCRYPTION_KEY=' "${install_dir}/.env" | cut -d= -f2-)"
[[ "$downloader_access_key" =~ ^GK[0-9a-f]{24}$ ]]
[[ "$downloader_secret_key" =~ ^[0-9a-f]{64}$ ]]
[[ "$remote_login_token" =~ ^[A-Za-z0-9_-]{64}$ ]]
[[ "$bilibili_session_key" =~ ^[A-Za-z0-9_-]{64}$ ]]

if grep -q 'docker-compose.recommender.yml' "$docker_log"; then
  echo "the recommender must not be added unless asked" >&2
  exit 1
fi
grep -Fxq 'RECOMMENDER_ENABLED=false' "${install_dir}/.env"
if grep -q 'docker-compose.twitch.yml' "$docker_log"; then
  echo "Twitch must not be added unless asked" >&2
  exit 1
fi
grep -Fxq 'TWITCH_ENABLED=false' "${install_dir}/.env"
grep -Fxq 'TYPETYPE_SERVER=go' "${install_dir}/.env"
grep -Fxq 'COMPOSE_FILE=docker-compose.yml' "${install_dir}/.env"
grep -Fq 'docker compose up -d' "${temporary}/install.log"
test ! -e "${install_dir}/docker-compose.go.yml"

run_install() {
  PATH="${fake_bin}:${PATH}" \
  FAKE_DOCKER_LOG="$docker_log" \
  FAKE_PYTHON_LOG="$python_log" \
    bash "${repository}/scripts/install-stack.sh" \
      --source-dir "$repository" \
      "$@" \
      --download-only \
      --yes
}

kotlin_install_dir="${temporary}/kotlin-stack"
mkdir -p "$kotlin_install_dir"
cp "${repository}/.env.example" "${kotlin_install_dir}/.env"
printf 'TYPETYPE_SERVER=kotlin\nTYPETYPE_SERVER_IMAGE=ghcr.io/typetype-video/typetype-server:1.22.0\n' >> "${kotlin_install_dir}/.env"
printf 'services: {}\n' > "${kotlin_install_dir}/docker-compose.go.yml"
run_install --dir "$kotlin_install_dir" > "${temporary}/kotlin-update.log"
grep -q 'Moving to the Go server' "${temporary}/kotlin-update.log"
grep -Fxq 'TYPETYPE_SERVER=go' "${kotlin_install_dir}/.env"
if grep -q '^TYPETYPE_SERVER_IMAGE=' "${kotlin_install_dir}/.env"; then
  echo "the Kotlin server image must not stay in .env" >&2
  exit 1
fi
test ! -e "${kotlin_install_dir}/docker-compose.go.yml"
run_install --dir "$kotlin_install_dir" > "${temporary}/go-update.log"
if grep -q 'Moving to the Go server' "${temporary}/go-update.log"; then
  echo "a Go install must not be told again that it moves to Go" >&2
  exit 1
fi

if run_install --dir "${temporary}/old-version-stack" --version 1.20.0 > "${temporary}/old-version.log" 2>&1; then
  echo "a release before 1.21.0 has no Go server and must be refused" >&2
  exit 1
fi
if run_install --dir "${temporary}/server-option-stack" --server kotlin > "${temporary}/server-option.log" 2>&1; then
  echo "--server is gone and must be refused" >&2
  exit 1
fi

pinned_go_dir="${temporary}/pinned-go-stack"
run_install --dir "$pinned_go_dir" --version 1.21.0 > "${temporary}/pinned-go.log"
grep -Fxq 'TYPETYPE_VERSION=1.21.0' "${pinned_go_dir}/.env"
printf 'TYPETYPE_GO_SERVER_IMAGE=ghcr.io/typetype-video/typetype-server-go:latest\n' >> "${pinned_go_dir}/.env"
run_install --dir "$pinned_go_dir" > /dev/null
grep -Fxq 'TYPETYPE_GO_SERVER_IMAGE=' "${pinned_go_dir}/.env"

twitch_install_dir="${temporary}/twitch-stack"
: > "$docker_log"
PATH="${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$twitch_install_dir" \
    --twitch \
    --download-only \
    --yes > "${temporary}/twitch-install.log"

grep -q 'compose .*docker-compose.twitch.yml .*config -q ' "$docker_log"
grep -Fxq 'TWITCH_ENABLED=true' "${twitch_install_dir}/.env"
grep -Fxq 'COMPOSE_FILE=docker-compose.yml:docker-compose.twitch.yml' "${twitch_install_dir}/.env"
grep -Fq 'COMPOSE_TWITCH_FILE=docker-compose.twitch.yml ./scripts/run-stack-init.sh' \
  "${temporary}/twitch-install.log"

: > "$docker_log"
PATH="${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$twitch_install_dir" \
    --download-only \
    --yes > "${temporary}/twitch-update.log"

grep -q 'compose .*docker-compose.twitch.yml .*config -q ' "$docker_log"


recommender_install_dir="${temporary}/recommender-stack"
: > "$docker_log"
PATH="${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$recommender_install_dir" \
    --recommender \
    --download-only \
    --yes > "${temporary}/recommender-install.log"

grep -q 'compose .*docker-compose.recommender.yml .*config -q ' "$docker_log"
grep -Fxq 'RECOMMENDER_ENABLED=true' "${recommender_install_dir}/.env"
grep -Fxq 'COMPOSE_FILE=docker-compose.yml:docker-compose.recommender.yml' "${recommender_install_dir}/.env"
grep -Fq 'COMPOSE_RECOMMENDER_FILE=docker-compose.recommender.yml ./scripts/run-stack-init.sh' \
  "${temporary}/recommender-install.log"

: > "$docker_log"
PATH="${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$recommender_install_dir" \
    --download-only \
    --yes > "${temporary}/recommender-update.log"

grep -q 'compose .*docker-compose.recommender.yml .*config -q ' "$docker_log"

pinned_install_dir="${temporary}/pinned-stack"
PATH="${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$pinned_install_dir" \
    --version 1.21.0 \
    --download-only \
    --yes > "${temporary}/pinned-install.log"
grep -Fxq 'TYPETYPE_VERSION=1.21.0' "${pinned_install_dir}/.env"
[[ "$(grep -c '^TYPETYPE_VERSION=' "${pinned_install_dir}/.env")" -eq 1 ]]

if PATH="${fake_bin}:${PATH}" FAKE_DOCKER_LOG="$docker_log" FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" --source-dir "$repository" \
    --dir "${temporary}/pinned-beta" --beta --version 1.15.0 --download-only --yes \
    > "${temporary}/pinned-beta.log" 2>&1; then
  echo "--version must be refused for the beta stack" >&2
  exit 1
fi

install_quietly() {
  PATH="${fake_bin}:${PATH}" FAKE_DOCKER_LOG="$docker_log" FAKE_PYTHON_LOG="$python_log" \
    bash "${repository}/scripts/install-stack.sh" --source-dir "$repository" --download-only --yes "$@"
}

rc_install_dir="${temporary}/rc-stack"
install_quietly --dir "$rc_install_dir" --rc > "${temporary}/rc-install.log"
grep -Fxq 'TYPETYPE_VERSION=rc' "${rc_install_dir}/.env"
install_quietly --dir "$rc_install_dir" > "${temporary}/rc-update.log"
grep -Fq 'Using the stack files of the release candidates (staging)' "${temporary}/rc-update.log"
grep -Fxq 'TYPETYPE_VERSION=rc' "${rc_install_dir}/.env"
install_quietly --dir "$rc_install_dir" --latest > "${temporary}/rc-latest.log"
grep -Fxq 'TYPETYPE_VERSION=' "${rc_install_dir}/.env"
for options in "--rc --version 1.15.0" "--rc --beta" "--latest --rc"; do
  if install_quietly --dir "${temporary}/rc-conflict" $options > "${temporary}/rc-conflict.log" 2>&1; then
    echo "the installer accepted ${options}" >&2
    exit 1
  fi
done

beta_install_dir="${temporary}/beta-stack"
sed -i 's/^RECOMMENDER_ENABLED=true$/RECOMMENDER_ENABLED=false/' "${recommender_install_dir}/.env"
: > "$docker_log"
PATH="${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$recommender_install_dir" \
    --download-only \
    --yes > "${temporary}/recommender-removed-update.log"
if grep -q 'docker-compose.recommender.yml' "$docker_log"; then
  echo "a disabled recommender must stay disabled during updates" >&2
  exit 1
fi
grep -Fxq 'RECOMMENDER_ENABLED=false' "${recommender_install_dir}/.env"
PATH="${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$beta_install_dir" \
    --beta \
    --download-only \
    --yes > "${temporary}/beta-install.log"

grep -Fxq 'YOUTUBE_REMOTE_LOGIN_CALLBACK_ORIGIN=http://typetype-beta-server:8080' \
  "$beta_install_dir/.env"
grep -Fxq 'YOUTUBE_REMOTE_LOGIN_CALLBACK_BASE_URL=http://typetype-beta-server:8080' \
  "$beta_install_dir/.env"
grep -Fxq 'TYPETYPE_API_BASE=http://typetype-beta-server:8080' \
  "$beta_install_dir/.env"
grep -Fxq 'TYPETYPE_SERVER_HOST=typetype-beta-server' "$beta_install_dir/.env"
grep -Fxq 'COMPOSE_FILE=docker-compose.dev.yml' "$beta_install_dir/.env"

beta_recommender_dir="${temporary}/beta-recommender-stack"
PATH="${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$beta_recommender_dir" \
    --beta \
    --recommender \
    --download-only \
    --yes > "${temporary}/beta-recommender-install.log"

grep -Fxq 'TYPETYPE_RECOMMENDER_IMAGE=ghcr.io/typetype-video/typetype-signals-beta:beta' \
  "$beta_recommender_dir/.env"
arm_fake_bin="${temporary}/arm-bin"
mkdir -p "$arm_fake_bin"
cat > "${arm_fake_bin}/uname" <<'EOF'
#!/usr/bin/env bash
printf 'aarch64\n'
EOF
chmod +x "${arm_fake_bin}/uname"
arm_beta_recommender_dir="${temporary}/arm-beta-recommender-stack"
PATH="${arm_fake_bin}:${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$arm_beta_recommender_dir" \
    --beta \
    --recommender \
    --download-only \
    --yes > "${temporary}/arm-beta-recommender-install.log"
grep -Fxq 'TYPETYPE_RECOMMENDER_IMAGE=ghcr.io/typetype-video/typetype-signals-beta:beta-arm64' \
  "$arm_beta_recommender_dir/.env"
sed -i 's#^TYPETYPE_RECOMMENDER_IMAGE=.*$#TYPETYPE_RECOMMENDER_IMAGE=ghcr.io/typetype-video/typetype-signals-beta:beta#' \
  "$arm_beta_recommender_dir/.env"
PATH="${arm_fake_bin}:${fake_bin}:${PATH}" \
FAKE_DOCKER_LOG="$docker_log" \
FAKE_PYTHON_LOG="$python_log" \
  bash "${repository}/scripts/install-stack.sh" \
    --source-dir "$repository" \
    --dir "$arm_beta_recommender_dir" \
    --beta \
    --download-only \
    --yes > "${temporary}/arm-beta-recommender-update.log"
grep -Fxq 'TYPETYPE_RECOMMENDER_IMAGE=ghcr.io/typetype-video/typetype-signals-beta:beta-arm64' \
  "$arm_beta_recommender_dir/.env"
