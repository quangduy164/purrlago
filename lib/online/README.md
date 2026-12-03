# Online fishing

Online is an optional visual layer over the offline game. Fish, coins,
quests and daily rewards stay personal and local; nothing here can award them.

## Files

- `firebase_session.dart`: Android/Web Core/Auth/RTDB start in the
  background after `runApp`; anonymous login, shared retry future. Failure
  never blocks offline play.
- `firebase_web_options.dart`: optional Web client options supplied with
  `--dart-define-from-file=firebase/web-config.json`. Missing API key/app ID
  keeps Web offline. Android still uses `google-services.json`. Setup and
  authorized hosting domains: `firebase/README.md`.
- `fishing_world_directory.dart`: room codes (7 digits), home-code
  reservation by transaction, world metadata, destination lookup. Starts no
  timers or subscriptions.
- `fishing_world.dart`: live presence, admission (8 players, client-side),
  room switching, environment/sleep sync, epochs, disposal.
- `fishing_presence_gate.dart`: decides when to send the local snapshot.
- `fishing_peer.dart`: validated display-only snapshot and `FishingPeer`
  interpolation. `fishing_arrivals.dart`: join notices.
- `fishing_sleep.dart`: shared bedtime. `fishing_chat.dart`: room chat.
  `visual_state.dart`: bounded `display` JSON envelope.
- Rules: `firebase/database.rules.json` (deploy before new fields work).

## Data layout

- `worlds/{uid}`: code, `mapVersion`, `hosts/{connection}`, `display`.
- `worldCodes/{code}` -> uid.
- `sessions/{world}/players/{uid}/{connection}`: one snapshot per connection.
- `sessions/{world}/chat`: messages.

Auth UID controls access; the local installation ID is metadata, never a
credential. Joining needs the same `mapVersion` and a live host.

## Presence

- Starts after choosing a cat; ends on mode exit or app close. Hiding the
  app or tab keeps the room. Arm
  `onDisconnect().remove()` before publishing; new connection ID after each
  reconnect; ignore states older than 15 s. A visitor who loses the room
  (host left, network, error) leaves the fishing
  mode and sees the reason in a dialog; the home trip is not saved over.
- Sending: at most 3 writes in flight (pipelined, so a slow round trip keeps 8/s), decisions every 125 ms. Ignore sprite
  frame/stamp changes and movement under 3 units; send the exact final spot
  when stopping. Idle heartbeat 1 s. Alone in the room: one full state, then
  stamp-only every 5 s; a guest arrival forces a full snapshot.
- Coordinates are sent as whole units. After the first full `set` on a
  connection, packets are `update`s with only the changed fields plus
  `stamp` (removed display -> null), so peers download a few numbers.
  Readers still see the merged full snapshot; key names are unchanged
  because Rules and the shared-swan checks read them.
- Never queue positions while disconnected or from frame loops.
- Receiving: listen to child events on `sessions/{world}/players` (one player
  per event), skip your own UID, and read the full roster once so existing
  players are not announced as arrivals.
- Remote positions interpolate between timestamped snapshots with an adaptive
  display buffer (150-900 ms: measured arrival lag + measured packet gap + 2x jitter,
  changed at most 20% speed) (at most 16 snapshots per peer), using server time rather than
  a new ease-out on every packet. Facing and animation state follow the same
  display timeline; freshness/sleep still read the latest `target`. Duplicate
  and out-of-order packets are ignored. Scene changes/teleports reset the
  buffer; missing packets hold the last endpoint without predicting collisions.
- Remote cats animate locally; packets only carry state changes.
- Fishing peers send `display.pose` (phase), `display.spot` (float offset
  from the cat, 10-unit steps) and `display.rod`; `FishingRemotePlayers`
  draws their rod, line and float without the tension bar.
- Remote boats reuse the local oar/water artwork (toy oar for paper boats,
  paddle wheel for swans) and the peer's animation clock. Rowing follows the
  buffered visual state and stops during fishing/ashore; no extra network field.
- Interiors are separate location values in room coordinates. Cabin and
  bedroom peers are drawn inside `FishingCabinRoom` (a peer on the left bed
  spot shows on the right one). Cave parkour peers are see-through ghosts in
  `FishingCaveRun`; every run stays separate.

## Shared world

- Host publishes `display.environment` (clock shift, sunny deadline in server
  time) on entry/reconnect and after sleep, never per frame. Guests read it
  and never write world time.
- Shared sleep: the host starts a barrier when every fresh snapshot (<= 2.5 s)
  is asleep in the bedroom and rechecks before changing the clock once. Any
  waking player cancels it.
