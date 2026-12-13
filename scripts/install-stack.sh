#!/usr/bin/env bash
set -euo pipefail

REPO="TypeType-Video/TypeType"
REF="main"
INSTALL_DIR="${HOME}/typetype-stack"
START_STACK=1
SOURCE_DIR=""
BETA_STACK=0
AUTO_APPROVE=0
RECOMMENDER_STACK=0
TWITCH_STACK=0
SERVER_FLAVOR=""
REF_SET=0
TYPETYPE_VERSION=""
IMAGE_CHANNEL=""
# Written by earlier installers; the Go server now follows TYPETYPE_VERSION like the other images.
GO_SERVER_LATEST_IMAGE="ghcr.io/typetype-video/typetype-server-go:latest"
LAST_KOTLIN_SERVER_IMAGE="ghcr.io/typetype-video/typetype-server:1.22.0"
INSTALL_DIR_SET=0
ENV_FILE_CREATED=0
BACKUP_DIR=""
CUSTOM_COMPOSE_FILE=""
RECOMMENDER_COMPOSE_FILE=""
TWITCH_COMPOSE_FILE=""
GO_SERVER_COMPOSE_FILE=""

DEFAULT_DOWNLOADER_S3_ACCESS_KEY="SET_ME_ACCESS_KEY"
DEFAULT_DOWNLOADER_S3_SECRET_KEY="SET_ME_SECRET_KEY"
DEFAULT_YOUTUBE_REMOTE_LOGIN_ENABLED="false"
DEFAULT_YOUTUBE_REMOTE_LOGIN_CALLBACK_ORIGIN="http://typetype-server:8080"
DEFAULT_YOUTUBE_REMOTE_LOGIN_TTL_MS="480000"
DEFAULT_YOUTUBE_REMOTE_LOGIN_MAX_SESSIONS="2"
DEFAULT_YOUTUBE_REMOTE_LOGIN_FRAME_FPS="10"
DEFAULT_YOUTUBE_REMOTE_LOGIN_MAX_FRAME_BYTES="524288"
DEFAULT_BETA_SERVER_HOST="typetype-beta-server"
DEFAULT_BETA_SERVER_URL="http://typetype-beta-server:8080"
PLACEHOLDER_YOUTUBE_REMOTE_LOGIN_INTERNAL_TOKEN="SET_ME_SHARED_SECRET"

is_release_version() {
  [[ "$1" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-rc\.[0-9]+)?$ ]]
}

choose_image_channel() {
  if [[ -n "${IMAGE_CHANNEL}" && "${IMAGE_CHANNEL}" != "$1" ]]; then
    echo "[install] Use only one of --version, --rc and --latest" >&2
    exit 1
  fi
  IMAGE_CHANNEL="$1"
}

usage() {
  cat <<'EOF'
TypeType one-line installer (end-user friendly)

Usage:
  bash install-stack.sh [options]

Options:
  --ref <git-ref>       Git ref to download (default: main)
  --version <x.y.z>     Pin every TypeType image to this release (default: latest)
  --rc                  Follow the release candidate images (default ref: staging)
  --latest              Follow the latest release again after --version or --rc
  --dir <path>          Install directory (default: ~/typetype-stack)
  --beta                Install the beta Compose stack only (default ref: dev)
  --yes                 Start Docker automatically without prompts
  --recommender         Add the optional recommender
  --twitch              Add the optional Twitch support (TypeType-Live)
  --server <go|kotlin>  Server to run: go (default for new installs) or kotlin (archived, stops at 1.22.0); kept on updates
  --download-only       Download/update files only, do not start Docker
  --source-dir <path>   Copy files from a local repo path (advanced)
  -h, --help            Show this help

Safety:
  This installer prompts by default. Use --yes for automatic startup.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --ref)
      REF="$2"
      REF_SET=1
      shift 2
      ;;
    --version)
      choose_image_channel version
      TYPETYPE_VERSION="$2"
      shift 2
      ;;
    --rc)
      choose_image_channel rc
      TYPETYPE_VERSION="rc"
      shift
      ;;
    --latest)
      choose_image_channel latest
      shift
      ;;
    --dir)
      INSTALL_DIR="$2"
      INSTALL_DIR_SET=1
      shift 2
      ;;
    --beta)
      BETA_STACK=1
      shift
      ;;
    --yes)
      AUTO_APPROVE=1
      shift
      ;;
    --recommender)
      RECOMMENDER_STACK=1
      shift
      ;;
    --twitch)
      TWITCH_STACK=1
      shift
      ;;
    --server)
      case "${2:-}" in
        go|kotlin) SERVER_FLAVOR="$2" ;;
        *)
          echo "[install] --server takes go or kotlin" >&2
          exit 1
          ;;
      esac
      shift 2
      ;;
    --download-only)
      START_STACK=0
      shift
      ;;
    --source-dir)
      SOURCE_DIR="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ ${BETA_STACK} -eq 1 && ${REF_SET} -eq 0 ]]; then
  REF="dev"
fi

if [[ -n "${IMAGE_CHANNEL}" && ${BETA_STACK} -eq 1 ]]; then
  echo "[install] --version, --rc and --latest choose release images, they cannot be used with --beta" >&2
  exit 1
fi
if [[ "${IMAGE_CHANNEL}" == version ]] && ! is_release_version "${TYPETYPE_VERSION}"; then
  echo "[install] --version looks like 1.15.0 or 1.16.0-rc.1, got ${TYPETYPE_VERSION}" >&2
  exit 1
fi

if [[ ${BETA_STACK} -eq 1 && ${INSTALL_DIR_SET} -eq 0 ]]; then
  INSTALL_DIR="${HOME}/typetype-beta-stack"
fi

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "[install] Missing required command: $1" >&2
    if [[ "$1" == "docker" ]]; then
      echo "[install] Please install Docker + Docker Compose first." >&2
      echo "[install] Quick install (Debian/Ubuntu):" >&2
      echo "[install]   curl -fsSL https://get.docker.com -o get-docker.sh" >&2
      echo "[install]   sudo sh get-docker.sh" >&2
      echo "[install]   sudo usermod -aG docker \$USER" >&2
      echo "[install]   newgrp docker" >&2
      echo "[install] Docs: https://docs.docker.com/get-docker/" >&2
    fi
    exit 1
  fi
}

