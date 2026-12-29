# TypeType 1.25.0

## Sponsors

<a href="https://github.com/Toastienergy"><img src="https://github.com/Toastienergy.png?size=128" alt="@Toastienergy" width="64" height="64"></a> <a href="https://github.com/tellur1an"><img src="https://github.com/tellur1an.png?size=128" alt="@tellur1an" width="64" height="64"></a>

Thank u **@Toastienergy**, here every month since July, and **@tellur1an**, who joined in December!

### Want to join them?

[![GitHub Sponsors](https://img.shields.io/badge/GitHub_Sponsors-EA4AAA?style=for-the-badge&logo=githubsponsors&logoColor=white)](https://github.com/sponsors/Priveetee) [![Ko-fi](https://img.shields.io/badge/Ko--fi-FF6433?style=for-the-badge&logo=kofi&logoColor=white)](https://ko-fi.com/typetypevideo) [![Liberapay](https://img.shields.io/badge/Liberapay-F6C915?style=for-the-badge&logo=liberapay&logoColor=black)](https://liberapay.com/TypeType-Video)

## What's new

Send a video to ur TV, scroll through brand new Shorts, and stop seeing the videos u already watched or refused.

## Play on TV

![A video sent from the web to a TV where TypeType was closed](https://raw.githubusercontent.com/TypeType-Video/TypeType/v1.25.0/assets/releases/1.25.0/play-on-tv.webp)

Press **Play on TV**, pick the TV, and the video goes on there from the same second (#509).

- On Android TV, TypeType opens by itself, even when it was closed. Turn on "Open from another screen" once in the settings of the TV.
- On Apple TV, TypeType has to be open.
- The page becomes the remote: pause, skip, position.
- "Play here" brings the video back, from where the TV was.
- It needs TypeType TV 1.1.0 or TypeType for Apple TV 1.1.1. TypeType for Android 1.17.0 and TypeType for iOS 1.7.1 can send videos too.

## Shorts

![Scrolling through Shorts of different shapes on the web](https://raw.githubusercontent.com/TypeType-Video/TypeType/v1.25.0/assets/releases/1.25.0/shorts.webp)

- A new player: one swipe or one notch of the wheel per Short, and the next one is already loaded.
- The feed follows what u watch and what u skip. U can turn this off or clear it in the settings.
- A Short u have seen does not come back.
- Vertical, square, 4:3 and 16:9 videos keep their shape.
- Comments open on the side while the video plays.
- A Short can play again instead of leading to the next one (#518).
- Every Short starts by itself (#514), and blocking a channel no longer stops the feed (#520).

## Home and subscriptions

- Videos u watched, videos u refused and blocked channels no longer come back (#522).
- Home uses ur history from the first visit.
- Music can stay off the home page (#523). It is still in search, subscriptions, history and playlists.
- Subscriptions go back up to 300 videos per channel. The admin chooses how many.

## Player and live streams

- Live streams and replays start in a quality ur connection can follow.
- A busy Twitch chat and Twitch captions no longer freeze the page.
- Subtitles open in a language u read.
- Subtitles and seek bar images are back on the YouTube videos that had lost them.
- The queue stays when u open another video (#519).
- The next video gets ready before the end.
- BiliBili and NicoNico videos no longer stop when their links expire, and NicoNico lives no longer stall.
- The ambient light has a subtle glow (#512).
- Video.js shows the same quality names as YouTube (#513).
- Phones and tablets show a single menu button (#510).

## For self-hosters

Run the installer again to update. Update the server before the apps: opening a closed TV, the new Shorts and the music setting need it.

- Restarting the server no longer cuts live streams or open links. The first start on this version still renews them once.
- Behind a VPN, when YouTube refuses the server, it tries other exits until one works.
- `YOUTUBE_COMMENTS_FALLBACK_PROXY_URL` now covers searches too.
- An admin setting sets the number of videos kept per channel, from 30 to 300. More videos use more memory.
- The optional recommender now picks the Shorts too. `RECOMMENDER_WORKERS` and `RECOMMENDER_PICTURES` tune it, see [the docs](https://typetype-video.github.io/Docs-TypeType/self-hosting/recommender).
- The privacy page says what Shorts, the music setting and Play on TV keep.

---

Come say hi on [Discord](https://discord.gg/SqgqYRFJvW)!

# TypeType 1.24.1

A small update that fixes ur history, the names in comments, and servers stuck behind a slow VPN.

## Fixes

- Removing a video from ur history now removes every time u watched it. Before, only the last one went away and the video came back.
- Comments from some old YouTube channels show their author's name again instead of an empty one.

Both work on the web and in every app, without updating the apps.

## For self-hosters

These two only concern servers that send YouTube through a VPN and let TypeType change its exit:

- When the VPN becomes very slow, the server notices it and moves to another exit by itself. Before, it only moved when YouTube refused the exit.
- After a move, videos work again as soon as YouTube answers, instead of waiting up to ten minutes for the VPN to report its public IP.

Run the installer again to update.

---

If u want to help pay for the servers, there is [Ko-fi](https://ko-fi.com/typetypevideo), [Liberapay](https://liberapay.com/TypeType-Video) or [GitHub Sponsors](https://github.com/sponsors/Priveetee).

# TypeType 1.24.0

With TypeType 1.24.0, u can pause a video for hours and pick it up where u left it, arrange ur sidebar, and hide videos labeled as AI. Ur subscriptions come back faster, and ur phone can queue videos on ur TV.

## Sponsors

Thank u to **@tellur1an**, who just became a sponsor, and to **@Toastienergy**, who has sponsored TypeType every month since July!

> [!TIP]
> ### <ins>TypeType is free, without ads, and it stays that way.</ins>
>
> If u ever feel like supporting it, there is **[Ko-fi](https://ko-fi.com/typetypevideo)**, **[Liberapay](https://liberapay.com/TypeType-Video)** or **[GitHub Sponsors](https://github.com/sponsors/Priveetee)**. It pays for the servers and gives me more time to work on it.

## Playback

- Pause a video, come back much later, and it goes on from the same moment instead of reloading (#494).
- YouTube end screens show up again at the end of a video.
- Live streams from plugins no longer stop after about 30 seconds (#497).
- The player prepares each video once, in the quality it will really start at, so fewer requests go to YouTube.

## Ur subscriptions

- New videos no longer move the list while u browse: a button above the feed offers them.
- The feed no longer stays hours behind when YouTube refuses some channels, and it survives a server restart.
- When the server needs time to fetch everything, a small TV zaps through ur channels and says how long is left. U can leave the page, the server keeps going.

## Make it urs

- Customize the sidebar: reorder the entries and hide the ones u never use (#490). It is saved to ur account.
- Hide videos labeled as AI (#421). YouTube shows that label only on the video page, so TypeType knows a video once someone on ur instance has opened it. The admin turns this on first, then each user chooses.
- See an estimate of the dislikes of a YouTube video, from Return YouTube Dislike. The admin turns it on, and can point it to another server.

## Links and playlists

- Paste a link in the search box and it opens: a video, a channel or a playlist from YouTube, Twitch, BiliBili, NicoNico or TypeType.
- BiliBili and NicoNico lists open as playlists.
- Save to playlist now ticks every playlist that already holds the video, and no longer adds it twice (#493).

## Fixes

- Related videos stay compact in cinema mode (#484).
- Videos u started or saved in a playlist get their missing title, views, date and channel back, even on an instance closed to guests (#498).
- Videos keep their description, tags and date even when YouTube refuses their page to ur server.
- A video that only plays with a YouTube account now says it is unavailable, instead of saying that YouTube blocks ur server and trying again forever.
- Admins can open every bug report again: some old ones did not load.

## For the apps

TypeType TV 1.0.0, TypeType for Android 1.16.0 and TypeType for iOS 1.2.0 need this version for:

- Queueing videos on the TV from ur phone.
- The order of the Library sections, saved to ur account (#491).
- The waiting screen of the subscriptions.

## For self-hosters

- Run the installer again to update. It now writes the Compose files of ur stack in `COMPOSE_FILE`, so a plain `docker compose up -d` always runs the whole stack.
- The installer no longer offers the Kotlin server. An instance that still runs it moves to the Go server and keeps its accounts and data.
- The server uses much less memory on instances with many users, and more of it when its container allows a lot.
- AI labels and dislike estimates are off by default. The privacy page explains what each one stores and sends.

## Thanks

On GitHub:

- @claygorman found and fixed the playlist ticks (#493, [Frontend #147](https://github.com/TypeType-Video/TypeType-Frontend/pull/147)).
- @tellur1an found why plugin lives stopped (#497).
- @therealresonix (#494) and @prelxde (#484) reported the bugs above.
- @Toastienergy (#490, #491) and @303inmyheart (#421) asked for the new options.
- @Toastienergy also noticed that the views of videos in playlists never changed.

On Discord:

- shady0 reported the home page bugs, with screenshots (#498).
- Ryan and ΣЯΛZΣ reported the subscriptions that stayed hours behind.
- Thanks to everyone else who reports bugs there, it really helps.

# TypeType 1.23.0

TypeType 1.23.0 is the first release with a single server, the Go one. Lives go up to 2160p, ur video waits by itself when YouTube blocks the server, u can like, dislike and hide videos, translate YouTube comments, and add SponsorBlock segments without leaving the page. Web, server, token, downloader, Live and Signals are all 1.23.0.

## Why is this update so big?

Yes, the web image got a lot bigger. No, it's not a mistake. There is a new button, trust the process.

Flashing lights behind it: don't click if u have photosensitive epilepsy.

## The Kotlin server is archived

TypeType now has one server, written in Go. It takes the name [TypeType-Server](https://github.com/TypeType-Video/TypeType-Server), and the old one is now [TypeType-Server-Kotlin](https://github.com/TypeType-Video/TypeType-Server-Kotlin), archived.

- **Already on the Go server?** Nothing to do, the image names stay the same.
- **Still on the Kotlin server?** 1.22.0 was its last version. It gets no more updates, security fixes included. Follow [Migrate to the Go server](https://typetype-video.github.io/Docs-TypeType/self-hosting/migrate-to-go): it keeps ur database, accounts and settings.

## When YouTube blocks the server

YouTube sometimes refuses the address an instance uses. Until now, u got an error that blamed the video or ur country.

- The player says that YouTube is blocking the server. If the server can switch to another connection, ur video waits on its thumbnail and starts by itself.
- If it happens while u watch, playback continues from the same moment.
- The server remembers the last connection YouTube accepted and tries it first.

Switching needs a gluetun VPN and two settings, see [When YouTube refuses your address](https://typetype-video.github.io/Docs-TypeType/self-hosting/configuration#youtube-exits). Without them, the player says what is wrong and lets u try again.

## Lives

- YouTube lives play in 1440p and 2160p when YouTube offers them (#482). On a connection too slow for that, the live keeps the automatic quality up to 1080p.
- Rewind a YouTube live in the Video.js player.
- A live that just ended plays while YouTube is still processing its recording.
- Recordings of past lives have their own badge, so u can tell them from a live.
- A Twitch channel u follow that goes live can send a push notification to ur registered devices.

## Ur home page and ur subscriptions

- Like or dislike a video. Ur favorites become ur liked videos. Both stay on ur instance, nothing is sent to YouTube. The home page shows more of what u like and drops what u dislike.
- Remove a video from Continue watching, or hide it from ur subscriptions, from its menu (#480). U can undo it right away, and ur history doesn't change.
- Keep a subscription group out of All subscriptions (#479). Its channels show up only when u open the group.
- The recommender is no longer experimental. It learns from what u dislike, and in the single grid it names the videos u already watched.

## SponsorBlock and comments

- Add a segment, or say if the ones from others are right, with the SponsorBlock button under the video (#487). It goes straight from ur browser to SponsorBlock, which sees ur IP address: TypeType tells u before the first time. U can bring the private ID u already use.
- Translate a YouTube comment or a reply into the language of ur interface, and go back to the original (#409).

## Plugins linked to ur account

A plugin can now act for each person who turns it on, for example to show what they watch on another site.

- Installing one turns it on for nobody. Each user turns it on in Settings > Plugins, after a warning that lists what it hears and the sites it can reach.
- Turning it off, or deleting the account, deletes everything the user gave it. Secrets are stored encrypted.
- For developers: the `typetype-plugin` tool can test these plugins too. See [Plugins for developers](https://typetype-video.github.io/Docs-TypeType/developers/plugins/).

## Fixes

- In Chrome 159, resuming or seeking in a 60 fps H.264 video works again.
- Auto quality no longer stays low on a server too fast to measure.
- Public playlists load all their videos, not only the first 100.
- Sorting and searching the videos of a YouTube channel work again.
- In strict Focus, every video a channel page lists can be played (#431).
- The wheel no longer sends a Video.js submenu all the way to the end (#483).
- The next Short loads ahead with the right account.
- Seeking in a live no longer loops between two segments.
- Suspending an account now signs it out and refuses its sign-in, with a message that says so.

## For self-hosters

- Docker Compose moves to PostgreSQL 17.12, Dragonfly 2.2.0 and Garage 2.6.0.
- `PLUGIN_SECRET_ENCRYPTION_KEY` encrypts what users give to plugins. The stack scripts create it. If u run the server another way, set it by hand and keep it.
- `YOUTUBE_COMMENTS_FALLBACK_PROXY_URL` gives comments a second way out when YouTube refuses only them.
- The recommender now has the same version as the other components.
- The server is built with Go 1.27.5 for its security fixes.
- The privacy page covers everything new in this release.

## Thanks

- @claygorman fixed the preloading of Shorts ([Frontend #145](https://github.com/TypeType-Video/TypeType-Frontend/pull/145)).
- @therealresonix (#482), @Lucyfire (#483) and @Aquarius-Situla (#409, #431) reported or asked for what is above.
- @choerrycola (#479) and @AzuraLemonade (#480) asked for the new ways to hide videos.
- shady0 reported the ended live that didn't play, on Discord.
- @Toastienergy asked for SponsorBlock segments and votes (#487), and sponsors TypeType every month.

# TypeType 1.22.0

TypeType 1.22.0 is the biggest release since the Go server. TypeType now runs plugins, so ur instance can add services beyond YouTube, Bilibili, NicoNico and Twitch, starting with PeerTube. TypeType comes to Kodi, YouTube playback stops falling over after a minute or two, Auto quality follows ur connection, downloads are redone, and u can delete ur account. Web, servers, token, downloader and Live are all 1.22.0.

## Plugins

A plugin adds a whole service to TypeType: its search, home, channels, videos, comments and links. Once installed, the service shows up next to YouTube in the service picker, in search and in Settings, on the web, TV, Android and Kodi apps. A link from that service opens in TypeType like a YouTube link does.

**For viewers**
- Pick a plugin service in the service picker and use it like the others: search, filters, channels, comments, history, playlists, Watch later.
- Plugin videos get readable watch links, their own images, and play from links the instance signs.
- When a plugin or the site behind it fails, the error says which one, instead of a generic "something went wrong". While a stream is retried, the player names the site it is waiting for.

**For admins**
- Plugins are off until u turn them on for the whole server. Nothing changes on ur instance until u do.
- The admin console has a catalog: browse it, install a plugin, update it, or roll back to the previous version. A plugin installs only if its own tests pass on ur server.
- Two catalogs are listed:
  - **Official**: plugins I write and maintain, on by default, starting with **PeerTube 1.0.0**.
  - **Community**: plugins written by others and provided as-is, off until u turn it on. I don't review their code, the sites they reach or how they behave; I only check that the entry is well formed, the source is public and the build is attested. Install them at ur own risk.
- U can add ur own catalog sources.
- Each installed plugin lists its state, its icon and its settings. U see every site it wants to reach and approve them before it can.
- Two plugins can't claim the same links: the console says which plugin already owns a host.
- A plugin that keeps failing is paused on its own, so one broken service never slows down the rest.

**How it stays safe**
- Plugins are WebAssembly. They run in a sandbox with a limit on memory and time.
- A plugin can reach only the sites it lists, through a network client the server guards. It never sees ur users' accounts or tokens.
- What a plugin returns is checked and cleaned before anyone sees it, and its media goes through ur instance like the rest.
- Every plugin in both catalogs is open source with an attested build. That proves where the build comes from, not that the plugin is safe: community plugins are not reviewed.

Read [Plugins](https://typetype-video.github.io/Docs-TypeType/self-hosting/plugins) before u turn them on.

**For developers**
- Start from [TypeType-Plugin-Template](https://github.com/TypeType-Video/TypeType-Plugin-Template). Its CI builds, attests and publishes ur plugin when u push a tag.
- The `typetype-plugin` tool validates a plugin, runs its tests and serves it locally against a real TypeType.
- The protocol, the error codes, publishing and commands for AI agents are in [Plugins for developers](https://typetype-video.github.io/Docs-TypeType/developers/plugins/).
- To list ur plugin in the community catalog, open a pull request on [TypeType-Plugins](https://github.com/TypeType-Video/TypeType-Plugins).

## TypeType for Kodi

TypeType now has a Kodi add-on (#472):

- Sign in with a code: Kodi shows a code and a link, u enter it on ur phone or computer.
- Ur subscriptions, home, history, Watch later, favourites, playlists and search, on every service ur instance offers, plugin services included.
- Videos resume where u stopped, and ur position is saved on the server, so the web, Android and TV apps pick up where Kodi left off.
- YouTube plays with the same SABR playback as the web. Pick a maximum quality; at equal resolution the add-on prefers H.264, which small boxes decode in hardware.
- When YouTube blocks a video, Kodi says why.

It needs Kodi 21 or later and an instance that allows sign-in with a code. The add-on is in beta: [install it](https://github.com/TypeType-Video/TypeType-Kodi) through its repository and updates come by themselves.

## Steadier YouTube playback

On busy instances, YouTube videos could stop after a minute or two with "attestation required", and every resume from that point failed too (#471). I found why: YouTube answers the token service in two sizes, and only the shorter one is fully trusted.

- The token now keeps the answer YouTube accepts, and keeps its YouTube identity until a new one has been checked to play.
- When the server moves to a new VPN exit, it judges that exit on identities made through it, instead of the one it had before.
- Viewers waiting on the same refused resume share one retry with a backoff instead of piling up, and they are let go as soon as YouTube accepts the session.
- SABR plays with the same user agent as the token session, keeps playing when the session store is full, and keeps a waiting segment request where the viewer is.
- A YouTube call that fails on a dropped connection is tried once more before the page shows an error.

## When YouTube blocks a video

When YouTube refuses a video for its own reasons (age limit, members only, private, removed, not in ur country, paid), TypeType no longer shows a generic error. It says why and links to the video on YouTube. The TV shows a code to scan, Android offers Watch on YouTube, and Kodi shows the reason. On an instance that can connect a Google account, age-restricted and members-only videos offer to connect one.

## Quality

- Auto quality follows ur connection. TypeType measures the speed on the media it has already loaded and picks the best quality ur connection can keep up with, instead of a fixed resolution.
- New accounts start on Auto. If u already use TypeType, ur quality setting doesn't change.
- Before ur settings load, the player starts on Auto instead of guessing.

## Downloads

- The download sheet is redone: an Auto choice, then one line per size with its full file size, so u know what u get before it starts. Tyme and Piko keep u company while it runs.
- A failed download can be retried from its sheet, and the job panel shows only once a download starts.
- Downloads fetch eight parts at once, cut parts on the real segment times, and recover from a refused session instead of stopping.
- File names keep their Unicode characters, with an ASCII fallback for players that need one.
- NicoNico and Bilibili audio-only download and play as HLS, natively where the browser can.

## Ur account and ur privacy

- Delete ur account from ur profile page. Everything goes: every profile under it, its history, playlists and settings. Admins can delete an account from the console too.
- The privacy page is rebuilt. It walks through one visit and tells what is stored, what is sent and to whom, each fact with a link to the code that does it. It covers optional features and what an admin can see, reads without an account, and is in French, German and Simplified Chinese.
- Admins can write a privacy notice for their instance; it shows at the top of the privacy page.
- Guests no longer leave watch, progress or search history on the instance.
- TypeType asks AI crawlers and scrapers to stay away.

## On ur other screens

- **TypeType TV 0.10.0**: French, Auto quality up to 4K, plugin services with their videos, the blocked-video messages with a code to scan, and a resume that can start over.
- **TypeType for Android 1.15.0**: French, volume up to 300 percent, Auto quality, plugin services and a default service, trending from that service, and the blocked-video messages.

Both need 1.22.0 on the instance for plugins and the blocked-video messages.

## New

- Seven videos per row on the home grid, on wide screens; smaller screens step down so thumbnails stay readable.
- Hide upcoming YouTube streams in Subscriptions while lives stay (#467).
- Change the hold speed by dragging up or down, like on Android.
- A failed resume offers to start over from the beginning.
- A failed search says why, instead of showing an empty page.
- 1.22 brings its own "what's new" notice.

## Fixes

- SponsorBlock segments at the start of long videos are skipped again. They were read as lasting more than an hour, so they never skipped and their label never left.
- Arrow keys seek while u rewind a Twitch live, and the player controls stay hidden when the chat moves under the cursor (#468).
- The cursor hides with the idle Video.js controls.
- Channel avatars and Short posters load through the instance proxy.
- Channel pages stop at the same archive window as the Kotlin server.
- YouTube streams show their size, taken from the SABR formats.
- The "hide everything" music plays from the instance.
- German says "Vertrauen" for the DeArrow confidence.

## For self-hosters

- Plugins are off by default; see above.
- The server waits for the VPN tunnel instead of giving up after 90 seconds, and before it moves to a new exit.
- googlevideo media in `/proxy` goes through the YouTube proxy.
- Two Go servers starting on the same database no longer deadlock on its schema.

## Thanks

- @tellur1an reported the attestation stalls in #471 and found why a new VPN exit was judged wrong. Thank u!
- shady0 asked for seven videos per row on Discord.
- @Kirk1984 asked for a Kodi add-on (#472).
- @Toastienergy reported the Twitch rewind and arrow-key issues (#468), and sponsors TypeType every month.

# TypeType 1.21.0

TypeType 1.21.0 makes the Go server the default for new installs, lets u control TypeType TV from ur phone, brings Twitch live notifications and saved Twitch VODs, and starts videos faster on the web. Web, server, token, downloader and Live are all 1.21.0.

## The Go server is now the default

- New installs run the Go server. Existing installs keep the server they have; u can move with `--server go` (read [The Go server](https://typetype-video.github.io/Docs-TypeType/self-hosting/go-server) first).
- The Go server is now in beta and carries the TypeType version, so it is 1.21.0 like the rest of the stack.
- The Kotlin server stays available with `--server kotlin`, and everything the Go server writes stays readable by it.

## Control ur TV from ur phone

With TypeType TV 0.9.0 and TypeType for Android 1.14.0 signed in to the same account, the Android app becomes a remote for the TV:

- Move and select with a pad or a touchpad, go back or home, and type a search.
- Play, pause, seek and skip, and turn the volume up, down or off, also with the phone's own volume keys.
- Send a video to the TV with Play on TV in the menu of any video.
- Rename the TV from the phone or from the TV's settings, and wake it from its screensaver.

The remote needs the Go server.

## Twitch

- Get a notification when a followed Twitch channel goes live, in the bell and in Settings, and switch it off per channel, also from the channel's page (#457).
- Save Twitch past broadcasts to playlists, favourites and Watch later (#446).
- When the follow state of a channel cannot be read, the button offers a retry instead of showing "Follow" (#462).

## Faster starts

- The player asks for the stream as soon as u open a video, before the page is drawn.
- hls.js and dash.js load only for the streams that need them, and the Video.js player no longer carries Vidstack.
- NicoNico and Bilibili videos start before their related videos load, and the covers of the playlist panel come after the first frame.

## New

- Tyme and Piko now show while a page loads or fails, a different reaction each time.
- The digit keys seek by position, like on YouTube.
- Escape leaves the search fields.
- The language and theme pickers stay in Settings once u are signed in.

## Fixes

- Turning on animated Twitch emotes no longer crashes WebKit browsers such as Orion (#441).
- No more focus outline around the video in fullscreen (#448).
- Turning off Continue watching also hides the continue row of the home recommendations (#456).
- HDR formats are offered only on an HDR display.
- The watch player stays in place when the related videos arrive, and related videos come before the comments on mobile.
- BiliBili audio-only playback works in Video.js.
- A collaboration video is named after its first channel in search and channel tabs.
- Video titles stay in their original language, and view counts read right.
- The token service renews its YouTube identity before its hourly limit, so playback no longer stops on a busy instance.

## The website

[typetype.video](https://typetype.video) has a new home page. It opens on a comparison of TypeType with the other ways to watch YouTube without YouTube: how fast each one starts a video and what each one supports, with a "How to read this" box under the race that explains what "not counted" and "not played" mean. The rest of the site follows, from the features to "Host your own", and every page now fits a phone.

## Thanks

- @Toastienergy reported the WebKit emote crash, the fullscreen outline, the Continue watching row and the follow button, asked for Twitch live notifications and saved VODs, and sponsors TypeType every month. Thank u!
- @Aquarius-Situla was the first to bring Tyme and Piko into the loading and error screens, in place of the third-party reactions.

If u want to support TypeType, please share it with others! If u want to support it financially, like @Toastienergy does, u can sponsor it through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Every image of this release is 1.21.0, so update them all together. Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.20.0

TypeType 1.20.0 brings a server rewritten in Go, experimental for now and the future of TypeType, starts videos faster, lets u hide watched videos right from ur subscriptions, filters Twitch lives by language, and fixes a long list of things u reported. Web, server, token, downloader and Live are all 1.20.0.

## A new server, in Go (experimental)

TypeType Server now also exists in Go: [TypeType-Server-Go](https://github.com/TypeType-Video/TypeType-Server). It answers the same API with the same database, settings and secrets, so the web, Android and TV apps work with it unchanged.

- Videos start in about 0.6 to 0.9 s, and a seek far ahead plays again in about a second.
- One hour of 1080p playback used 0.55 % of one core and about 245 MB of memory.
- One small static binary, about 30 MB of image.

In the end, TypeType will move to the Go server: once it matches the Kotlin server everywhere, it becomes the default and the Kotlin server is retired. For now it is experimental: the Kotlin server stays the default, and u can switch back any time, since everything the Go server writes stays readable by the Kotlin one. To try it:

```sh
curl -fsSL https://raw.githubusercontent.com/TypeType-Video/TypeType/main/scripts/install-stack.sh | bash -s -- --server go
```

Read [The Go server](https://typetype-video.github.io/Docs-TypeType/self-hosting/go-server) first: requirements, backup, switching back and the manual setup.

## Faster starts

- Hovering a video card already opens its playback session, so the video is ready by the time u click.
- The player asks for the first part of a video as soon as the session is ready, and plays each part while its bytes are still arriving (with the Go server).
- The watch page shows the video first and loads comments, related videos and the rest right after the first frame.
- Videos start in ur chosen quality right away.

## New

- Hide or show watched videos from a button on the Subscriptions page (#442). It uses the same setting as Settings, so it follows ur account on every device.
- Filter Twitch lives by language on the Live page, the categories and the tags, like on twitch.tv. Pick one language or several, and "All languages" brings everything back (#444).

## Fixes

- With watched videos hidden, the Subscriptions page no longer reloads page after page until it shows an error. It now asks only for the progress of new videos, and stops loading by itself when nothing new shows up, with a "Load more" button to keep going (#443).
- With strict Focus, a recent video of an entertainment channel now plays when its channel page lists it. Videos older than ur archive window stay blocked, and the message now says exactly that (#431).
- Twitch past broadcasts resume where u left them, on any device, and an older position from another device no longer overwrites the newer one. A past broadcast u finished starts over again (#447).
- The "connection lost" notice goes away once the server is back, also behind a reverse proxy that answers 404 while the server restarts, and after a laptop or phone wakes up (#449).
- No more white frame around the video in fullscreen after seeking with the keyboard (#448).
- The error and Focus screens of a video follow the light theme instead of staying dark between a light top bar and bottom bar (#445).
- The language flags keep their colours with dark mode extensions such as Noir (#437).

## Documentation and self-hosting

- New page: [The Go server](https://typetype-video.github.io/Docs-TypeType/self-hosting/go-server), in English, French, German, Spanish and Chinese.
- The installer takes `--server go` or `--server kotlin`, and keeps ur choice on updates.
- The TypeType repository now carries TypeType-Live and TypeType-Signals as submodules, and every submodule points at its release, so `git clone --recurse-submodules` gets the whole stack.

## Thanks

- @Toastienergy built the Twitch language filter, and found and explained the VOD progress, reconnect and fullscreen bugs down to the exact lines.
- @jayscovill reported the Subscriptions loop and asked for the watched videos button.
- @Aquarius-Situla fixed the language flags, and reported the light theme screens and the strict Focus case.
- @303inmyheart asked for the Twitch language filter.

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Every image of this release is 1.20.0, so update them all together. Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.19.1

TypeType 1.19.1 fixes seeking with Video.js and the watch page in the light theme. Web, server, token, downloader and live are all 1.19.1.

## Fixes

- Seeking in a YouTube video with Video.js keeps the time and the progress bar on the target while the new part loads, instead of going back to 0:00. Several seeks in a row no longer end at the start.
- The watch page follows the light theme again: only the player stays dark, also with ambient light on.

## Updating

Every image of this release is 1.19.1, so update them all together. Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.19.0

TypeType 1.19.0 makes Video.js the default player, lets u rewind Twitch lives, adds a strict study mode to Focus and a search in the settings. Web, server, token, downloader and Live are all 1.19.0.

## Video.js by default

The Video.js player is now the default for everyone who never picked one. If u chose the classic player, TypeType keeps it; switch any time from the toggle at the top or Settings.

## Twitch

- Rewind a live without leaving the live page, through the past broadcast it records, and come back to the live edge in one click.
- A past broadcast that is still recording says so, and opens where u left its live.
- Audio only for lives and past broadcasts.
- Ad breaks that TypeType strips from the stream are announced, and a small game (snake or memory pairs) keeps u busy while the live comes back.

## Focus

- Strict blocking, off by default: while Focus runs, playback, feeds and channel pages outside ur study group are paused, with a card that says why.
- Add a channel to ur study group right from that card. It unlocks after a 24 hour cooling-off period, and u can cancel before.
- Optional monochrome thumbnails for everything outside ur study group, now also in history and playlists.

Thx @Aquarius-Situla, who built all of it.

## New

- Search the settings from the settings page.
- The recommender can use an OpenAI-compatible `/v1/embeddings` endpoint (llama.cpp, LocalAI, vLLM, OpenAI...) instead of its built-in model, so u can reuse the models u already serve. See [Embeddings from an OpenAI-compatible server](https://typetype-video.github.io/Docs-TypeType/self-hosting/recommender#openai-embeddings).
- Bilibili BV/av and NicoNico sm/so/nm ids in comments, descriptions and danmaku show as "▶ title", and open the video inside TypeType.
- Channel aliases (youtube.com/c/..., /user/...) and YouTube redirect links open inside TypeType.
- Shorts are hidden from YouTube search results by default; turn them back on in Settings.
- Choose when a video counts as watched, hide watched videos from ur subscriptions, and turn off the mini player.
- Auto quality, picked from ur screen.
- The watch page uses the whole screen from 720p to 4K: a bigger player, and recommended videos with readable titles.
- Lemmy, Discord and Support now show in their own colours.

## Fixes

- The light theme is readable on video pages: the player, embeds and Shorts stay dark, the rest follows the theme.
- A server that cannot get YouTube tokens now says why, and names the blocked host in the token logs.
- A YouTube session that YouTube refuses after asking for a reload ends with a clear error, and the player starts a new one by itself.
- With gluetun rotation set up, search, trending, channels and playlists recover after the exit changes, and the request that hit the block is sent again.
- SponsorBlock works on signed-in YouTube playback too.
- Saved videos refresh their title and thumbnail once a day, and playlists repair their missing avatars and thumbnails on their own.
- Bilibili danmaku load faster and no longer slow down the video page.
- Video.js: the controls fit narrow players, long clicks work, and a normal click no longer fast-forwards.
- "The video service is busy" shows only when the server is really busy.
- Downloads say why they failed.
- Marking many videos watched takes one request.

## For admins

- A new internal endpoint resets YouTube's caches and connections after u change the outbound IP yourself. Thx @Aquarius-Situla.
- Provider blocks and 429 refusals are logged in a structured way. Thx @Aquarius-Situla.
- [Token cannot reach YouTube](https://typetype-video.github.io/Docs-TypeType/self-hosting/troubleshooting#token-egress) explains what to check when videos stay on "busy".

## Thx

- @Aquarius-Situla for Focus strict study, the egress reset, the danmaku caching and the provider logs ([Frontend #137](https://github.com/TypeType-Video/TypeType-Frontend/pull/137), [Server #124](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/124), [#125](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/125), [#126](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/126), [#127](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/127), [#128](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/128), [#129](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/129)).
- @Toastienergy for the Twitch rewind idea.

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Every image of this release is 1.19.0, so update them all together. Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance). If u followed the release candidate with `TYPETYPE_VERSION=rc`, u can go back to `latest`.

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.18.0

TypeType 1.18.0 opens an official Discord, brings Twitch and a new Video.js player for every platform, and keeps everything up through server restarts. Web, server, token, downloader and Live are all 1.18.0.

## Discord

TypeType has an official Discord now! Come chat, ask for help and report bugs on [discord.gg/SqgqYRFJvW](https://discord.gg/SqgqYRFJvW). U'll find it next to Lemmy in the app, on typetype.video and in the README, and a small popup shows it once after the update.

## Twitch

- Browse lives, categories and tags, watch lives, past broadcasts and clips, read and send in the chat with emotes, follow channels and link ur Twitch account. It's an optional service, see "Optional: Twitch" in the README.
- Past broadcasts replay their chat and show their game chapters, and ur position is saved like any other video.
- The chat shows the running poll and the pinned message, and with a linked account u can vote right from TypeType.
- A low latency switch in the player settings, like on Twitch: on by default for a delay of a few seconds, off for a steadier stream a bit further behind.
- With a linked account, the Twitch page lists the past broadcasts of the channels u follow and all ur followed channels, live or not, so their replays are one click away.
- The about page shows the Live version next to the other services.

## Video.js

A new player built on Video.js, with a skin for YouTube, BiliBili and NicoNico and a flat one for Twitch. It has everything the classic player has: settings with submenus, every caption style, chapters, SponsorBlock, end screens, audio boost, speed keys, casting and AirPlay, the mini player and ur player colour and seekbar icon. The classic player stays the default; try Video.js from the popup, the toggle at the top or Settings.

## New

- NicoNico and Bilibili lives open on the watch page, and say so when they have not started yet.
- b23.tv links, NicoNico mylists and series, searches, tags and embeds open inside TypeType.
- Focus mode: pick a study group and weekdays, and TypeType fades the rest from the home, the feed and channel pages, per profile.
- Jump to a timecode sent in the danmaku, and undo the jump.
- Bilibili collections and series open as playlists, with their sections and episode counts.

## Staying up

- The server announces restarts and updates. Pages, players and the Twitch chat wait for it and resume by themselves, YouTube playback included.
- HLS and DASH playback survive a short server outage.
- Playback starts with sound when the browser allows it, and on the first click when it does not.

## Fixes

- A finished video replays from the start instead of its last checkpoint.
- YouTube playback refreshes an expired session by itself, no longer bounces back at startup, and keeps the seek target after an error.
- SponsorBlock no longer delays playback, and the player says when it did not answer.
- NicoNico channel pages list their videos again, and NicoNico lives no longer stop after a few seconds.
- A Bilibili live could stay frozen on the classic player.
- An offline Bilibili room no longer fails with a date error.
- A guest changing one setting no longer resets the others.
- The Twitch player no longer restarts when u come back to the tab.
- A video part that arrives damaged no longer freezes the player under an error message: it loads again and playback goes on.
- The chat replay of a past broadcast no longer retries forever, and says when it's not available.
- "Connection to the server lost" and "Reconnecting to the chat" go away as soon as the connection is back, also behind a proxy that buffers the event stream.
- The up next screen stays above the Video.js controls.

## Thx

- @Aquarius-Situla for the playback and Bilibili playlist fixes ([#94](https://github.com/TypeType-Video/TypeType-Frontend/pull/94), [#95](https://github.com/TypeType-Video/TypeType-Frontend/pull/95), [#96](https://github.com/TypeType-Video/TypeType-Frontend/pull/96), [#97](https://github.com/TypeType-Video/TypeType-Frontend/pull/97), [#99](https://github.com/TypeType-Video/TypeType-Frontend/pull/99), [#110](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/110)).

Thx [@Toastienergy](https://github.com/Toastienergy) for testing TypeType so much, and for all the Twitch feedback: polls, low latency, replays and most fixes of this release come from it!

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Every image of this release is 1.18.0, so update them all together. Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance). If u followed the release candidate with `TYPETYPE_VERSION=rc`, u can go back to `latest`.

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.17.1

TypeType 1.17.1 makes YouTube lives start again, tells u when a video is no longer available and skips it in a playlist. Web, server, token and downloader are all 1.17.1.

## Fixes

- YouTube lives play again when YouTube refuses the live client: the server falls back to the session manifest, and its segments are no longer refused.
- A video YouTube no longer serves is shown as unavailable instead of a generic playback error.
- In a playlist, an unavailable video is skipped after a few seconds instead of stopping the playlist.
- Apps can tell the server they left a video, so it frees the playback session right away instead of after about 4 minutes. The Android app does it from 1.13.0-beta.4.

## Updating

Every image of this release is 1.17.1, so update them all together. Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.17.0

TypeType 1.17.0 brings creator end screens, an ambient light around the player and a Courses tab on channels, and makes YouTube playback recover by itself when YouTube puts the instance on hold. Web, server, token and downloader are all 1.17.0.

## New

- Creator end screens show over the last seconds of a YouTube video: tap a card to open the video, playlist or channel. U can hide them in Settings > Content.
- Ambient light: the watch page takes the colors of the video, in cinema mode too, with spread, blur and intensity sliders. It's experimental and off by default, and it's adapted from [Ambient light for YouTube](https://github.com/WesselKroos/youtube-ambilight) by Wessel Kroos.
- Channels that have courses get a Courses tab.
- Search the comments of a video from the watch page.
- Sort the subscription feed from the oldest video, select several videos to mark them watched, and mark a video watched from its card menu.
- Choose or upload ur own seekbar icon. It follows ur account on the web, Android and TV.
- Loading and error screens show a small set of animated reactions instead of a single picture.

## Player

- One time slider for every player layout: the position only changes when u release it, with the same loading spinner everywhere.
- A video opened at a given time loads straight from there instead of starting at 0 and seeking.
- Playback recovers better from stalls on slow networks, and seeking no longer sends the player into a recovery loop or back in time.
- Seeking on BiliBili no longer forces 1080p and empties the buffer.

## YouTube playback

- A video no longer fails when u resume or seek while YouTube keeps the instance session on hold. The server notices on the first answer, replaces the session and checks the new one, also before anyone runs into it.
- Instances behind a gluetun VPN can let the server move to another exit: it only keeps an exit YouTube accepts and goes back to the last good one otherwise. Set `YOUTUBE_EGRESS_GLUETUN_URL`, `YOUTUBE_EGRESS_GLUETUN_API_KEY` and, to pick the exits, `YOUTUBE_EGRESS_GLUETUN_SERVERS`.
- End screens are still read when playback falls back to the token session.

## Fixes

- YouTube playlists are linked by their list id instead of a full address in the link.
- Channel and live chat avatars, playlist covers, NicoNico images and danmaku emotes load through the instance proxy.
- The watch page no longer re-renders forever during a playlist countdown.
- NicoNico comments are read in their current format.

## Thx

- @Aquarius-Situla for the player work: the unified time slider, loading from the start position, stall recovery and the BiliBili seek fix ([#83](https://github.com/TypeType-Video/TypeType-Frontend/pull/83), [#84](https://github.com/TypeType-Video/TypeType-Frontend/pull/84), [#85](https://github.com/TypeType-Video/TypeType-Frontend/pull/85), [#86](https://github.com/TypeType-Video/TypeType-Frontend/pull/86), [#87](https://github.com/TypeType-Video/TypeType-Frontend/pull/87)).

Thx [@Toastienergy](https://github.com/Toastienergy) for being a real support for TypeType and for testing it so much!

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Every image of this release is 1.17.0, so update them all together. Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.16.1

TypeType 1.16.1 stops the volume from jumping to 100% when u get signed out during a video. Web, server, token and downloader are all 1.16.1.

## Fixes

- When the session ends during a video, the volume stays where it was instead of jumping to 100%, and the next videos keep it too. This fixes [#392](https://github.com/TypeType-Video/TypeType/issues/392).

If ur instance runs over plain HTTP and signs u out after an hour, see [Unexpected sign-outs](https://typetype-video.github.io/Docs-TypeType/self-hosting/troubleshooting#unexpected-sign-outs).

## Thx

- @De-Noir for [#392](https://github.com/TypeType-Video/TypeType/issues/392).

## Updating

Every image of this release is 1.16.1, so update them all together. Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.16.0

TypeType 1.16.0 makes BiliBili and NicoNico start faster and recover by themselves, adds YouTube channel posts and rich comments with images, GIFs and voice replies, and fixes the mini player and phone fullscreen. Web, server, token and downloader are all 1.16.0.

## New

- A Posts tab on YouTube channels, shown as a centered feed.
- Comments show images, GIFs and voice replies, and voice replies play right in the comment.
- Admins can turn on background BiliBili mirror checks, so playback starts on the mirror measured fastest. It stays off unless u turn it on.

## Faster BiliBili and NicoNico

- The watch page asks for the video as soon as the page opens and loads the player at the same time, instead of waiting for the app to start.
- The server prepares the first seconds of the video right after it reads the page, picks the fastest mirror, and fetches the next NicoNico parts while u watch.
- In tests from Europe, NicoNico starts in 3.3 s instead of 3.9 s and seeks in 0.9 s instead of 2.6 s, and the slowest BiliBili starts dropped from 6.5 s to 4.8 s. Far from the instance it's even clearer: with the latency of Hong Kong, BiliBili starts in about 6 s instead of 17 s.
- BiliBili playback comes back by itself after a network cut instead of staying stuck, and no longer freezes forever at the start when the first part arrives very fast.
- NicoNico links that expire during a pause refresh at the same position.
- Covers and avatars from BiliBili load at the size they are shown.

## Fixes

- On phones, the player offers web fullscreen instead of cinema mode. This fixes [#389](https://github.com/TypeType-Video/TypeType/issues/389).
- Coming back from the mini player keeps the position and no longer stutters. This fixes [#381](https://github.com/TypeType-Video/TypeType/issues/381).
- A mini player u moved stays where u put it after fullscreen and window resizes. This fixes [#387](https://github.com/TypeType-Video/TypeType/issues/387).
- YouTube downloads no longer fail halfway with "unexpected EOF": a failed part is retried alone, then the download falls back to one stream. This fixes [#388](https://github.com/TypeType-Video/TypeType/issues/388).
- Signed-in users no longer get a crash ("Maximum update depth exceeded") on the watch page while playing a YouTube playlist.
- NicoNico channel and official video links open again.
- BiliBili blocking the instance is now reported as such, instead of as paid content, and the instance waits before asking BiliBili and NicoNico again.
- Only YouTube, BiliBili and NicoNico are listed as supported services.

## Thx

- @Aquarius-Situla for the reports [#381](https://github.com/TypeType-Video/TypeType/issues/381), [#388](https://github.com/TypeType-Video/TypeType/issues/388) and [#389](https://github.com/TypeType-Video/TypeType/issues/389), and the Simplified Chinese translations.
- @Lucyfire for [#387](https://github.com/TypeType-Video/TypeType/issues/387).

Thx u guys, [@Toastienergy](https://github.com/Toastienergy) and [@crichemond](https://github.com/crichemond), for supporting TypeType!

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Every image of this release is 1.16.0, so update them all together. Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.15.0

TypeType 1.15.0 brings a playback queue on the web, a hold-to-fast-forward speed setting and YouTube subtitles through the server, and fixes progress lost when a BiliBili stream renews, endless loading after a night away and the missing loop toggle. From this release on, every component uses the TypeType version: web, server, token and downloader are all 1.15.0.

## New

- Play next and Add to queue in the menu of every video. The queue shows on the watch page, plays in order and stays after a reload of the tab. This addresses [#377](https://github.com/TypeType-Video/TypeType/issues/377).
- Choose the hold-to-fast-forward speed in Settings > Playback, from 1.5× to 4×, and see it while holding. This addresses [#373](https://github.com/TypeType-Video/TypeType/issues/373).
- Keep the speed u picked for the next videos. This addresses [#369](https://github.com/TypeType-Video/TypeType/issues/369).
- Load YouTube subtitles through the server, with a fallback to the stream track when the fresh one fails. This addresses [#367](https://github.com/TypeType-Video/TypeType/issues/367).
- Open legacy BiliBili AV links and numbers under their BV ID. This addresses [#365](https://github.com/TypeType-Video/TypeType/issues/365).

## Playback

- Switching to audio only and back keeps playing while the new stream gets ready, so the cut is much shorter and the position no longer jumps back or shows 0:00.
- Resume from the current position when a BiliBili stream expires and renews, instead of going back to 0:00 and overwriting the saved progress. This fixes [#374](https://github.com/TypeType-Video/TypeType/issues/374).
- Bring back the loop toggle and hide the duplicate quality menu that came with Vidstack 1.15. This fixes [#370](https://github.com/TypeType-Video/TypeType/issues/370).
- Keep the docked player size while it scrolls out in cinema mode. This fixes [#372](https://github.com/TypeType-Video/TypeType/issues/372).
- Recover YouTube playback when the attestation stays pending, instead of stopping.
- Contain portrait videos in the docked player on WebKit ([#334](https://github.com/TypeType-Video/TypeType/issues/334)), and on the watch page hide and pause the floating player instead of closing it ([#364](https://github.com/TypeType-Video/TypeType/issues/364)).
- Admins of instances outside mainland China can now set a BiliBili CDN region, split large ranges and prefetch them, and skip Akamai mirrors. Everything stays off unless u set it.

## Fixes

- Give up a session refresh that never answers, so the watch page no longer loads forever after a night away. This fixes [#368](https://github.com/TypeType-Video/TypeType/issues/368).
- Search suggestions work on instances with guest access turned off. This fixes [#371](https://github.com/TypeType-Video/TypeType/issues/371).
- Show the like count of a comment when it has no text, like 0 likes. This fixes [#375](https://github.com/TypeType-Video/TypeType/issues/375).
- Blocked videos, channels and keywords no longer show in the subscription feed and the subscription Shorts.
- The menu of a video card always sits at the right edge of the card, even when the title is short. This addresses [#378](https://github.com/TypeType-Video/TypeType/issues/378).

## Thx

- @Aquarius-Situla for the reports [#365](https://github.com/TypeType-Video/TypeType/issues/365), [#368](https://github.com/TypeType-Video/TypeType/issues/368) to [#375](https://github.com/TypeType-Video/TypeType/issues/375), the BiliBili CDN routing and prefetch work and the Simplified Chinese translations.
- @gohoski for [#367](https://github.com/TypeType-Video/TypeType/issues/367), @303inmyheart for [#377](https://github.com/TypeType-Video/TypeType/issues/377), @JamesMowery for [#378](https://github.com/TypeType-Video/TypeType/issues/378), and @Lucyfire for [#376](https://github.com/TypeType-Video/TypeType/issues/376).

Thx u guys, [@Toastienergy](https://github.com/Toastienergy) and [@crichemond](https://github.com/crichemond), for supporting TypeType!

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Versions

There is no TypeType 1.14. Until now each component had its own number, and the server already shipped 1.14.0 and 1.14.1, so 1.15.0 is the first number all components could share.

From now on every component ships with the TypeType version. TypeType 1.15.0 is web 1.15.0, server 1.15.0, token 1.15.0 and downloader 1.15.0, even when a component did not change, so u only need one number. Here is how it works:

- `dev` is where we work. Every push builds the beta images, so beta changes all the time and can break.
- Each component gets a `staging` branch for pre-releases of the next version, like `1.16.0-rc.1`. That's where things get checked before a release.
- When everything is stable together, every component is merged into `main` and tagged with the same version at the same time.
- `latest` only moves on release day, so a pull always gives u a set that was released together. To roll back, set the previous version for every image.

## Updating

Every image of this release is 1.15.0, so update them all together. Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.13.0

TypeType 1.13.0 brings QR code sign-in for TypeType TV, a BiliBili buffer setting and NicoNico ID search, and fixes NicoNico playback, YouTube seeks, BiliBili stalls and videos failing to load after a night away.

## New

- Sign in to TypeType TV by scanning a QR code and confirming on a signed-in phone, with [TypeType TV 0.3.0](https://github.com/TypeType-Video/TypeType-TV/releases/tag/v0.3.0) or later. Admins can turn it off in the admin settings. [Server changes](https://github.com/TypeType-Video/TypeType-Server-Kotlin/compare/d265ca0aa5113ea722e48333d955ba7d2574964b...f3eaacb0566165b395256dbb4bed158a86aaab8f) [Frontend changes](https://github.com/TypeType-Video/TypeType-Frontend/compare/31440fde04fc81aeabe3249ec8e085bfb0df59a9...c516e1618671065790d5187451185a71d66302d9)
- Choose how far ahead BiliBili videos load in Settings > Playback: Saver (8 s), Normal (15 s, the default) or Large (30 s). The buffer grows with the playback speed, up to 120 s. This addresses [#347](https://github.com/TypeType-Video/TypeType/issues/347).
- Open a NicoNico video by typing its ID, like `sm22314266`, in search.

## Playback

- Play NicoNico videos again: whole HLS segments are loaded so the encrypted audio and video decrypt. This fixes [#360](https://github.com/TypeType-Video/TypeType/issues/360). [Player changes](https://github.com/TypeType-Video/TypeType-Player/compare/9888aad46e336b0130f7caf28ef588a44aeb3dab...eb12cdef121be85175a1e32c779dfa6df2391a05)
- Keep YouTube seeks hidden until playback resumes at the target, instead of playing the part before it and then jumping back. This fixes [#351](https://github.com/TypeType-Video/TypeType/issues/351).
- Move the progress bar and the time to a YouTube seek or replay target right away, while the video loads. This follows up on [#357](https://github.com/TypeType-Video/TypeType/issues/357).
- Keep BiliBili gap jumping on after a manual quality change, so a small hole in the buffer no longer freezes playback for good. This addresses [#361](https://github.com/TypeType-Video/TypeType/issues/361).
- Fit vertical videos inside the mini-player on iOS Safari. This addresses [#334](https://github.com/TypeType-Video/TypeType/issues/334).

## Sign-in

- Refresh an expired session before loading a video, comments, search, recommendations or playlists, instead of failing with 401 until the page is reloaded after a night or a sleeping device. This fixes [#362](https://github.com/TypeType-Video/TypeType/issues/362).

## Thx

- @Aquarius-Situla for the detailed NicoNico, BiliBili, YouTube and sign-in reports, and the mini-player fix idea. [#362](https://github.com/TypeType-Video/TypeType/issues/362), [#361](https://github.com/TypeType-Video/TypeType/issues/361), [#360](https://github.com/TypeType-Video/TypeType/issues/360), [#351](https://github.com/TypeType-Video/TypeType/issues/351), [#347](https://github.com/TypeType-Video/TypeType/issues/347), [#334](https://github.com/TypeType-Video/TypeType/issues/334)

Thx u guys, [@Toastienergy](https://github.com/Toastienergy) and [@crichemond](https://github.com/crichemond), for supporting TypeType!

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.12.0

TypeType 1.12.0 brings BiliBili verified badges, a player color setting and subtitles in audio-only mode, and fixes a batch of BiliBili and YouTube playback bugs.

## New

- Show BiliBili verified badges: a yellow lightning for verified people and a blue one for organizations, in search and on channel pages. Verified channels now come first in BiliBili channel search. This addresses [#354](https://github.com/TypeType-Video/TypeType/issues/354). [Extractor changes](https://github.com/TypeType-Video/PipePipeExtractor/compare/631988d64ba4ebddab8a182d2a58cbe1ace7efea...b49ced6760c37d6c68a85fed4173268212c599cf)
- Pick the player color in Settings > Interface: default, white, red, pink, purple, blue, green or orange. It colors the progress bar and the controls, for video and audio-only playback. [Frontend changes](https://github.com/TypeType-Video/TypeType-Frontend/compare/2d8f45e8b4c555c97e59196930db6631a67f156e...80a5e93a182f893bf7b34d505093a76351e48f2c)
- Show subtitles in audio-only mode. This addresses [#342](https://github.com/TypeType-Video/TypeType/issues/342).

## Playback

- Resume a BiliBili media segment from the missing bytes when the CDN cuts it mid-transfer, and switch to another official BiliBili mirror when a range fails or is too slow, instead of answering 500. This addresses [#347](https://github.com/TypeType-Video/TypeType/issues/347). [Server changes](https://github.com/TypeType-Video/TypeType-Server-Kotlin/compare/326e05f956d857839fc87a310ce3ba913d28a779...b75c7cc573f9e756a0a160404860be82818c6943)
- Reload an expired BiliBili stream instead of freezing when seeking or rewinding after a long watch, and use smaller seek buffers. This fixes [#358](https://github.com/TypeType-Video/TypeType/issues/358).
- Keep the BiliBili player when returning from the mini-player instead of reloading it. This fixes [#350](https://github.com/TypeType-Video/TypeType/issues/350).
- Replay a YouTube video from the start after it ends instead of getting stuck. This fixes [#357](https://github.com/TypeType-Video/TypeType/issues/357). [Player changes](https://github.com/TypeType-Video/TypeType-Player/compare/2381ffe51041ec8d4fc7d5ec0f00f6d95f3c874e...9888aad46e336b0130f7caf28ef588a44aeb3dab)
- Land YouTube seeks on the target instead of overshooting and jumping back. This addresses [#351](https://github.com/TypeType-Video/TypeType/issues/351).
- Fit vertical videos in the mini-player instead of showing a large black box. This fixes [#334](https://github.com/TypeType-Video/TypeType/issues/334).

## Server

- Fix a server freeze under load: waiting for an extraction slot no longer blocks the threads that serve requests.
- Load later pages of BiliBili collections instead of failing with 422, and name their uploader. This fixes [#356](https://github.com/TypeType-Video/TypeType/issues/356).

## Thx

- @Aquarius-Situla for the many detailed BiliBili and YouTube player reports. [#358](https://github.com/TypeType-Video/TypeType/issues/358), [#357](https://github.com/TypeType-Video/TypeType/issues/357), [#356](https://github.com/TypeType-Video/TypeType/issues/356), [#354](https://github.com/TypeType-Video/TypeType/issues/354), [#351](https://github.com/TypeType-Video/TypeType/issues/351), [#350](https://github.com/TypeType-Video/TypeType/issues/350), [#347](https://github.com/TypeType-Video/TypeType/issues/347), [#334](https://github.com/TypeType-Video/TypeType/issues/334)
- @AphoticUmbral for asking for subtitles in audio-only mode in [#342](https://github.com/TypeType-Video/TypeType/issues/342).

Thx u guys, [@Toastienergy](https://github.com/Toastienergy) and [@crichemond](https://github.com/crichemond), for supporting TypeType!

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.11.1

TypeType 1.11.1 is a reliability and performance release. NicoNico playback works again, videos start much faster, and the server now handles YouTube bot checks without breaking playback or getting the instance flagged in the first place.

## Playback

- Fix NicoNico playback after NicoNico changed its watch data format. [Extractor changes](https://github.com/TypeType-Video/PipePipeExtractor/compare/705e2649f96e69d7525dac4fa625c60498639f81...631988d64ba4ebddab8a182d2a58cbe1ace7efea)
- Start YouTube videos faster: a warm start now reaches the first frame in about 0.2 s instead of 0.9 s, and a cold start in about 2 s instead of 3.4 s. [Server changes](https://github.com/TypeType-Video/TypeType-Server-Kotlin/compare/e36c464255994c8adcf0ed9d950e533266923c4e...10d72e779ad7b276fc185bb17a1b9316557547ed)
- Prefer warm BiliBili mirror CDNs, which cuts the slowest cold starts from about 9 s to under 4 s.
- Retry a failed media request without clearing the buffer or restarting the video from the beginning. This addresses [#347](https://github.com/TypeType-Video/TypeType/issues/347). [Player changes](https://github.com/TypeType-Video/TypeType-Player/compare/f03a8bcc5fdb040a82e1b50e319d95e628b17f4c...2381ffe51041ec8d4fc7d5ec0f00f6d95f3c874e)
- Keep the requested position when seeking while a video is still loading. This addresses [#321](https://github.com/TypeType-Video/TypeType/issues/321).
- Keep SABR sessions alive when a single segment cannot be fetched, and recover segments that YouTube did not return. This covers [#339](https://github.com/TypeType-Video/TypeType/issues/339) and [#340](https://github.com/TypeType-Video/TypeType/issues/340).
- Cache finished live streams briefly, so replays of past streams no longer run a full extraction on every play.

## YouTube Bot Checks

- Refresh subscription feeds on a timer instead of on every read. TypeType now sends about 12 times fewer requests to YouTube, which was the main reason instances got bot-checked.
- Answer a bot check, a rate limit or an upstream timeout with a clear status (503, 429 or 504) and a `Retry-After` delay instead of a generic 502.
- Pause YouTube requests while the instance is blocked, renew the session once, and resume automatically when the block lifts.
- Rebuild playback sessions after a PO token refresh, so playback recovers instead of failing with 403. [Token changes](https://github.com/TypeType-Video/TypeType-Token/compare/bfcf9b0b909b2fdf72e54e7a4dcbb89e1ea2b2ac...705af3cff7930309cfd323ff78d63703fcbee7c8)
- Warm PO tokens at startup, bound every token request with a timeout, recover from a browser crash, and report token readiness on `/ready`.
- Respect `Retry-After` in the web player, so clients no longer flood a busy server, and tell viewers when a stream is being retried.

## Data and Caching

- Never cache empty or failed channel pages, searches, comments, related videos or Shorts feeds. Keep the last good result when a provider fails. This fixes [#346](https://github.com/TypeType-Video/TypeType/issues/346) for every service.
- Keep a channel's videos in the subscription feed when that channel fails to load.
- Return `200` with an explicit favorite status instead of a `404` for videos that are not favorited. This addresses [#333](https://github.com/TypeType-Video/TypeType/issues/333).
- Turn notifications on or off for every channel in one request, and include the video thumbnail in push notifications.

## Interface and Performance

- Load about 28% less JavaScript on the first page. [Frontend changes](https://github.com/TypeType-Video/TypeType-Frontend/compare/ec6a88af10402a558ddbd861133886696f4ca1af...c7aa23941a1db00800b90e703dfa8b297a4f2255)
- Remove the remote browser YouTube login, which no longer worked, and keep the TV device-code login. This addresses [#250](https://github.com/TypeType-Video/TypeType/issues/250).
- Match the startup loader and page spinner to the light theme. This addresses [#345](https://github.com/TypeType-Video/TypeType/issues/345).
- Stop answering 500 when a client closes a connection early, and stop saving unchanged caption styles.

## Thx

- @Aquarius-Situla for the detailed reports on the proxy, the BiliBili channel cache and the favorite status. [#347](https://github.com/TypeType-Video/TypeType/issues/347), [#346](https://github.com/TypeType-Video/TypeType/issues/346), [#345](https://github.com/TypeType-Video/TypeType/issues/345), [#333](https://github.com/TypeType-Video/TypeType/issues/333)
- @MatthiasGrandl for tracing the SABR recovery bugs. [#339](https://github.com/TypeType-Video/TypeType/issues/339), [#340](https://github.com/TypeType-Video/TypeType/issues/340)
- @AphoticUmbral for reporting the seek issue in [#321](https://github.com/TypeType-Video/TypeType/issues/321).
- @kinouzero for the YouTube login report in [#250](https://github.com/TypeType-Video/TypeType/issues/250).

Thx u guys, [@Toastienergy](https://github.com/Toastienergy) and [@crichemond](https://github.com/crichemond), for supporting TypeType!

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.11.0

TypeType 1.11.0 adds YouTube account linking for TV-backed playback, expands BiliBili channel and playlist tools, and improves recovery after seeks. Authenticated YouTube streams now keep their real video title and channel name in the watch page and history.

## YouTube Accounts and Playback

- Connect YouTube with a TV device-code flow or import an existing session cookie. Sessions are encrypted at rest and refreshed automatically. [Frontend device login](https://github.com/TypeType-Video/TypeType-Frontend/commit/adce8871), [Server changes](https://github.com/TypeType-Video/TypeType-Server-Kotlin/compare/36e1e7d174df9161900c56e118e3543375e60c45...65c25cda709206e6ad06c639484513781c768360), [Token changes](https://github.com/TypeType-Video/TypeType-Token/compare/a5024bb55831d459b644d2733bf8b4296af1ef98...ad3064246552d8c92a7fdd036dd516cdffe90627)
- Use the matching TV player identity and integrity token for authenticated SABR playback, including age-restricted videos.
- Keep the YouTube title and channel name on authenticated video pages and in watch history instead of the generic provider label.
- Recover protected SABR initialization requests and ignore stale playback-position updates after a seek.

## BiliBili

- Browse channel collections and series, search within a channel, and save public playlists. [Frontend #60](https://github.com/TypeType-Video/TypeType-Frontend/pull/60)
- Refresh linked BiliBili sessions automatically, including rotated refresh credentials.
- Preserve BiliBili API paths through the reverse proxy and keep those requests on the intended provider routes.

## Watch and Discovery

- Choose audio-only playback for a playlist and keep playlist controls in sync with the active mode.
- Exclude Shorts from normal video browsing and filter search results for livestreams.
- Render BiliBili danmaku emotes and richer comment text.
- Give video details, related videos, and comments more room on the watch page.
- Preserve playback progress through player reattachment and improve recovery from seek/decode failures. This addresses the black-screen pause reported in [#323](https://github.com/TypeType-Video/TypeType/issues/323).

## Interface and Reliability

- Respect iOS safe areas when TypeType is installed as a web app. [Frontend #64](https://github.com/TypeType-Video/TypeType-Frontend/pull/64)
- Keep the login redirect clear when guest mode is disabled, and hide registration when it is unavailable. [Frontend #61](https://github.com/TypeType-Video/TypeType-Frontend/pull/61)
- Refine Simplified Chinese wording. [Frontend #59](https://github.com/TypeType-Video/TypeType-Frontend/pull/59)
- Retry push deliveries until the client acknowledges them, and invalidate unread-count caches when notification preferences change.
- Parse Unicode whitespace in YouTube Takeout dates.

## Thx

- @Aquarius-Situla for the BiliBili channel tools, account flow, iOS safe-area work, and Simplified Chinese updates. [Frontend #59](https://github.com/TypeType-Video/TypeType-Frontend/pull/59), [#60](https://github.com/TypeType-Video/TypeType-Frontend/pull/60), [#61](https://github.com/TypeType-Video/TypeType-Frontend/pull/61), [#64](https://github.com/TypeType-Video/TypeType-Frontend/pull/64)
- @AphoticUmbral for reporting the seek recovery issue in [#323](https://github.com/TypeType-Video/TypeType/issues/323).

Thx u guys, [@Toastienergy](https://github.com/Toastienergy) and [@crichemond](https://github.com/crichemond), for supporting TypeType!

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.10.0

TypeType 1.10.0 brings an experimental recommender you run yourself, a first version of the YouTube livestream chat, and a player that recovers instead of resetting. It also lands a large batch of community pull requests, a seasonal theme, and the documentation in four languages.

Thx to everyone who reported, tested, translated or sent code. A big part of this release started with a report or a pull request from the community, and I really appreciate the time you put into it.

## Self-Hosted Recommender (experimental)

- Add an experimental, optional recommendation service to the stack. It is off by default, offered by the installer, and a stack without it behaves exactly as before. [#306](https://github.com/TypeType-Video/TypeType/pull/306)
- Build the home feed on the instance from its own data, with an Algorithm page to choose and tune how the feed is built. [Frontend #55](https://github.com/TypeType-Video/TypeType-Frontend/pull/55), [Server #95](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/95)
- Keep it opt-in per profile, store its settings, opinions and choices per profile, and carry them in exports and backups. A refusal stays isolated to the profile that made it.
- Document the service, its install and the algorithm tuning. [Self-hosting guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/recommender), [Algorithm guide](https://typetype-video.github.io/Docs-TypeType/guide/algorithm)
- Treat it as experimental: the algorithms, and the home feed they build, will keep changing. You turn it on per profile, and you can turn it off to go back to the standard home page at any time.

## Live Streams

- Show the YouTube livestream chat beside the player, with the author name, avatar and message. [#297](https://github.com/TypeType-Video/TypeType/issues/297)
- Reconnect on its own when the chat drops, show a skeleton while it connects, and batch incoming messages so the panel stays smooth.
- Release the extractor resources after the chat ends and report the failing stage when it cannot be initialized.

## Playback and Providers

- Keep the player mounted and the position intact when toggling cinema mode. [#295](https://github.com/TypeType-Video/TypeType/issues/295)
- Recover SABR playback instead of resetting it: keep the media mounted during a recovery, wait for the network to come back, and confirm autoplay once the stream resumes.
- Keep YouTube extraction answering under load, pace the videos opened at the provider, and renew the provider session after repeated refusals. [Server #92](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/92)
- Support BiliBili multi-part videos and collections, with episode thumbnails and section tabs in the collection panel. [#294](https://github.com/TypeType-Video/TypeType/issues/294), [Frontend #39](https://github.com/TypeType-Video/TypeType-Frontend/pull/39)
- Support the BiliBili session cookie to unlock 1080p and 4K streams, and fix a channel page returning HTTP 422. [#287](https://github.com/TypeType-Video/TypeType/issues/287), [#286](https://github.com/TypeType-Video/TypeType/issues/286)
- Generate multi-quality DASH manifests so BiliBili plays at full resolution. [Frontend #36](https://github.com/TypeType-Video/TypeType-Frontend/pull/36)
- Normalize the BiliBili session timestamp and recommend the top matching creator in search. [Frontend #46](https://github.com/TypeType-Video/TypeType-Frontend/pull/46), [Frontend #37](https://github.com/TypeType-Video/TypeType-Frontend/pull/37), [Server #90](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/90)
- Improve danmaku: synchronize playback, smooth the animation, support BiliBili bullet comments, move the overlay beneath the control bar, and add a desktop `D` key to toggle them. [Frontend #48](https://github.com/TypeType-Video/TypeType-Frontend/pull/48)

## Watch Page and Playlists

- Add persistent shuffle and a per-playlist choice to hide upcoming videos. [#303](https://github.com/TypeType-Video/TypeType/issues/303)
- Expand the watch metadata to the full width in cinema mode. [Frontend #47](https://github.com/TypeType-Video/TypeType-Frontend/pull/47)
- Stop requesting the recommendation videos nobody is watching yet, and read the notifications once a minute instead of repeatedly. [Frontend #54](https://github.com/TypeType-Video/TypeType-Frontend/pull/54)
- Show a subscription feed being prepared instead of a misleading empty feed, and prepare a card only when the pointer rests on it.
- Prevent the recommended-videos and guest-screen flashes on the watch page, and show a playlist skeleton while the page loads. [Frontend #42](https://github.com/TypeType-Video/TypeType-Frontend/pull/42), [Frontend #38](https://github.com/TypeType-Video/TypeType-Frontend/pull/38)

## Interface and Languages

- Add a system theme mode with a three-way toggle that follows the OS in real time. [Frontend #44](https://github.com/TypeType-Video/TypeType-Frontend/pull/44)
- Add Simplified Chinese to the web app, and the documentation in French, German, Spanish and Simplified Chinese. [Frontend #45](https://github.com/TypeType-Video/TypeType-Frontend/pull/45)
- Add web fullscreen mode with its control and hotkey, session-platform navigation with anti-flicker transitions, and an instant redirect on the landing page when the home is disabled. [Frontend #41](https://github.com/TypeType-Video/TypeType-Frontend/pull/41), [Frontend #43](https://github.com/TypeType-Video/TypeType-Frontend/pull/43), [Frontend #40](https://github.com/TypeType-Video/TypeType-Frontend/pull/40)
- Normalize the channel search result layout.
- Add a seasonal Halloween theme you can open from the navbar. It is a 3D scene, so it asks for graphics acceleration and stays off on its own. [Frontend #57](https://github.com/TypeType-Video/TypeType-Frontend/pull/57), [Frontend #56](https://github.com/TypeType-Video/TypeType-Frontend/pull/56)

## Accounts and Imports

- Allow TOTP and password 2FA fallback when the platform authenticator is not supported during remote login. [Token #21](https://github.com/TypeType-Video/TypeType-Token/pull/21)
- Import a YouTube Takeout faithfully in any language: keep the likes apart from the dislikes, keep the current subscriptions with their dates, accept a handle in the channel URL, and leave the ads out of the imported history. [Server #93](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/93)

## Self-Hosting and Dependencies

- Offer the optional recommender in the installer, and give the cache a memory limit so it forgets its oldest entries instead of growing. [#305](https://github.com/TypeType-Video/TypeType/pull/305)
- Keep proxied thumbnails in the shared cache. [Server #94](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/94)
- Refresh the container base images, the Go and Kotlin dependencies, and the Ktor and Jackson versions, and update the bundled extractor.
- Move the build and validation pipelines to Woodpecker across the repositories.

## Downloads

- Fix H.264 and AV1 downloads, which failed because the requested codec profile was matched case-sensitively. [#304](https://github.com/TypeType-Video/TypeType/issues/304)
- Delete expired artifacts from Garage after their URL grace, evict expired jobs from the cache, and move the downloader image to ffmpeg 9.

## Issues Fixed in This Dev Line

- [#254](https://github.com/TypeType-Video/TypeType/issues/254): Simplify the initial setup.
- [#276](https://github.com/TypeType-Video/TypeType/issues/276): Importing a YouTube Takeout could fail.
- [#283](https://github.com/TypeType-Video/TypeType/issues/283): Separate autoplay on open from autoplay next video.
- [#286](https://github.com/TypeType-Video/TypeType/issues/286): Visiting a BiliBili channel returned HTTP 422.
- [#287](https://github.com/TypeType-Video/TypeType/issues/287): Support the BiliBili session cookie for higher quality.
- [#288](https://github.com/TypeType-Video/TypeType/issues/288): Restore cursor visibility over a paused player.
- [#289](https://github.com/TypeType-Video/TypeType/issues/289): Add configurable content density for grids and related videos.
- [#294](https://github.com/TypeType-Video/TypeType/issues/294): Support BiliBili multi-part videos and collections.

## Thx

A huge thx to @Aquarius-Situla for all the frontend work on this release, from the playback fixes and danmaku rework to BiliBili collections, the system theme, web fullscreen and Simplified Chinese. Thx as well for the BiliBili creator-search improvement in [Server #90](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/90), the remote-login changes in [Server #89](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/89) and [Token #21](https://github.com/TypeType-Video/TypeType-Token/pull/21), and for reporting the cinema-mode player reset in [#295](https://github.com/TypeType-Video/TypeType/issues/295). The frontend work spans [Frontend #36](https://github.com/TypeType-Video/TypeType-Frontend/pull/36) to [Frontend #48](https://github.com/TypeType-Video/TypeType-Frontend/pull/48).

Thx to @Toastienergy for reviewing the release, testing the beta and sharing feedback on the recommender setup. Thx as well for suggesting random recommendations in [#270](https://github.com/TypeType-Video/TypeType/issues/270) and contributing the German translation.

Thx to @uniextra for reporting the Takeout import issue in [#276](https://github.com/TypeType-Video/TypeType/issues/276), and to @kinouzero for reporting the YouTube remote-login issue in [#250](https://github.com/TypeType-Video/TypeType/issues/250).

Thx to @gohoski for reporting the downloader issue in [#304](https://github.com/TypeType-Video/TypeType/issues/304), and to @AphoticUmbral for requesting playlist shuffle in [#303](https://github.com/TypeType-Video/TypeType/issues/303) and reporting the loading issue in [#302](https://github.com/TypeType-Video/TypeType/issues/302).

Thx to @ilar for requesting YouTube livestream chat in [#297](https://github.com/TypeType-Video/TypeType/issues/297), and to @arcoast for sharing feedback on the initial setup in [#254](https://github.com/TypeType-Video/TypeType/issues/254).

A special thx to sponsors [@Toastienergy](https://github.com/Toastienergy) and [@crichemond](https://github.com/crichemond) for supporting TypeType.

If u want to support TypeType, please share it with others! If u want to support it financially, u can do so through [GitHub Sponsors](https://github.com/sponsors/Priveetee)!

## Updating

Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.9.0

This is a big one. More than two weeks of work went into making playback more reliable, bringing subscription groups to desktop, improving Takeout and self-hosting, and making TypeType’s approach to AI easier to find. Many of these improvements started with community reports and PRs. We’re grateful to everyone who helped make this release happen.

## AI Transparency

We've added a public [AI Transparency document](https://github.com/TypeType-Video/TypeType/blob/main/AI_TRANSPARENCY.md) explaining our approach to AI in TypeType development.

## Playback and Providers

- Make YouTube web playback SABR-only, while keeping BiliBili and NicoNico playback unchanged. [#168](https://github.com/TypeType-Video/TypeType/issues/168)
- Requeue recoverable live requests in the active playback session instead of leaving playback stuck.
- Improve quality selection and stop showing the unavailable-audio warning on single-language streams. [Frontend #34](https://github.com/TypeType-Video/TypeType-Frontend/pull/34), [Frontend #33](https://github.com/TypeType-Video/TypeType-Frontend/pull/33)
- Decode extractor responses using their declared charset. [Server #87](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/87)
- Fix YouTube comments displaying raw HTML. [#266](https://github.com/TypeType-Video/TypeType/issues/266)

Live playback passed three 30-minute beta runs with no session loss; 16 recoverable requests were requeued in place.

## Subscriptions and Watch Experience

- Add desktop management for subscription groups and paginate group members. [Frontend #32](https://github.com/TypeType-Video/TypeType-Frontend/pull/32), [Server #86](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/86)
- Show a skeleton while channel avatars load and retry failed image requests without requiring a page refresh.
- Remove the duplicate NicoNico entry from the service picker.
- Fix Shorts not appearing on the initial home screen. [#275](https://github.com/TypeType-Video/TypeType/issues/275)

## Takeout and Self-Hosting

- Improve Takeout imports for localized fields, including Spanish, and larger archives.
- Add `BILIBILI_SESSION_ENCRYPTION_KEY` to the Compose and environment templates. [#291](https://github.com/TypeType-Video/TypeType/pull/291)
- Improve self-hosting documentation, including Dockge and Traefik guidance.
- Split the Server into focused Gradle modules and keep tests close to the code they cover.

## Issues Fixed in This Dev Line

- [#267](https://github.com/TypeType-Video/TypeType/issues/267): Account registration and login could fail.
- [#271](https://github.com/TypeType-Video/TypeType/issues/271), [#273](https://github.com/TypeType-Video/TypeType/issues/273), [#274](https://github.com/TypeType-Video/TypeType/issues/274): Fix YouTube Remote Login persistence and configuration issues, plus a readiness check.
- [#272](https://github.com/TypeType-Video/TypeType/issues/272): Document reverse-proxy WebSocket headers.
- [#275](https://github.com/TypeType-Video/TypeType/issues/275): Shorts could be missing from the initial home screen.
- [#266](https://github.com/TypeType-Video/TypeType/issues/266): YouTube comments could display raw HTML.

## Thx

More than two weeks of work went into this release, and many improvements began with someone taking the time to report a problem, send a PR, test a fix, or help with translations. We truly appreciate the time and care you put into TypeType.

- @Aquarius-Situla for the playback fixes in [Frontend #33](https://github.com/TypeType-Video/TypeType-Frontend/pull/33) and [#34](https://github.com/TypeType-Video/TypeType-Frontend/pull/34), and the BiliBili session configuration in [#291](https://github.com/TypeType-Video/TypeType/pull/291).
- @kapdon for desktop subscription-group management in [Frontend #32](https://github.com/TypeType-Video/TypeType-Frontend/pull/32) and pagination in [Server #86](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/86).
- @tam1m for the charset fix in [Server #87](https://github.com/TypeType-Video/TypeType-Server-Kotlin/pull/87).
- @drJeckyll for reporting the YouTube comments issue in [#266](https://github.com/TypeType-Video/TypeType/issues/266).
- @hsjlyj for the detailed reports in [#271](https://github.com/TypeType-Video/TypeType/issues/271), [#272](https://github.com/TypeType-Video/TypeType/issues/272), [#273](https://github.com/TypeType-Video/TypeType/issues/273), and [#274](https://github.com/TypeType-Video/TypeType/issues/274).
- @therealresonix for reporting the login issue in [#267](https://github.com/TypeType-Video/TypeType/issues/267).
- @uniextra for the Shorts report and Takeout import feedback in [#275](https://github.com/TypeType-Video/TypeType/issues/275) and [#276](https://github.com/TypeType-Video/TypeType/issues/276).
- @Toastienergy for the German translation and beta testing.

## Updating

Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.8.1

TypeType 1.8.1 focuses on making playback more dependable across YouTube, BiliBili and NicoNico, improving mobile controls, strengthening profiles and notifications, making recommendations service-aware, and simplifying self-hosting.

## Reddit and Lemmy

We are very sad to announce that Reddit has banned the TypeType community! We are still trying to understand why.

It is frustrating to lose a place where people shared feedback, ideas, translations, bug reports and support for one another. We are truly grateful to everyone who helped make that community useful and welcoming.

We are moving the TypeType community to Lemmy:

[Join the TypeType community on Lemmy](https://blorp.lemmy.zip/home/c/TypeType@lemmy.zip)

We hope Lemmy gives TypeType a much better welcome!

Lemmy matters because federation keeps a community connected across instances instead of tying it to a single platform. We want TypeType to have a more independent, open and durable community space.

Please join us, contribute and share. Every test, translation, report, conversation and contribution helps keep this project alive. We hope to see you there!

## Playback and Providers

- Recover stalled and evicted SABR segments instead of leaving playback stuck.
- Improve paused Firefox seeks and isolate WebKit media transitions.
- Preserve the exact playback position across provider changes and source reloads.
- Isolate HLS request generations so stale Chromium requests cannot overwrite current playback.
- Align HLS buffering with the MSE player and release provider resources between videos.
- Keep mobile and compact player controls stable, including horizontal volume sliders.
- Restore volume and cinema-mode state reliably after provider initialization.
- Support custom audio SponsorBlock sliders correctly.
- Fix BiliBili playback failures reported in [#262](https://github.com/TypeType-Video/TypeType/issues/262).
- Improve BiliBili audio selection, bullet comments, media handles, range caching and connection reuse.
- Improve NicoNico playback reloads, media-handle routing and segment caching.
- Keep provider media behind expiring opaque handles.
- Preserve request cancellation during provider playback.
- Update TypeType-Player to MSE `0.1.60`.
- Refresh the PipePipeExtractor integration.

## Profiles, Search and Notifications

- Add account profiles and profile switching, addressing the workflow tracked in [#234](https://github.com/TypeType-Video/TypeType/issues/234).
- Add avatar support and isolated profile data.
- Bind authentication and service notifications to the active profile.
- Add service-aware search and recommendations so each provider receives relevant content.
- Add a panoramic search experience on desktop and mobile.
- Improve playback-progress loading with batch lookups.
- Add RSS video thumbnails.
- Improve notification delivery and preserve notification state during feed refreshes.

## Watch Experience and Localization

- Improve the floating and compact players with fullscreen and return controls.
- Keep player state stable while profile data refreshes.
- Improve mobile layouts and translated-label handling.
- Continue improving the English, French and German interface.
- Add a multilingual Lemmy announcement with a permanent dismissal option.

## Performance and Self-Hosting

- Bound playback, retry and server cache memory.
- Reduce unnecessary BiliBili lookups and reuse range connections.
- Parallelize provider media mapping while preserving cancellation.
- Avoid redundant settings writes and defer player initialization until playback is needed.
- Improve Downloader shutdown, job snapshots and artifact persistence.
- Update Downloader to `1.8.1`.
- Consolidate stack initialization into one short-lived `typetype-init` service, advancing the work tracked in [#254](https://github.com/TypeType-Video/TypeType/issues/254).
- Automate secret generation, Garage configuration and Downloader database setup.
- Make service URLs configurable, continuing the work tracked in [#261](https://github.com/TypeType-Video/TypeType/issues/261).
- Fix hardcoded Nginx service routing from [#251](https://github.com/TypeType-Video/TypeType/issues/251).
- Update Garage to `2.4.1`.

## Issues Fixed in This Dev Line

- [#262](https://github.com/TypeType-Video/TypeType/issues/262): BiliBili videos could not be played.
- [#251](https://github.com/TypeType-Video/TypeType/issues/251): Nginx used hardcoded `dockerdns` routing.

## Thx

Thx to everyone who tested TypeType and shared feedback during this release.

Thx to @Toastienergy for translating the German interface and helping test the beta.

A special thx to @Toastienergy for supporting TypeType.

## Updating

Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).

# TypeType 1.8.0

TypeType 1.8.0 improves playback reliability, the watch experience,
account portability, sharing and localization.

## Playback

- Recover stalled SABR segment requests instead of leaving playback stuck.
- Preserve the exact playback position across WebKit provider changes.
- Isolate WebKit seeks to prevent stale media state.
- Improve paused Firefox seeks by filling the playback buffer first.
- Synchronize compact player controls after seeking.
- Reduce playback regressions when switching or recovering media sources.
- Update TypeType-Player to MSE `0.1.59`.
- Keep BiliBili stream extraction compatible with the fixes introduced in 1.7.3.

## Floating Watch Player

- Keep the current video visible while scrolling through the page.
- Add a draggable floating player.
- Persist the floating player position and state across navigation.
- Keep the compact player usable on mobile.
- Disable the floating player in landscape layouts where it would obstruct content.
- Keep the player stable when related videos are displayed.

## Sharing

- Add a compact share menu anchored to the share button.
- Show the destination name next to each share icon.
- Add direct links to the original provider.
- Normalize YouTube Shorts share links.
- Improve the share menu layout on desktop and mobile.

## Playback Progress

- Show playback progress directly on video cards.
- Add batch progress lookup for faster history and recommendation loading.
- Keep progress updates non-blocking during playback.

## Volume Controls

- Support mouse-wheel volume changes on every player layout.
- Prevent the page from scrolling when the wheel is used over the volume slider.
- Keep volume controls usable in the compact and floating players.

## Localization

- Add the German interface locale.
- Add the German translation catalog.
- Improve layout behavior for longer translated labels.
- Make video settings responsive to the active locale.
- Continue rejecting untranslated frontend messages during validation.

## Account Portability

- Support large YouTube Takeout archives.
- Add ZIP64 archive reading for large imports.
- Return a typed error when an upload is too large.
- Preserve bounded import processing and progress reporting.

## YouTube Login

- Fix remote YouTube login completion after passkey or 2FA.
- Stabilize remote YouTube input handling.
- Improve diagnostics for failed remote-login sessions.

## Server Reliability

- Isolate the Server SABR contract behind explicit adapter boundaries.
- Expand SABR contract and playback recovery tests.
- Preserve bounded retries, playback generations and session isolation.

No configuration change or manual database migration is required for this release.

## Thx

Thx to @whiskeredtux and @tigershark482 for the detailed buffering,
seek and playback reports that helped improve SABR recovery. [#248](https://github.com/TypeType-Video/TypeType/issues/248)

Thx to @kinouzero for reporting remote YouTube login failures around
passkey and 2FA, and for testing the login fixes. [#250](https://github.com/TypeType-Video/TypeType/issues/250)

Thx to @Toastienergy for contributing the German translation and helping
test the localized interface, compact player and playback experience.

Thx to @surasuku235 for reporting the BiliBili extraction regression
addressed in the previous release. [#262](https://github.com/TypeType-Video/TypeType/issues/262)

A special thx to sponsors [@Toastienergy](https://github.com/Toastienergy)
and [@filippobaroni](https://github.com/filippobaroni) for supporting
TypeType.

Thx as well to everyone testing the beta, sharing playback logs, testing
mobile layouts, reviewing translations and helping other self-hosters.

## Updating

Follow the [update guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/maintenance).

If necessary, follow the [rollback guide](https://typetype-video.github.io/Docs-TypeType/self-hosting/rollback).