- Visitors never save their trip over the home trip.

## Shared swan (`fishing_boat_rides.dart`, `fishing_boat_ride.dart`)

- Tap another player's swan (on water or parked) to take its one spare seat
  at `sessions/{world}/rides/{owner}/{connection}` (transaction + Rules).
- Owner aboard: owner drives, guest rides seat 1 and sends seat packets
  flagged `display.ride`. Owner ashore/indoors: the guest takes the helm of
  the same swan; the owner's copy follows the guest and is hidden for
  others. Whoever holds the helm keeps it: a returning owner sits in the
  rear seat (`display.seated`) until the ride ends, but only if the swan is
  within 250 units of where it was parked. Farther away the owner calls it
  back: the ride ends, the guest gets their own boat where they are and the
  swan returns to its parking spot.
- The ride ends on the guest's own-boat button, the owner switching boat or
  going offline, or the guest going ashore; the guest gets their own boat
  beside the swan.

## Chat

- Attached only after presence is acknowledged; detached on leave, room
  change, suspend, disconnect and disposal. Old-room events are ignored.
- Reads at most 51 messages, shows 50; history before joining is hidden.
- The host deletes the whole `chat` node on the first entry into their own
  room per fishing session (not on reconnects); Rules allow only the host to
  delete it.
- One send in flight; text single-line, max 120 code points; names max 40.
  Rules enforce membership, immutable messages, server time and a 1 s
  per-sender cooldown.
- Tap another player's message in History: block (local list `fishing_blocked_v1`,
  filters messages and bubbles) or report (`reports/{reporter}/{target}`, write-only,
  one per pair, also blocks). Privacy policy: `web/privacy.html`.
- Cat stickers and emote stickers show as bubbles above the cat; text shows
  in the left feed. Both expire after 6 s. Opening chat does not pause the world.

## Rules for changes

- `.info/serverTimeOffset` and `.info/connected`: use listeners or
  `once()`, never `get()`.
- Add cosmetic fields inside `display` (max 8,192 chars); do not add new
  top-level snapshot fields. Unknown display keys are preserved and ignored.
- Never sync inventory, rewards, quests, camera or physics.
- New shared authority needs explicit Rules.

## Google account and cloud save

- `game_account.dart`: Settings → Tài khoản. Google sign-in links the anonymous
  guest (same uid); if that Google account already exists, this device signs
  in to it. Web uses popups; Android uses `google_sign_in` with the web client
  id from `google-services.json`. Sign-out returns to a new guest.
- `cloud_save.dart`: `saves/{uid}` = `{v, data (JSON string of progress
  prefs), updated}`, Google users only (Rules). Device-only keys are excluded
  (`CloudSave.synced`). Sync at start-up and after sign-in: equal -> nothing;
  device unchanged since last sync or empty -> download and reload state;
  cloud unchanged -> upload; both changed -> the player chooses. Backups run every 30 s while open (only if changed),
  when returning home (throttled 15 s) and when the app is hidden.

## Player name and avatar

- `player_name.dart`: the name peers see (`display.name`) and chat uses.
  Custom name, else "Mèo 1234" (the Google profile name is never used). Asked once on the first
  fishing entry while online; editable (also as a guest) by tapping the name in Settings.
- `lib/camp/player_avatar.dart`: chosen `assets/images/avatars/avatar-N.webp`.
  Both are progress keys, so the cloud save carries them.

## Invite links

`fishing_invite.dart`: the lobby copies `https://purrlago.com/?room=CODE`.
On Web that address opens fishing straight away with the code filled in;
the player picks a cat and joins. Native apps only copy the link.

## Numeric room codes

New clients allocate seven ASCII digits, stored as strings so leading zeros
survive copying, lookup and persistence. The room field uses the numeric
keyboard and digit-only input. Publish the numeric-code Rules before releasing
these clients: legacy alphanumeric metadata migrates once to a reserved numeric
code, preserving the same UID/world, creation time, host connections and display.
Numeric codes are then stable. Reservation collisions retry; failed metadata
writes reuse the saved reservation. Concurrent tabs keep the winning numeric
code in a transaction. Old mappings are retained for older clients, but the new
entry form accepts only digits. No inventory/progress data is rewritten.

## Map presence

The small and expanded fishing maps show online peers over the fog without
revealing terrain or changing exploration saves. Outdoor markers use the latest
validated world position; cabin/bedroom and parkour markers use their world
entrances, never interior coordinates. The full map adds names and the current
room code (host code when visiting) with a copy action. It listens to room
updates even while gameplay is paused by the map. Peer markers are a separate
widget layer; peer-only movement does not repaint the cached terrain/fog.