require_tty() {
  if [[ ! -r /dev/tty ]]; then
    echo "[install] Interactive mode requires a terminal (/dev/tty)." >&2
    echo "[install] Download the script first and run it directly:" >&2
    echo "[install]   curl -fsSL https://raw.githubusercontent.com/${REPO}/${REF}/scripts/install-stack.sh -o install-stack.sh" >&2
    echo "[install]   bash install-stack.sh" >&2
    exit 1
  fi
}

prompt_tty() {
  local out_var="$1"
  local label="$2"
  local default_value="$3"
  local value=""

  read -r -p "${label} [${default_value}]: " value < /dev/tty
  if [[ -z "${value}" ]]; then
    value="${default_value}"
  fi
  printf -v "${out_var}" '%s' "${value}"
}

confirm_tty() {
  local label="$1"
  local answer=""
  read -r -p "${label} [y/N]: " answer < /dev/tty
  [[ "${answer}" =~ ^[Yy]$ ]]
}

generate_hex() {
  local bytes="$1"
  od -An -N "${bytes}" -tx1 /dev/urandom | tr -d '[:space:]'
}

generate_downloader_access_key() {
  printf 'GK%s' "$(generate_hex 12)"
}

generate_downloader_secret_key() {
  generate_hex 32
}

generate_youtube_remote_login_token() {
  generate_hex 32
}

set_env_var() {
  local env_file="$1"
  local key="$2"
  local value="$3"

  if grep -q "^${key}=" "${env_file}"; then
    sed -i "s|^${key}=.*$|${key}=${value}|" "${env_file}"
  else
    printf '%s=%s\n' "${key}" "${value}" >> "${env_file}"
  fi
}

ensure_random_downloader_keys() {
  local env_file="$1"
  local current_access_key
  local current_secret_key
  local generated=0

  current_access_key="$(grep '^DOWNLOADER_S3_ACCESS_KEY=' "${env_file}" | cut -d= -f2- || true)"
  current_secret_key="$(grep '^DOWNLOADER_S3_SECRET_KEY=' "${env_file}" | cut -d= -f2- || true)"

  if [[ -z "${current_access_key}" || "${current_access_key}" == "${DEFAULT_DOWNLOADER_S3_ACCESS_KEY}" ]]; then
    set_env_var "${env_file}" "DOWNLOADER_S3_ACCESS_KEY" "$(generate_downloader_access_key)"
    generated=1
  fi

  if [[ -z "${current_secret_key}" || "${current_secret_key}" == "${DEFAULT_DOWNLOADER_S3_SECRET_KEY}" ]]; then
    set_env_var "${env_file}" "DOWNLOADER_S3_SECRET_KEY" "$(generate_downloader_secret_key)"
    generated=1
  fi

  if [[ ${generated} -eq 1 ]]; then
    echo "[install] Generated unique downloader S3 credentials in ${env_file}"
  fi
}

ensure_env_default() {
  local env_file="$1"
  local key="$2"
  local value="$3"
  local current

  current="$(get_env_var "${env_file}" "${key}")"
  if [[ -z "${current}" ]]; then
    set_env_var "${env_file}" "${key}" "${value}"
  fi
}

ensure_beta_internal_server_env() {
  local env_file="$1"
  local current

  if [[ ${BETA_STACK} -ne 1 ]]; then
    return 0
  fi

  current="$(get_env_var "${env_file}" "YOUTUBE_REMOTE_LOGIN_CALLBACK_ORIGIN")"
  if [[ -z "${current}" || "${current}" == "http://typetype-server:8080" || "${current}" == "http://typetype-beta-stack-typetype-server-1:8080" ]]; then
    set_env_var "${env_file}" "YOUTUBE_REMOTE_LOGIN_CALLBACK_ORIGIN" "${DEFAULT_BETA_SERVER_URL}"
  fi
  current="$(get_env_var "${env_file}" "YOUTUBE_REMOTE_LOGIN_CALLBACK_BASE_URL")"
  if [[ -z "${current}" || "${current}" == "http://typetype-server:8080" || "${current}" == "http://typetype-beta-stack-typetype-server-1:8080" ]]; then
    set_env_var "${env_file}" "YOUTUBE_REMOTE_LOGIN_CALLBACK_BASE_URL" "${DEFAULT_BETA_SERVER_URL}"
  fi
  current="$(get_env_var "${env_file}" "TYPETYPE_API_BASE")"
  if [[ -z "${current}" || "${current}" == "http://typetype-server:8080" || "${current}" == "http://typetype-beta-stack-typetype-server-1:8080" ]]; then
    set_env_var "${env_file}" "TYPETYPE_API_BASE" "${DEFAULT_BETA_SERVER_URL}"
  fi
  current="$(get_env_var "${env_file}" "TYPETYPE_SERVER_HOST")"
  if [[ -z "${current}" || "${current}" == "typetype-server" || "${current}" == "typetype-beta-stack-typetype-server-1" ]]; then
    set_env_var "${env_file}" "TYPETYPE_SERVER_HOST" "${DEFAULT_BETA_SERVER_HOST}"
  fi
}

