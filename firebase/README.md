# Firebase Realtime Database setup

Project: `meow-shelter-428db` (Singapore).

1. Open Firebase Console > Realtime Database > Rules.
2. Replace the editor contents with `database.rules.json` in this folder.
3. Click Publish. Anonymous Authentication must already be enabled.
4. Install the new APK on two devices and open the fishing cat-selection screen.
5. Tap the social button below Home to open the destination dialog. Copy device A's seven-digit world code, then
   choose a cat on A to start its home world. On B open the map/code dialog, enter A's code, close it
   and choose a cat. The host must be actively fishing for a guest to enter.
6. Move each boat, go ashore and test airplane mode. Leave via Home and reopen
   fishing with the guest-code input empty to start your own world again. The lobby alone does not
   announce a live host/player; home play also works offline.

Alternatively, with Firebase CLI authenticated to the project:

```powershell
firebase deploy --only database --project meow-shelter-428db
```

The rules were verified against the local Database Emulator. They allow only
signed-in users to resolve specific world codes, owners to edit their own world,
and players to write their own validated live state. They do not upload fish,
coins, quest progress or inventory. This release uses possession of a world code
as the visit permission. The eight-player admission check is client-side; do not
use it as a hard server-side capacity limit. Sharing a network-controlled boat,
indoor multiplayer rendering and voice chat are not included in this release.

## Extending content

Rules accept bounded content IDs (1-64 letters/digits/underscores/hyphens,
starting with a letter), frame indices 0-255, signed coordinates within
+/-1,000,000 and positive integer map versions up to 2,147,483,647.
Adding breeds, boats, animations, locations or expanding the map within these
bounds does not require publishing new rules. Clients still need the matching
assets and gameplay code; older clients ignore unknown content rather than load
arbitrary assets. Current-map coordinate checks derive from FishingRiver size.
Increment FishingWorld.mapVersion for incompatible map changes: a host updates
its own world version, and visitors must match it. These checks validate message
shape and ownership, not legal movement, inventory or anti-cheat.

## Stable presentation extension

Publish this baseline Rules file once. World metadata and each player's live
state now support an optional `display` field: a JSON object encoded as a string,
limited to 8,192 characters. Put new visual properties inside that object (for
example environmental effects, decorations, boat skins or emotes). Adding keys
inside `display` requires game code updates, not another Rules deployment.

World time/weather now use `worlds/{ownerUid}/display`, containing an
`environment` object with `shiftMs` and `sunnyUntil`. The client validates the
known environment fields after decoding; unknown display properties are kept
when the host republishes its environment. A guest only reads the host display.
New clients can still read legacy `worlds/{uid}/environment`; its older Rules
are retained for migration. Install the updated APK on devices using the new
format. New trips get 08:00 and five minutes of sun, existing clocks are retained.

Only owners write their own world; players write only their own presence. Core
position/type/freshness checks stay in Rules. New top-level fields and arbitrary
paths remain denied. Malformed display JSON is ignored by clients. Display data
is cosmetic: never derive coins, rewards, inventory, trade confirmation or boat
control authority from it. New shared permissions (trading, shared boat control,
world storage) still require explicit Rules and an authoritative implementation.

Online shared sleep uses `display.sleep` under the existing presentation envelope.
All active players must be lying asleep before the owner advances to morning;
waking before the dawn point cancels it. Guests never write the owner's clock.
This feature needs the existing display-enabled baseline Rules, not new Rules.


## Fishing room chat

Publish the updated `database.rules.json` before testing chat on devices. This
adds only `sessions/{world}/chat/messages` and `chat/lastSent/{uid}` permissions;
position, environment and inventory behavior are unchanged. Signed-in players
must have a live presence in that room to read/write chat. Reads are limited to
51 rows; the host trims the extra row to retain 50. Atomic sends include a server
message timestamp and sender clock so Rules enforce a 1-second cooldown.
Messages cannot be edited or attributed to another UID; authors and the room
owner can delete them. Names/text are bounded; clients further sanitize and
limit text to 120 Unicode code points. Offline sending is disabled.

On two devices, enter the same room, use the chat button below the minimap and
check a typed message, quick phrase, unread badge and 4-second outdoor bubble.
Names should match the camp nicknames. Test leaving/rejoining, airplane mode
and typing with a landscape keyboard. Chat in the cabin/parkour is available
through the panel; speech bubbles follow outdoor avatars only.

## Firebase Web

Android continues to use `android/app/google-services.json`. Web needs a
registered **Web app** in the same Firebase project; never reuse the Android
app ID and never put a service account/private key in the client.

1. Firebase Console > Project settings > General > Your apps > Add app > Web
   (`</>`). Name it `Meow Shelter Web`. Hosting registration is optional.
2. Copy the Web `firebaseConfig` values into `firebase/web-config.json`:
   `apiKey` -> `FIREBASE_API_KEY`, `appId` -> `FIREBASE_APP_ID`, and
   `messagingSenderId` -> `FIREBASE_MESSAGING_SENDER_ID`. The project ID,
   auth domain and database URL already match `meow-shelter-428db`.
   Client configuration is public; access is protected by Auth and RTDB Rules.
3. Authentication > Settings > Authorized domains: add `localhost` for local
   testing and your deployment domain if absent. Keep Anonymous sign-in enabled.
4. Run/build with `--dart-define-from-file=firebase/web-config.json` (root
   README). FlutterFire loads its Web SDK; do not add duplicate Firebase scripts
   to `web/index.html` or install npm packages in this Flutter project.
5. Test Android and Web in the same room: move, chat, disconnect and leave.
   No database schema/rule change is needed just to add Web.

Empty Web API key/app ID leaves the game offline without blocking startup.
Web saves and anonymous identity are separate from Android and other browser
profiles/origins. Hosting configuration is prepared in `firebase.json`;
`firebase deploy --only hosting` publishes Web without changing RTDB Rules.

## Numeric room code migration

Publish `database.rules.json` before using the numeric-code client. Only the
`worldCodes/$code` validator and `worlds/$world/code` validator changed: both
recognize seven digits (including 0/1 and leading zeros); legacy formats remain
accepted for compatibility. An owner may replace a legacy code exactly once
with a numeric code already reserved to their own UID. A numeric primary code
cannot change, another UID cannot claim it, and creation time stays immutable.
The client migrates existing worlds on the next room setup; old mappings remain
aliases so older clients can still resolve the original code. Other Rules,
including chat and presence access, are unchanged.