ensure_youtube_remote_login_env() {
  local env_file="$1"
  local current_token

  ensure_env_default "${env_file}" "YOUTUBE_REMOTE_LOGIN_ENABLED" "${DEFAULT_YOUTUBE_REMOTE_LOGIN_ENABLED}"
  ensure_env_default "${env_file}" "YOUTUBE_REMOTE_LOGIN_CALLBACK_ORIGIN" "${DEFAULT_YOUTUBE_REMOTE_LOGIN_CALLBACK_ORIGIN}"
  ensure_env_default "${env_file}" "YOUTUBE_REMOTE_LOGIN_TTL_MS" "${DEFAULT_YOUTUBE_REMOTE_LOGIN_TTL_MS}"
  ensure_env_default "${env_file}" "YOUTUBE_REMOTE_LOGIN_MAX_SESSIONS" "${DEFAULT_YOUTUBE_REMOTE_LOGIN_MAX_SESSIONS}"
  ensure_env_default "${env_file}" "YOUTUBE_REMOTE_LOGIN_FRAME_FPS" "${DEFAULT_YOUTUBE_REMOTE_LOGIN_FRAME_FPS}"
  ensure_env_default "${env_file}" "YOUTUBE_REMOTE_LOGIN_MAX_FRAME_BYTES" "${DEFAULT_YOUTUBE_REMOTE_LOGIN_MAX_FRAME_BYTES}"

  current_token="$(get_env_var "${env_file}" "YOUTUBE_REMOTE_LOGIN_INTERNAL_TOKEN")"
  if [[ -z "${current_token}" || "${current_token}" == "${PLACEHOLDER_YOUTUBE_REMOTE_LOGIN_INTERNAL_TOKEN}" ]]; then
    set_env_var "${env_file}" "YOUTUBE_REMOTE_LOGIN_INTERNAL_TOKEN" "$(generate_youtube_remote_login_token)"
    echo "[install] Generated internal YouTube remote login token in ${env_file}"
  fi
}

ensure_service_url_env() {
  local env_file="$1"

  ensure_env_default "${env_file}" "DOWNLOADER_SERVICE_URL" "http://typetype-downloader:18093"
  ensure_env_default "${env_file}" "SUBTITLE_SERVICE_URL" "http://typetype-token:8081"
  ensure_env_default "${env_file}" "YOUTUBE_REMOTE_LOGIN_SERVICE_URL" "http://typetype-token:8081"
  ensure_env_default "${env_file}" "YOUTUBE_REMOTE_LOGIN_CALLBACK_BASE_URL" "http://typetype-server:8080"
  ensure_env_default "${env_file}" "TYPETYPE_API_BASE" "http://typetype-server:8080"
  ensure_env_default "${env_file}" "S3_ENDPOINT" "http://garage:3900"
  ensure_env_default "${env_file}" "S3_PUBLIC_ENDPOINT" "http://garage:3900"
  ensure_env_default "${env_file}" "TYPETYPE_SERVER_HOST" "typetype-server"
  ensure_env_default "${env_file}" "TYPETYPE_SERVER_PORT" "8080"
  ensure_env_default "${env_file}" "TYPETYPE_TOKEN_HOST" "typetype-token"
  ensure_env_default "${env_file}" "TYPETYPE_TOKEN_PORT" "8081"
  ensure_env_default "${env_file}" "TYPETYPE_DOWNLOADER_HOST" "typetype-downloader"
  ensure_env_default "${env_file}" "TYPETYPE_DOWNLOADER_PORT" "18093"
}

port_is_listening() {
  local port="$1"
  local port_hex
  local socket_tables=(/proc/net/tcp)
  if [[ -r /proc/net/tcp ]]; then
    [[ ! -r /proc/net/tcp6 ]] || socket_tables+=(/proc/net/tcp6)
    port_hex="$(printf '%04X' "${port}")"
    awk -v port="${port_hex}" '
      NR > 1 && toupper(substr($2, length($2) - 3)) == port && $4 == "0A" { found = 1; exit }
      END { exit found ? 0 : 1 }
    ' "${socket_tables[@]}"
    return
  fi
  (exec 3<>"/dev/tcp/127.0.0.1/${port}") 2>/dev/null
}

require_free_port() {
  ! port_is_listening "$1"
}

get_env_var() {
  local env_file="$1"
  local key="$2"
  grep "^${key}=" "${env_file}" | cut -d= -f2- || true
}

is_valid_port() {
  local port="$1"
  [[ "${port}" =~ ^[0-9]+$ ]] || return 1
  ((port >= 1 && port <= 65535))
}

find_random_free_port() {
  local attempt
  local port
  for ((attempt = 0; attempt < 500; attempt++)); do
    port=$((20000 + (((RANDOM << 15) | RANDOM) % 41000)))
    if require_free_port "${port}"; then
      echo "${port}"
      return
    fi
  done
  echo "[install] No free port found between 20000 and 60999." >&2
  return 1
}

existing_stack_port() {
  local key="$1"
  local service
  local target_port
  local working_dir
  local container
  local published_port

  case "${key}" in
    HOST_PORT_WEB|HOST_PORT_WEB_BETA)
      service="typetype"
      target_port="80"
      ;;
    HOST_PORT_SERVER|HOST_PORT_SERVER_BETA)
      service="typetype-server"
      target_port="8080"
      ;;
    HOST_PORT_TOKEN|HOST_PORT_TOKEN_BETA)
      service="typetype-token"
      target_port="8081"
      ;;
    HOST_PORT_GARAGE_S3|HOST_PORT_GARAGE_S3_BETA)
      service="garage"
      target_port="3900"
      ;;
    HOST_PORT_DOWNLOADER_BETA)
      service="typetype-downloader"
      target_port="18093"
      ;;
    *)
      return 1
      ;;
  esac

  working_dir="$(cd "${INSTALL_DIR}" && pwd)"
  container="$(
    docker ps -a -q \
      --filter "label=com.docker.compose.project.working_dir=${working_dir}" \
      --filter "label=com.docker.compose.service=${service}" \
      | head -n 1
  )"
  [[ -n "${container}" ]] || return 1

  published_port="$(docker port "${container}" "${target_port}/tcp" 2>/dev/null | head -n 1 | awk -F: '{print $NF}')"
  is_valid_port "${published_port}" || return 1
  echo "${published_port}"
}

is_arm64_host() {
  case "$(uname -m)" in
    aarch64|arm64) return 0 ;;
    *) return 1 ;;
  esac
}

compose_command_hint() {
  local command="$1"
  local args="-f ${COMPOSE_NAME}"
  if [[ ${USE_ARM64_OVERRIDE} -eq 1 ]]; then
    args="${args} -f docker-compose.arm64.yml"
  fi
  if [[ ${RECOMMENDER_STACK} -eq 1 ]]; then
    args="${args} -f docker-compose.recommender.yml"
  fi
  if [[ ${TWITCH_STACK} -eq 1 ]]; then
    args="${args} -f docker-compose.twitch.yml"
  fi
  if [[ "${SERVER_FLAVOR}" == "go" ]]; then
    args="${args} -f docker-compose.go.yml"
  fi
  if [[ -n "${CUSTOM_COMPOSE_FILE}" ]]; then
    args="${args} -f docker-compose.override.yml"
  fi
  printf 'docker compose %s --env-file .env %s' "${args}" "${command}"
}

choose_release_channel() {
  if [[ ${BETA_STACK} -eq 1 ]]; then
    return 0
  fi
  local current="" choice="" default_choice=1 version=""
  if [[ -f "${INSTALL_DIR}/.env" ]]; then
    current="$(get_env_var "${INSTALL_DIR}/.env" "TYPETYPE_VERSION")"
  fi
  if [[ -z "${IMAGE_CHANNEL}" && ${AUTO_APPROVE} -eq 0 ]]; then
    if [[ "${current}" == rc ]]; then
      default_choice=2
    elif is_release_version "${current}"; then
      default_choice=3
    fi
    echo "[install] Which TypeType version do you want?"
    echo "[install]   1) The latest release, recommended for everyday use"
    echo "[install]   2) The release candidates, the next version before its release"
    echo "[install]   3) One version that never changes until you pick another one"
    prompt_tty choice "Choose 1, 2 or 3" "${default_choice}"
    case "${choice}" in
      1) IMAGE_CHANNEL=latest ;;
      2) IMAGE_CHANNEL=rc; TYPETYPE_VERSION=rc ;;
      3)
        prompt_tty version "Version, for example 1.15.0" "$(is_release_version "${current}" && echo "${current}")"
        if ! is_release_version "${version}"; then
          echo "[install] The version looks like 1.15.0 or 1.16.0-rc.1, got ${version}" >&2
          exit 1
        fi
        IMAGE_CHANNEL=version
        TYPETYPE_VERSION="${version}"
        ;;
      *) echo "[install] Choose 1, 2 or 3, got ${choice}" >&2; exit 1 ;;
    esac
  fi
  if [[ ${REF_SET} -eq 0 ]] && { [[ "${IMAGE_CHANNEL}" == rc ]] || [[ -z "${IMAGE_CHANNEL}" && "${current}" == rc ]]; }; then
    REF="staging"
    echo "[install] Using the stack files of the release candidates (staging)"
  fi
}

choose_recommender() {
  if [[ ${RECOMMENDER_STACK} -eq 1 ]]; then
    return 0
  fi
  if [[ -f "${INSTALL_DIR}/.env" && "$(get_env_var "${INSTALL_DIR}/.env" "RECOMMENDER_ENABLED")" == "true" ]]; then
    RECOMMENDER_STACK=1
    return 0
  fi
  if [[ ${AUTO_APPROVE} -eq 1 ]]; then
    return 0
  fi
  echo "[install] Optional: the recommender lets each user pick the algorithm of their home page."
  echo "[install] It needs about 2 GB of memory and 1 GB of disk, and downloads a language model on first start."
  if confirm_tty "Add the recommender?"; then
    RECOMMENDER_STACK=1
  fi
}

ensure_recommender_env() {
  local env_file="$1"
  if [[ ${RECOMMENDER_STACK} -eq 0 ]]; then
    return 0
  fi
  set_env_var "${env_file}" "RECOMMENDER_ENABLED" "true"
  if [[ ${BETA_STACK} -eq 1 ]]; then
    local existing_image
    existing_image="$(get_env_var "${env_file}" "TYPETYPE_RECOMMENDER_IMAGE")"
    if [[ -z "${existing_image}" \
      || "${existing_image}" == "ghcr.io/typetype-video/typetype-signals-beta:beta" \
      || "${existing_image}" == "ghcr.io/typetype-video/typetype-signals-beta:beta-arm64" ]]; then
      local beta_image="ghcr.io/typetype-video/typetype-signals-beta:beta"
      if is_arm64_host; then
        beta_image="ghcr.io/typetype-video/typetype-signals-beta:beta-arm64"
      fi
      set_env_var "${env_file}" "TYPETYPE_RECOMMENDER_IMAGE" "${beta_image}"
    fi
  fi
}

init_command_hint() {
  local files=""
  if [[ ${RECOMMENDER_STACK} -eq 1 ]]; then
    files="COMPOSE_RECOMMENDER_FILE=docker-compose.recommender.yml "
  fi
  if [[ ${TWITCH_STACK} -eq 1 ]]; then
    files="${files}COMPOSE_TWITCH_FILE=docker-compose.twitch.yml "
  fi
  printf '%s./scripts/run-stack-init.sh' "${files}"
}

choose_twitch() {
  if [[ ${TWITCH_STACK} -eq 1 ]]; then
    return 0
  fi
  if [[ -f "${INSTALL_DIR}/.env" && "$(get_env_var "${INSTALL_DIR}/.env" "TWITCH_ENABLED")" == "true" ]]; then
    TWITCH_STACK=1
    return 0
  fi
  if [[ ${AUTO_APPROVE} -eq 1 ]]; then
    return 0
  fi
  echo "[install] Optional: Twitch support lets users browse Twitch, watch lives, past broadcasts and clips, and use the chat."
  echo "[install] It adds the TypeType-Live service, which needs about 128 MB of memory."
  if confirm_tty "Add Twitch support?"; then
    TWITCH_STACK=1
  fi
}

# The server is kept from one run to the next in TYPETYPE_SERVER. A new install gets the Go server; an install made
# before that setting existed ran the Kotlin server and keeps it until --server go.
choose_server() {
  local explicit=0
  if [[ -n "${SERVER_FLAVOR}" ]]; then
    explicit=1
  elif [[ ! -f "${INSTALL_DIR}/.env" ]]; then
    SERVER_FLAVOR="go"
  elif [[ "$(get_env_var "${INSTALL_DIR}/.env" "TYPETYPE_SERVER")" == "go" ]]; then
    SERVER_FLAVOR="go"
  else
    SERVER_FLAVOR="kotlin"
  fi
  if [[ "${SERVER_FLAVOR}" != "go" ]] || go_server_image_exists; then
    return 0
  fi
  if [[ ${explicit} -eq 1 ]]; then
    echo "[install] The Go server images start with TypeType 1.21.0: pin 1.21.0 or later, or use --server kotlin." >&2
    exit 1
  fi
  echo "[install] TypeType $(pinned_version) has no Go server image: keeping the Kotlin server."
  SERVER_FLAVOR="kotlin"
}

pinned_version() {
  if [[ "${IMAGE_CHANNEL}" == "version" ]]; then
    echo "${TYPETYPE_VERSION}"
  elif [[ -z "${IMAGE_CHANNEL}" && -f "${INSTALL_DIR}/.env" ]]; then
    get_env_var "${INSTALL_DIR}/.env" "TYPETYPE_VERSION"
  fi
}

# The Go server images carry the TypeType version from 1.21.0 on, like the other images; a beta stack or an image set
# by hand does not depend on it.
go_server_image_exists() {
  local image="" version
  if [[ -f "${INSTALL_DIR}/.env" ]]; then
    image="$(get_env_var "${INSTALL_DIR}/.env" "TYPETYPE_GO_SERVER_IMAGE")"
  fi
  if [[ ${BETA_STACK} -eq 1 || ( -n "${image}" && "${image}" != "${GO_SERVER_LATEST_IMAGE}" ) ]]; then
    return 0
  fi
  version="$(pinned_version)"
  ! is_release "${version}" || release_reaches "${version}" 21
}

is_release() {
  [[ "$1" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
}

# release_reaches <x.y.z> <minor>: whether the release is 1.<minor>.0 or later.
release_reaches() {
  [[ "$1" =~ ^([0-9]+)\.([0-9]+)\. ]] && (( BASH_REMATCH[1] > 1 || (BASH_REMATCH[1] == 1 && BASH_REMATCH[2] >= $2) ))
}

# The Kotlin server has no image after 1.22.0: an install pinned to a later release keeps that one.
ensure_kotlin_server_image() {
  local env_file="$1" image version
  image="$(get_env_var "${env_file}" "TYPETYPE_SERVER_IMAGE")"
  version="$(pinned_version)"
  if is_release "${version}" && release_reaches "${version}" 23; then
    if [[ -z "${image}" ]]; then
      set_env_var "${env_file}" "TYPETYPE_SERVER_IMAGE" "${LAST_KOTLIN_SERVER_IMAGE}"
    fi
  elif [[ "${image}" == "${LAST_KOTLIN_SERVER_IMAGE}" ]]; then
    set_env_var "${env_file}" "TYPETYPE_SERVER_IMAGE" ""
  fi
}

ensure_server_env() {
  local env_file="$1"
  set_env_var "${env_file}" "TYPETYPE_SERVER" "${SERVER_FLAVOR}"
  if [[ "${SERVER_FLAVOR}" != "go" ]]; then
    ensure_kotlin_server_image "${env_file}"
    return 0
  fi
  local image
  image="$(get_env_var "${env_file}" "TYPETYPE_GO_SERVER_IMAGE")"
  if [[ ${BETA_STACK} -eq 1 && ( -z "${image}" || "${image}" == "${GO_SERVER_LATEST_IMAGE}" ) ]]; then
    set_env_var "${env_file}" "TYPETYPE_GO_SERVER_IMAGE" "ghcr.io/typetype-video/typetype-server-go-beta:beta"
  elif [[ ${BETA_STACK} -eq 0 && ( "${image}" == "ghcr.io/typetype-video/typetype-server-go-beta:beta" || "${image}" == "${GO_SERVER_LATEST_IMAGE}" ) ]]; then
    set_env_var "${env_file}" "TYPETYPE_GO_SERVER_IMAGE" ""
  fi
}

ensure_twitch_env() {
  local env_file="$1"
  if [[ ${TWITCH_STACK} -eq 0 ]]; then
    return 0
  fi
  set_env_var "${env_file}" "TWITCH_ENABLED" "true"
  if [[ ${BETA_STACK} -eq 1 && -z "$(get_env_var "${env_file}" "TYPETYPE_LIVE_IMAGE")" ]]; then
    set_env_var "${env_file}" "TYPETYPE_LIVE_IMAGE" "ghcr.io/typetype-video/typetype-live-beta:beta"
  fi
}

choose_stack_port() {
  local env_file="$1"
  local key="$2"
  local fallback="$3"
  local label="$4"
  local configured
  local existing
  configured="$(get_env_var "${env_file}" "${key}")"
  if is_valid_port "${configured}" && [[ ${ENV_FILE_CREATED} -eq 0 ]]; then
    echo "${configured}"
    return
  fi
  if [[ ${ENV_FILE_CREATED} -eq 0 ]] && existing="$(existing_stack_port "${key}")"; then
    set_env_var "${env_file}" "${key}" "${existing}"
    echo "[install] Preserving existing ${label} port ${existing}." >&2
    echo "${existing}"
    return
  fi
  if ! is_valid_port "${configured}"; then
    configured="${fallback}"
  fi
  if require_free_port "${configured}"; then
    set_env_var "${env_file}" "${key}" "${configured}"
    echo "${configured}"
    return
  fi
  local random_port
  random_port="$(find_random_free_port)"
  set_env_var "${env_file}" "${key}" "${random_port}"
  echo "[install] ${label} port ${configured} is in use, using ${random_port} instead." >&2
  echo "${random_port}"
}

fetch_file() {
  local relative_path="$1"
  local out_path="$2"
  local temporary

  mkdir -p "$(dirname "${out_path}")"
  temporary="$(mktemp "${out_path}.tmp.XXXXXX")"

  if [[ -n "${SOURCE_DIR}" ]]; then
    cp "${SOURCE_DIR}/${relative_path}" "${temporary}"
  else
    local base_url="https://raw.githubusercontent.com/${REPO}/${REF}"
    curl -fsSL --retry 3 "${base_url}/${relative_path}" -o "${temporary}"
  fi
  mv "${temporary}" "${out_path}"
}

backup_existing_stack() {
  local env_file="${INSTALL_DIR}/.env"
  local existing=()
  local source
  local timestamp

  shopt -s nullglob
  existing+=("${INSTALL_DIR}"/docker-compose*.yml)
  shopt -u nullglob
  for source in "${env_file}" "${INSTALL_DIR}/nginx.conf" "${INSTALL_DIR}/garage.toml"; do
    [[ -e "${source}" ]] && existing+=("${source}")
  done
  [[ -d "${INSTALL_DIR}/scripts" ]] && existing+=("${INSTALL_DIR}/scripts")
  [[ ${#existing[@]} -gt 0 ]] || return 0

  timestamp="$(date -u +%Y%m%d-%H%M%S)"
  BACKUP_DIR="${INSTALL_DIR}/.typetype-backups/update-${timestamp}"
  mkdir -p "${BACKUP_DIR}"
  chmod 0700 "${INSTALL_DIR}/.typetype-backups" "${BACKUP_DIR}"
  for source in "${existing[@]}"; do
    cp -a "${source}" "${BACKUP_DIR}/"
  done

  if [[ -f "${COMPOSE_FILE}" ]]; then
    local old_args=(-f "${COMPOSE_FILE}")
    if is_arm64_host && [[ -f "${ARM64_COMPOSE_FILE}" ]]; then
      old_args+=(-f "${ARM64_COMPOSE_FILE}")
    fi
    if [[ -f "${INSTALL_DIR}/docker-compose.override.yml" ]]; then
      old_args+=(-f "${INSTALL_DIR}/docker-compose.override.yml")
    fi
    if docker compose "${old_args[@]}" --env-file "${env_file}" config -q 2>/dev/null; then
      docker compose "${old_args[@]}" --env-file "${env_file}" config --images \
        > "${BACKUP_DIR}/resolved-images.txt"
      docker compose "${old_args[@]}" --env-file "${env_file}" images \
        > "${BACKUP_DIR}/running-images.txt" 2>/dev/null || true
    fi
  fi
  echo "[install] Backed up the existing stack to ${BACKUP_DIR}"
}

stage_legacy_garage_config() {
  local legacy_config="${INSTALL_DIR}/garage.toml"

  mkdir -p "${INSTALL_DIR}/.typetype-migration"
  chmod 0700 "${INSTALL_DIR}/.typetype-migration"
  [[ -s "${legacy_config}" ]] || return 0

  cp "${legacy_config}" "${INSTALL_DIR}/.typetype-migration/garage.toml"
  chmod 0600 "${INSTALL_DIR}/.typetype-migration/garage.toml"
  echo "[install] Staged the existing garage.toml for one-time import into the managed config volume."
}

verify_component_versions() {
  local base_url="http://127.0.0.1:${HOST_PORT_WEB_RESOLVED}/api/version"
  local endpoint
  for endpoint in "" "/web" "/server" "/token" "/downloader"; do
    curl -fsS "${base_url}${endpoint}" >/dev/null
  done
}

need_cmd curl
need_cmd docker
if [[ ${AUTO_APPROVE} -eq 0 ]]; then
  require_tty
fi

if ! docker compose version >/dev/null 2>&1; then
  echo "[install] docker compose is required (Docker Compose v2)." >&2
  echo "[install] Please install Docker Desktop / Docker Engine with Compose plugin." >&2
  echo "[install] Quick install (Debian/Ubuntu):" >&2
  echo "[install]   curl -fsSL https://get.docker.com -o get-docker.sh" >&2
  echo "[install]   sudo sh get-docker.sh" >&2
  echo "[install]   sudo usermod -aG docker \$USER" >&2
  echo "[install]   newgrp docker" >&2
  echo "[install] Docs: https://docs.docker.com/compose/install/" >&2
  exit 1
fi

INSTALL_DIR="${INSTALL_DIR/#\~/$HOME}"
mkdir -p "${INSTALL_DIR}"
choose_release_channel

echo "[install] Installing TypeType stack files into: ${INSTALL_DIR}"

if [[ ${BETA_STACK} -eq 1 ]]; then
  COMPOSE_SOURCE="docker-compose.dev.yml"
  COMPOSE_NAME="docker-compose.dev.yml"
else
  COMPOSE_SOURCE="docker-compose.yml"
  COMPOSE_NAME="docker-compose.yml"
fi
COMPOSE_FILE="${INSTALL_DIR}/${COMPOSE_NAME}"
ARM64_COMPOSE_FILE="${INSTALL_DIR}/docker-compose.arm64.yml"
USE_ARM64_OVERRIDE=0
WAIT_TIMEOUT=180

if [[ -s "${INSTALL_DIR}/nginx.conf" ]]; then
  echo "[install] Existing nginx.conf detected; it will be backed up and is no longer mounted by default."
  echo "[install] Keep using it only through an explicit Compose override."
fi
if [[ -s "${INSTALL_DIR}/garage.toml" ]]; then
  echo "[install] Existing garage.toml detected; it will be preserved in the managed config volume."
fi

backup_existing_stack

stage_legacy_garage_config

fetch_file "${COMPOSE_SOURCE}" "${COMPOSE_FILE}"
fetch_file "docker-compose.arm64.yml" "${ARM64_COMPOSE_FILE}"
fetch_file "docker-compose.recommender.yml" "${INSTALL_DIR}/docker-compose.recommender.yml"
fetch_file "docker-compose.twitch.yml" "${INSTALL_DIR}/docker-compose.twitch.yml"
fetch_file "docker-compose.go.yml" "${INSTALL_DIR}/docker-compose.go.yml"
fetch_file ".env.example" "${INSTALL_DIR}/.env.example"
fetch_file "scripts/install-stack.sh" "${INSTALL_DIR}/scripts/install-stack.sh"
fetch_file "scripts/bootstrap-env.sh" "${INSTALL_DIR}/scripts/bootstrap-env.sh"
fetch_file "scripts/bootstrap-garage.sh" "${INSTALL_DIR}/scripts/bootstrap-garage.sh"
fetch_file "scripts/initialize-stack.sh" "${INSTALL_DIR}/scripts/initialize-stack.sh"
fetch_file "scripts/run-stack-init.sh" "${INSTALL_DIR}/scripts/run-stack-init.sh"
fetch_file "scripts/setup-stack.sh" "${INSTALL_DIR}/scripts/setup-stack.sh"
fetch_file "scripts/validate-stack.sh" "${INSTALL_DIR}/scripts/validate-stack.sh"

chmod +x "${INSTALL_DIR}/scripts/install-stack.sh"
chmod +x "${INSTALL_DIR}/scripts/bootstrap-env.sh"
chmod +x "${INSTALL_DIR}/scripts/bootstrap-garage.sh"
chmod +x "${INSTALL_DIR}/scripts/initialize-stack.sh"
chmod +x "${INSTALL_DIR}/scripts/run-stack-init.sh"
chmod +x "${INSTALL_DIR}/scripts/setup-stack.sh"
chmod +x "${INSTALL_DIR}/scripts/validate-stack.sh"

COMPOSE_ARGS=(-f "${COMPOSE_FILE}")
COMPOSE_OVERRIDE_FILE=""
if is_arm64_host; then
  USE_ARM64_OVERRIDE=1
  COMPOSE_OVERRIDE_FILE="${ARM64_COMPOSE_FILE}"
  COMPOSE_ARGS+=(-f "${COMPOSE_OVERRIDE_FILE}")
  echo "[install] ARM64 host detected, using Redis cache override."
fi
choose_recommender
if [[ ${RECOMMENDER_STACK} -eq 1 ]]; then
  RECOMMENDER_COMPOSE_FILE="${INSTALL_DIR}/docker-compose.recommender.yml"
  COMPOSE_ARGS+=(-f "${RECOMMENDER_COMPOSE_FILE}")
  WAIT_TIMEOUT=900
  echo "[install] Recommender added to the stack."
fi
choose_twitch
if [[ ${TWITCH_STACK} -eq 1 ]]; then
  TWITCH_COMPOSE_FILE="${INSTALL_DIR}/docker-compose.twitch.yml"
  COMPOSE_ARGS+=(-f "${TWITCH_COMPOSE_FILE}")
  echo "[install] Twitch support added to the stack."
fi
choose_server
if [[ "${SERVER_FLAVOR}" == "go" ]]; then
  GO_SERVER_COMPOSE_FILE="${INSTALL_DIR}/docker-compose.go.yml"
  COMPOSE_ARGS+=(-f "${GO_SERVER_COMPOSE_FILE}")
  echo "[install] Go server."
else
  echo "[install] Kotlin server: it is archived and stops at 1.22.0, without any more updates. Move to the Go server with --server go: your accounts and data are kept."
fi
if [[ -f "${INSTALL_DIR}/docker-compose.override.yml" ]]; then
  CUSTOM_COMPOSE_FILE="${INSTALL_DIR}/docker-compose.override.yml"
  COMPOSE_ARGS+=(-f "${CUSTOM_COMPOSE_FILE}")
  echo "[install] Custom Compose override detected and preserved."
fi

if [[ ! -f "${INSTALL_DIR}/.env" ]]; then
  cp "${INSTALL_DIR}/.env.example" "${INSTALL_DIR}/.env"
  ENV_FILE_CREATED=1
  echo "[install] Created ${INSTALL_DIR}/.env from .env.example"
fi

case "${IMAGE_CHANNEL}" in
  version)
    set_env_var "${INSTALL_DIR}/.env" "TYPETYPE_VERSION" "${TYPETYPE_VERSION}"
    echo "[install] Pinned the TypeType images to ${TYPETYPE_VERSION}"
    ;;
  rc)
    set_env_var "${INSTALL_DIR}/.env" "TYPETYPE_VERSION" "rc"
    echo "[install] The TypeType images now follow the release candidates"
    ;;
  latest)
    set_env_var "${INSTALL_DIR}/.env" "TYPETYPE_VERSION" ""
    echo "[install] The TypeType images now follow the latest release"
    ;;
esac
ensure_random_downloader_keys "${INSTALL_DIR}/.env"
ensure_youtube_remote_login_env "${INSTALL_DIR}/.env"
ensure_service_url_env "${INSTALL_DIR}/.env"
ensure_beta_internal_server_env "${INSTALL_DIR}/.env"
ensure_recommender_env "${INSTALL_DIR}/.env"
ensure_twitch_env "${INSTALL_DIR}/.env"
ensure_server_env "${INSTALL_DIR}/.env"
"${INSTALL_DIR}/scripts/bootstrap-env.sh"

if [[ ${BETA_STACK} -eq 1 ]]; then
  HOST_PORT_SERVER_RESOLVED="$(choose_stack_port "${INSTALL_DIR}/.env" "HOST_PORT_SERVER_BETA" "18080" "beta API")"
  HOST_PORT_TOKEN_RESOLVED="$(choose_stack_port "${INSTALL_DIR}/.env" "HOST_PORT_TOKEN_BETA" "18081" "beta token")"
  HOST_PORT_WEB_RESOLVED="$(choose_stack_port "${INSTALL_DIR}/.env" "HOST_PORT_WEB_BETA" "18082" "beta frontend")"
  HOST_PORT_GARAGE_S3_RESOLVED="$(choose_stack_port "${INSTALL_DIR}/.env" "HOST_PORT_GARAGE_S3_BETA" "3900" "beta Garage S3")"
  choose_stack_port "${INSTALL_DIR}/.env" "HOST_PORT_DOWNLOADER_BETA" "19093" "beta downloader" >/dev/null
else
  HOST_PORT_SERVER_RESOLVED="$(choose_stack_port "${INSTALL_DIR}/.env" "HOST_PORT_SERVER" "8080" "API")"
  HOST_PORT_TOKEN_RESOLVED="$(choose_stack_port "${INSTALL_DIR}/.env" "HOST_PORT_TOKEN" "8081" "token")"
  HOST_PORT_WEB_RESOLVED="$(choose_stack_port "${INSTALL_DIR}/.env" "HOST_PORT_WEB" "8082" "frontend")"
  HOST_PORT_GARAGE_S3_RESOLVED="$(choose_stack_port "${INSTALL_DIR}/.env" "HOST_PORT_GARAGE_S3" "3900" "Garage S3")"
fi
set_env_var "${INSTALL_DIR}/.env" "DOWNLOADER_S3_PUBLIC_ENDPOINT" "http://localhost:${HOST_PORT_GARAGE_S3_RESOLVED}"

current_origins="$(grep '^ALLOWED_ORIGINS=' "${INSTALL_DIR}/.env" | cut -d= -f2- || true)"
legacy_origins="http://localhost:${HOST_PORT_WEB_RESOLVED},http://localhost:5173"
packaged_origins="http://localhost:8082,http://localhost:5173"
packaged_current_origins="http://localhost:8082,http://127.0.0.1:8082,http://localhost:5173,http://127.0.0.1:5173"
generated_origins="http://localhost:${HOST_PORT_WEB_RESOLVED},http://127.0.0.1:${HOST_PORT_WEB_RESOLVED},http://localhost:5173,http://127.0.0.1:5173"
beta_packaged_origins="http://localhost:18082,http://127.0.0.1:18082,http://localhost:5173,http://127.0.0.1:5173"
if [[ -z "${current_origins}" || "${current_origins}" == "${packaged_origins}" || "${current_origins}" == "${packaged_current_origins}" || "${current_origins}" == "${legacy_origins}" || "${current_origins}" == "${beta_packaged_origins}" ]]; then
  default_origins="${generated_origins}"
else
  default_origins="${current_origins}"
fi
if [[ ${AUTO_APPROVE} -eq 1 ]]; then
  input_origins="${default_origins}"
else
  prompt_tty input_origins "ALLOWED_ORIGINS" "${default_origins}"
fi
if grep -q '^ALLOWED_ORIGINS=' "${INSTALL_DIR}/.env"; then
  sed -i "s|^ALLOWED_ORIGINS=.*$|ALLOWED_ORIGINS=${input_origins}|" "${INSTALL_DIR}/.env"
else
  printf '\nALLOWED_ORIGINS=%s\n' "${input_origins}" >> "${INSTALL_DIR}/.env"
fi

echo "[install] Validating the resolved Compose stack..."
docker compose "${COMPOSE_ARGS[@]}" --env-file "${INSTALL_DIR}/.env" config -q

if [[ ${START_STACK} -eq 0 ]]; then
  echo "[install] Download-only complete."
  [[ ! -s "${INSTALL_DIR}/garage.toml" ]] || echo "[install] The existing garage.toml will be imported on the next Compose startup."
  [[ -z "${BACKUP_DIR}" ]] || echo "[install] Rollback files: ${BACKUP_DIR}"
  echo "[install] Next step: cd ${INSTALL_DIR} && $(init_command_hint) && $(compose_command_hint 'up -d')"
  exit 0
fi

if [[ ${AUTO_APPROVE} -eq 0 ]] && ! confirm_tty "Proceed with Docker pull + startup in ${INSTALL_DIR}?"; then
  echo "[install] Stack files are ready in ${INSTALL_DIR}."
  echo "[install] Docker startup skipped."
  echo "[install] Next step: cd ${INSTALL_DIR} && $(init_command_hint) && $(compose_command_hint 'up -d')"
  exit 0
fi

echo "[install] Pulling Docker images..."
docker compose "${COMPOSE_ARGS[@]}" --env-file "${INSTALL_DIR}/.env" pull

echo "[install] Starting stack..."
COMPOSE_FILE="${COMPOSE_FILE}" \
  COMPOSE_OVERRIDE_FILE="${COMPOSE_OVERRIDE_FILE}" \
  COMPOSE_RECOMMENDER_FILE="${RECOMMENDER_COMPOSE_FILE}" \
  COMPOSE_TWITCH_FILE="${TWITCH_COMPOSE_FILE}" \
  COMPOSE_CUSTOM_FILE="${CUSTOM_COMPOSE_FILE}" \
  "${INSTALL_DIR}/scripts/run-stack-init.sh"
docker compose "${COMPOSE_ARGS[@]}" --env-file "${INSTALL_DIR}/.env" \
  up -d --remove-orphans --wait --wait-timeout "${WAIT_TIMEOUT}"

echo "[install] Bootstrapping Garage..."
(
  cd "${INSTALL_DIR}"
  COMPOSE_FILE="${COMPOSE_FILE}" \
    COMPOSE_OVERRIDE_FILE="${COMPOSE_OVERRIDE_FILE}" \
    COMPOSE_RECOMMENDER_FILE="${RECOMMENDER_COMPOSE_FILE}" \
    COMPOSE_TWITCH_FILE="${TWITCH_COMPOSE_FILE}" \
    COMPOSE_CUSTOM_FILE="${CUSTOM_COMPOSE_FILE}" \
    ./scripts/bootstrap-garage.sh
)

echo "[install] Checking component version endpoints..."
verify_component_versions

echo "[install] Service status:"
docker compose "${COMPOSE_ARGS[@]}" --env-file "${INSTALL_DIR}/.env" ps

echo
echo "Done. Open http://localhost:${HOST_PORT_WEB_RESOLVED}"
echo "Install directory: ${INSTALL_DIR}"
[[ -z "${BACKUP_DIR}" ]] || echo "Rollback files: ${BACKUP_DIR}"
