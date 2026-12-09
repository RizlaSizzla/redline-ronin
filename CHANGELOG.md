# Changelog

## 2026-12-09 (k): RPG layer, parts, world life, look
- **Detachable parts:** on cars with separate pieces (Roadstar NA, Alpo Works, Haijin), heavy hits make the nearest bumper, splitter, spoiler, mirror, skirt, grille or tailgate hang, then tear off. The piece flies off as debris and stays on the road. Every car can break its head- or taillights (they go dark).
- **Per-part repair:**
  - **Ishikawa Motors:** refits every missing or hanging panel and restores the lamps.
  - **Daichi's scrapyard:** budget used panels in mismatched colours (drift-missile spec). The mismatch is saved and stays on the car.
  - The repair panel lists each damaged part.
- **Online damage:** your damage level is sent to other players, and badly damaged cars smoke on everyone's screen.
- **World clock and weather (free roam):** starts at 20:00, one in-game minute per second. Day and night lighting switch automatically, and 30% of sessions are rainy.
  - Opening hours: ramen 11–02, harbour meet 21–04, scrapyard 08–18, HQ 19–03, shop 09–23.
  - The clock shows on the HUD.
- **Ambience:** synthesized loops for harbour machinery, distant traffic, mountain wind and garage hum, chosen by map, district and garage, plus rain on wet runs.
- **Collectibles:** 16 cassettes and crew stickers. 12 are hidden around free roam and the rest on other maps. Each gives +150 CR and +40 XP, and they're saved.
- **Motion-comic scenes:**
  - character cut-outs slide in from alternating sides, if you add `campaign/portraits/portrait_<id>_<expr>.png` (a line can name an expression)
  - a diagonal manga cut, a slow camera push on the art, a shake for "!" lines, rain over wet missions
- **Visual tuning (garage → STYLE):** stance (stock, low, slammed, with camber), underglow (5 colours), window tint (clear, smoke, limo).
- **Reflections and lighting:**
  - a reflection probe follows your car, so the paint mirrors its real surroundings
  - screen-space reflections and indirect light on Medium and High
  - real-time bounce lighting (SDFGI) on High
  - sharper shadows on High
  - a metallic-flake detail in the clear-coat

## 2026-12-09 (j): free roam district, points of interest, persistent damage
- **Kanagawa Bay · free roam:** one loop road through three districts.
  - Harbour: warehouses, container stacks, water tower, chimneys and tanks.
  - Town: shopfronts facing the road, taller blocks behind, power poles and street lights.
  - Mountain: KayKit woodland, verge grass, rocks and hairpin cones.
  - Kenney city kits (CC0), drawn with shared materials.
  - Menu → FREE ROAM. No timer, no CPU cars.
- **8 points of interest (data-driven):** Ishikawa Motors, Taku's Ramen, Konbini, Petrol station, Mountain rest stop, Daichi's scrapyard, Harbour meet and Syndicate HQ.
  - Each has a glowing marker with a Japanese/English sign. Stop on it and press Enter / A / tap to open its activities:
    - repairs: full, quick patch-up or budget used panels
    - garage and the Story screen
    - character chats and konbini rumours
    - events: kei-truck delivery, car-park challenge, Myogi time trial, harbour meet, tandem with Mika, crew event
- **Persistent damage:** saved per car, it carries between races and sessions until you repair it. Old front-end dents come back on load.
  - Settings → Damage: full (handling + looks), cosmetic only, or off.

## 2026-12-09 (i): physics props, roadside dressing, Android preset
- **Knockable cones and tyre stacks:** lightweight physics for the arena tyre walls and cone rings, plus new cone sets and tyre stacks at the tight hairpins on every pass. They slide, hop, spin and tip over, and settle back to rest (resting props cost almost nothing).
  - Cones barely slow you. Tyre stacks slow you and count as a light hit, which never breaks a chain.
  - Hitting a wall or a tyre wall shoves the nearby tyres.
  - Everything resets at the start of each race.
  - Cone rings are no longer solid walls; the big tyre walls still are.
- **Roadside dressing on the passes:**
  - white reflector posts every few metres, with orange tips that glow at night and in the wet
  - log, pallet and barrel piles in a few clearings
- **Android:** `export_presets.cfg` with INTERNET, network-state and Wi-Fi permissions (needed for online), arm64 + armv7, landscape immersive, APK output to `build/`.


## 2026-12-09 (h): roads, grass, trees, car sound and handling
- **Road shader on the passes, UV-mapped along the road:**
  - asphalt grain with a normal map, patched repairs, sun-faded areas, dirtier edges
  - a darker rubbered-in racing line and hairline cracks
  - worn white edge lines and yellow centre dashes
  - Wet: darker, glossy, with puddles that reflect
- **Verge grass:** wind-swaying grass blades either side of the road, with colour variation (some dry patches).
  - Drawn in chunks so off-screen grass isn't rendered, and fades out by 110 m.
  - Density per graphics preset: Low 6, Medium 11, High 16 clumps per road sample.
  - None on the snow pass.
- **Trees:** placed in clumps of 3–8 of one or two species (woodland instead of random dots), plus a few lone trees near the road. Every tree gets slight height and colour variation (yellower or darker), so no two look identical.
- **Engine sound:**
  - Removed the turbo whistle (now a faint spool), the overrun crackle and the tonal tyre squeal.
  - Softer blow-off, less saturation.
  - Doubled the audio buffer to stop crackles from dropped samples when the frame rate dips.
- **Tyre screech:** a real sound now, a synthesized screech loop (`sfx/tyre_screech.ogg`) on the Effects bus. Volume and pitch follow slip and speed.
- **Handling: smoother and sized for the passes:**
  - steering gets calmer as speed rises
  - softer weight-transfer rotation and slightly slower yaw response in slides
  - a touch more grip deep in a slide, so it's easier to hold
  - top speed −12% on the narrow mountain roads (arenas unchanged)


## 2026-12-09 (g): anime/manga interface pass
- **Shared manga kit:**
  - panels with a paper keyline and a hard red offset shadow, like a manga page
  - screen-tone dot shader (one shared material)
  - speed-line backgrounds and slanted bold headings
  - katakana accents (rendered with the system's Japanese font)
- **Main menu:** a red slash beside the rail, screen-tone dots and speed lines behind the car, vertical "レッドライン・浪人" type, numbered menu items. The race card and settings use the panel style. The logo is unchanged.
- **Garage, rebuilt as a magazine spec sheet:**
  - name in big slanted type, with the Japanese class name, drive and car number
  - a tilted class stamp in the class colour
  - segmented stat bars: white is the stock car, red is what your upgrades add
  - a one-line "feel" summary from the handling profile
  - tuning rows with level pips and prices
  - requirements with ✓/✗ and BUY/BACK side by side
  - a big faded car number on the right, speed lines and tone dots over the 3D showroom
- **Results, story, intro, credits and online:** same panel style. Results get speed lines and a フィニッシュ banner, and the Story screen art gets a paper frame.


## 2026-12-09 (f): radio, soundtrack director, full campaign
### Music
- **Five stations** (data in `scripts/music_manifest.gd`, generated by `tools/music_manifest.py`): TOKYO 2AM 86.0, RONIN UNDERGROUND 93.6, STREET SYNDICATE 98.4, DESERT GHOSTS 104.2 and REDLINE FURY 106.6.
- **35 tracks:** from your packs plus the game's own. Every licence was checked; see MUSIC_CREDITS.md.
  - Converted to OGG Vorbis at 96 kbps and loudness-normalised (−15 LUFS), 66 MB in total.
  - Duplicate formats were dropped.
  - The Desert Rock pack is **excluded**: it has no artist or licence information.
- **One music manager:**
  - two players with a 1.4 s crossfade
  - songs continue across races, results and menus
  - picks are weighted by intensity, with no repeats of the last 3
  - broken or short files are skipped
  - pauses when the phone app goes to the background and resumes after
- **Three modes:**
  - Adaptive: picks the station from menu, garage, map, time of day, weather, mode, online play and the story mission.
  - Radio: your station, unless "Story overrides radio" is on.
  - Shuffle: everything.
- **Ducking:** music dips during story scenes (−8 dB) and the countdown (−3 dB). It only cuts mid-song for intensity-5 story races.
- **Radio widget:** station badge in its colours, frequency, track and artist, and ◀ ▶ ⏭ buttons. It sits at the top left in races and the bottom of the menu, and fades in races. Keys: N/B station, K skip; the controller's Back button changes station.
- **Settings:** music on/off, volume, mode, station, skip, previous track, story override, separate Engines and Effects volumes (audio buses), and Credits.

### Campaign
- **Story:** 9 parts (Prologue, chapters 1–7, Epilogue), 49 missions written in full. Each has context, pre-race dialogue, win and lose lines, map/variant/mode, rival with personality and car, loaner car, goal, bonus objective, reward, gift car, station and intensity.
  - See CAMPAIGN_STORY.md, CHARACTER_BIBLE.md and CAMPAIGN_MUSIC_MAP.md.
- **Goals:** score, chain, place, clean (no heavy crash) and time. Bonus objectives pay +40%. Gift cars go into your garage.
- **Story scenes:** chapter art as a drifting panel, a speech bubble with coloured name plates, and speed lines when a rival speaks. Tap or Enter to advance; Skip and Esc jump to the race. Seen scenes are skipped on retry, and they replay when you start a mission from the Story screen.
- **Story screen:** chapter list, art, a route preview per mission, and station and reward info. CONTINUE is on the Story screen and in the main menu.
- **Class unlocks:** Touge, Pro and Legend now require the chapter 2, 4 and 7 finales (or online races as before).
- **Note:** old campaign progress (the 30 placeholder missions) doesn't carry over to the new story. Cars, credits and XP are kept.


## 2026-12-09 (e): feel, sound, rooftop, scenery
### Driving and scoring
- **Drift chains:** they now bank after 0.55 s out of a drift (was 1.2 s), and start counting from 10° and 27 km/h (was 12° and 32 km/h).
- **Snappier, weightier handling:**
  - quicker steering input and faster rotation into a slide
  - weight transfer: braking or lifting mid-corner rotates the car
  - fast slides carry more momentum
  - stronger body roll and pitch
- **No more cars passing through each other:** every car is two circles (front and rear axle) plus a centre one. The player and the CPU cars both give way, and CPU cars push each other apart the same way.

### CPU rivals
- **Proper drift cars:** they now drive RWD cars from your class or the one above, different each race (they used to get basic cars).
- **Real drifting:** they set their angle from the bend ahead as well as the current one (up to about 45° for the big-angle personalities), hold it through the corner, and leave tyre marks and smoke.

### Damage
- **Visible deformation:** heavy crashes now dent the body. The panels near the impact are pushed in with a little crumple. Wheels aren't affected, and the car is repaired at the next race.

### Sound
- **Tyre squeal:** the "police siren" was a squeal tone wobbling 1.4 times a second. It's now band-passed noise with a jittered tone, which sounds like a real screech.
- **Engine:** more midtone, bass and rumble.
  - a per-engine exhaust resonance that rises with revs
  - a sub-octave and crank throb, uneven firing at low revs
  - overrun crackle when you lift at high revs
  - saturation that grows with throttle, so the sound gets bigger under load
- **Music:** three new original tracks, synthesized here from scratch (`tools/music_gen.py`, no samples):
  - **Redline Rush:** eurobeat/eurodance, 156 BPM, with sidechain pump
  - **Neon Toll:** trap, 140 BPM, with 808 glides, hat rolls and triplets
  - **Touge Dawn:** swung hip-hop, 94 BPM
  - They're in the playlist with the two existing tracks.

### Visuals
- **Rooftop Lot:** now sits on top of a lit tower in a city of about 150 window-lit blocks (one MultiMesh, one shared window shader).
  - Concrete parapet with a steel cap, helipad markings, hatched corners.
  - Stair housings and water tanks replace the tyre stacks (same collision).
  - Vents, an antenna mast, a billboard, two floodlight towers, a few restrained signs.
  - Wet variant adds reflective puddles. The Technical variant adds a cone chicane on every lot.
- **Tyre marks:** continuous strips that follow the real direction of travel. Darker when the tyre slips harder, with soft edges. CPU cars leave marks too.
- **Smoke:** a Kenney smoke texture, lit (dark at night, bright in headlights), rotating, growing, swirling on Medium/High. Density follows slip.
- **Map surfaces:** asphalt grain with a normal map and ground colour variation, projected in world space.
- **Scenery (KayKit, CC0):**
  - Passes get dense trees, grass on the verges, bushes and rocks (bare trees on the snow pass).
  - The docks and drift bowl get barrels, pallets, log and parts piles, and trees around them.
  - Everything is drawn with MultiMesh (a handful of draw calls) and fades out with distance.
- **Minimap:** top right during races, showing the route, you (red), CPU cars (grey) and online players (pink).


## 2026-12-09 (d): polish, gameplay and progression
Backup: `/home/claude/backup_godot_20261209_1848`.

### Bugs fixed (root causes)
- **Music stuck or looping:** `impact.mp3` is a 0.7 s hit sound (checked with ffprobe: 0.705 s), but it was in the music list with looping turned on. Whenever it was picked, the "song" was a 0.7 s loop.
  - Music is now a shuffled playlist (the two real tracks, 205 s and 173 s) that plays each track through once and never repeats the last one.
  - Files shorter than 20 s or broken are skipped.
  - Music pauses when the app goes to the background on Android and resumes after.
  - Volume is a setting and is saved.
  - `impact.mp3` is now the crash sound.
- **Garage car rotating:** the garage code itself turned the car (`yaw += dt * 0.35`), and the menu car could also keep a little leftover motion. Removed. The showroom car now has zero speed and yaw rate in the menu, and only the camera orbits. The race camera is unchanged.

### CPU driving (rewritten controller, same personalities)
- Bots used to slide along the centre line, and their position and rotation were smoothed separately, which caused snapping and an unnatural look. Each bot now has a small car model (position, heading, speed, yaw rate):
  - **Corner anticipation:** a speed plan per track from curvature, with a backward braking pass, so bots brake before corners rather than in them.
  - **Steering:** look-ahead steering with a rate limit, so there's no snapping between waypoints.
  - **Drift and wheels:** the drift angle comes from the bot's real cornering force, and the front wheels countersteer. Wheel spin matches speed.
  - **Racing line:** lane changes are gradual. Bots overtake on the open side, or tuck in behind instead of ramming. Bots never overlap each other, and they rejoin smoothly after running wide.
- Personalities (Aggressive, Technical, Veteran, Rookie, Speed, plus Balanced) change pace, line, look-ahead, grip, mistake rate and willingness to pass.
- Online guests see the host's bots as smoothed positions instead of running their own AI, so there's no fighting between the two.
- Reversed tracks work automatically: the speed plan is rebuilt after the route is reversed.

### Handling (small, data-driven)
- Profile multipliers on yaw response, grip while sliding and braking.
  - Roadstar NA: light, sharp. Alpo Works: most agile. Haijin: loose and playful.
  - AWD: planted. Heavy turbo cars: slightly lazier. Kei cars: loose.
  - Turbo cars have spool lag.
- The Tyres and Steering upgrades now also feed into handling.
- `HANDLING_BASELINE = true` restores the original tuning exactly, so you can compare.
- **Scoring fairness:** no points while scraping a wall (no wall-riding exploit). Spinning backwards ends the chain. CPU contact still uses the forgiving severity system.

### Vehicle audio
- New engine synth with 6 profiles: kei 3-cylinder, NA 4-cylinder, high-revving NA, V6, turbo 4 and turbo 6.
- It simulates gears with shifts, a rev limiter bounce, load (muffled when you lift off), and turbo whistle with blow-off.
- Tyre squeal follows real slip angle and speed. Crash thuds scale with impact.
- CPU cars have 3D engine sound that fades with distance.

### Procedural track previews
- One renderer (`TrackPreview`) draws from the real route spline:
  - fitted to the box, keeping proportions
  - start/finish markers and direction chevrons
  - Reverse shown reversed, Technical/High Speed shown as width, arena bounds and obstacles drawn
  - cached per map/variant/mode
- Used on the menu race card, the race intro, the career and the online panel.
- **Race intro** (instead of a loading screen) appears during the countdown, with no extra delay. It shows:
  - map, variant, mode and route
  - length or estimated time, difficulty and rivals
  - your car and a driving tip

### Main menu
- Left rail with the original logo (unchanged file): QUICK RACE (red, slanted), ONLINE, STORY MODE (with progress), GARAGE, FREE DRIFT, SETTINGS, and a daily event line.
- Top right: driver level with an XP bar, and credits. A race-setup card with the map, a live route preview, variant and mode.
- Bottom right: car name, class, drive, HP, top speed, and your next unlock.
- **Shared style:** slanted bold headings and angular panels are applied across the garage, results, online and career screens.

### Progression
- **XP and driver levels:**
  - finish +100, online +50, win +100, clean race +40, long drift +40, new record +60
  - level-up messages
- **Car classes:** Starter, Street, Touge, Pro, Legend, assigned from each car's specs.
  - Each class needs a driver level, then **either** a story rival win **or** online races, so both offline and online players can progress.
  - Legend also needs a best score. Cars are bought with credits.
- **Garage:** locked cars show their class, requirements with progress, price and a BUY button. There's a short unlock message.
- **Your save:** existing saves keep all cars. Nothing is locked after the fact. New players start with the 6 Starter cars. Settings → "New career" wipes progress (it asks twice) if you want to try the progression from the start.


## 2026-12-09 (c): lighting, shadows and shaders overhaul, plus the damage model
Backup: `/home/claude/backup_godot_20261209_1832`. Physics, gameplay, multiplayer and progression are untouched, apart from the damage model below, which you asked for.

### Rendering (all in the "rendering" section of main.gd)
- **Per-environment looks** (sunset, dusk, noon, night, plus wet), applied centrally on every map load. Each sets:
  - sun colour, angle and energy
  - a cool sky ambient against warm sun
  - ACES tonemapping and exposure
  - subtle saturation and contrast grading
  - depth fog with aerial perspective for mountain haze
  - headlight strength (off at noon, strong at night)
- Wet: dimmer sun, desaturated, glossy darker asphalt, thicker haze.
- Street lamps at night: physically softer falloff, scatter in volumetric fog, and fade beyond 90 m (no lighting cost on distant objects).
- **Bloom:** now restrained (threshold about 1.0, mid levels only, no bloom wash).
- **Vignette:** optional and subtle, Medium and High only, one cheap 2D quad.
- **Shadows:**
  - Distance-based cascades: Low 1 cascade / 60 m, Medium 2 / 90 m, High 4 / 120 m with blended splits.
  - Bias tuned against acne, soft PCF filtering per preset, 2048 shadow atlas on Low.
- **Contact shadows:** a soft radial decal under every car (player, CPU, online), with one shared texture. It works on Android too. Cars sit on the road instead of floating.
- **Ambient occlusion:** subtle SSAO on Medium (half resolution) and High. It doesn't affect direct light, so there are no black outlines.
- **Reflections:** SSR on High. Every preset reflects the sky (environment map), so paint, glass and wet roads reflect everywhere.
- **Volumetric fog:** High only, with low-resolution froxels (64×48). Density is low enough to keep the racing line clear. Headlights and lamps scatter in it.
- **Car materials:** clear-coat paint with a light metallic flake, metallic rims, matte rubber tyres, glossy glass, and emissive head and tail lamps. Works for Scitizia and your hand-built cars.
- **Garage showcase:**
  - Warm workshop key light with shadows, and cool daylight through the "door" with a soft light shaft.
  - Glossy clear-coat floor, slow dust motes in the light, and a warm fill light.
  - Replaces the pink/blue club lights.
- **Graphics presets** Low / Medium / High (Settings, or Q / RB), saved.
  - Default: High on PC, Medium on phones. Old "fast" saves become Low.
  - Low also uses FXAA instead of MSAA and 80% resolution. FPS is capped at 60.

### Damage model (hard crashes only)
- Light and moderate hits never damage the car. Each heavy crash (over 9.5 m/s) adds damage.
- Effects stay small: up to 7% less top speed, a slight steering pull, a bent wheel with toe on the struck side, a lean, and steam from the engine bay above 45%.
- The car is fully repaired at the start of each race. Damage isn't sent online (other players don't see it).


## 2026-12-09 (b): matchmaking, co-op tandem, touge races, rest of the master prompt
Backup of the previous version: `scripts/main.gd` was copied to `/tmp/main_before_p2.gd` before this pass.

### Fixed
- An indentation error from pass (a) in `_process`: the km/h line was left inside the wrong block. Godot would have refused to load the script.

### Online matchmaking
- New `server/relay.js`: a matchmaking and relay server with no dependencies.
  - **Quick match:** puts you with other players waiting for the same mode. Rooms hold up to 6 drivers. The lobby starts after 10 s (sooner when 2+ people are in). CPU cars fill the empty spots.
  - **Private rooms:** 4-letter codes.
  - **Host migration:** if the host leaves, the next player takes over.
  - **Rematch:** quick-match rooms automatically start the next round about 10 s after the results.
- Tested in this environment: `node server/test.js` passes 10/10 (matchmaking, host-only start, relay, host migration, codes, bad code).
- Same-Wi-Fi hosting without a server (ENet) is still there. Both transports use the same game messages.
- If the server is unreachable or the connection drops mid-race, you continue offline with a message.

### Game modes (menu: Mode button)
- **Score Attack:** the existing mode.
- **Tandem (co-op):** chase a CPU lead car or your friends.
  - Drifting within 12 m of a partner multiplies points by 1.5, and within 6 m by 2. The HUD shows "TANDEM x2".
  - The results show a team score (sum of everyone).
- **Touge Battle:** a 2-lap race against CPU rivals or online players.
  - Live lap and position on the HUD. Results are ordered by finish time. DNF shows % completed.
  - Drift points still count as a style score. Podium credit bonus.
  - If an arena map is selected, it switches to a mountain pass.

### Track variants
Added Wet (rain, darker sky, shiny ground, 15% less grip), Technical (20% narrower road) and High Speed (25% wider road). The full set is Standard, Reverse, Night, Sprint, Wet, Technical, High Speed.

### Upgrades and the showcase garage
- The Garage button opens a showcase: the car turns slowly under pink, blue and white studio lights.
- You can browse cars and buy Engine, Tyres and Steering upgrades, 5 levels each, saved per car.
- Returns diminish: each level adds 30% of what is left to the cap. Caps are Engine +16% (top speed +8%), Tyres +10% and Steering +8%. Cost rises with each level.

### Career
- The web campaign is ported: 5 chapters with comic strip art, story, dialogue and rivals, plus 30 missions.
  - Precision, drift score, checkpoint sprint, tandem chase, combo, rival duel.
  - Missions unlock in order and pay their reward once.
  - Rival duels race the chapter's named rival (labelled CPU).

### Daily event
- A rotating map, variant and mode each day, with 2× credits for the first run.


## 2026-12-09: master prompt pass (P0 + part of P1)
Backup of the previous version: `backup_godot_20261209_1810/`. The handling code (`_step_car`) is unchanged.

### Drift scoring and collisions
- The impact severity system replaces "any hit over 5 m/s ends the chain":
  - **Light** (under 5 m/s into the wall or car): the chain is kept, with a small camera tick and a 0.5 s grace period.
  - **Moderate** (5–9.5 m/s): the multiplier is halved once and the chain is kept. A 0.8 s grace period follows, and more bumps in that window don't stack.
  - **Heavy** (over 9.5 m/s) or a manual reset: the chain is lost and a "CRASH" message appears.
- The chain doesn't bank during a grace period, so the streak continues if you get back into the drift.
- Fixed a frame-rate bug where drift points were counted with dt twice. Phones running at 30 fps were scoring about 2× more than PCs at 60 fps. The rate is now per second and matches the old 60 fps value.
- Added a 3-2-1-GO countdown before every race. Controls and bots are frozen during it.

### CPU rivals
- Each rival has a personality: Aggressive, Technical, Veteran, Rookie, Speed or Balanced. It sets pace, preferred line, line wander, mistake rate (spin-outs that break their chain) and drift angle.
- Rivals steer around you and never push into you from behind. They slow to your pace if they're boxed in.
- Contact with rivals is soft: the cars separate, and a light bump keeps your chain (it goes through the same severity system).
- Rivals score with exactly the same rules as you: angle × speed, multiplier, 1.2 s bank.
- Each rival has a floating "Name · CPU" tag. Rivals are never presented as human players.

### Results / Quick Race
- New results panel with **Rematch** (Enter / A), **Next track ▶** and **Menu** (Esc), showing a leaderboard with each rival's personality.
- Quick match is still a single tap from the home screen.

### Online (new)
- Online card: **Host a room** or **Join** with a room code or IP, using ENet on UDP port 7777 and up to 6 drivers.
- The room code is the host's LAN address in base 36, so it works on the same Wi-Fi without extra setup.
- The host's lobby auto-starts after 8 s or on "Start now". CPU cars fill the grid to 5 drivers.
- Synced start: the host sends map, variant and bot count, and everyone runs the same countdown.
- Positions are sent 20×/s and interpolated. Live scores are shown during the race. Final scores are sent reliably and the results update when they arrive.
- The host is authoritative for CPU cars, so everyone sees the same rivals and scores.
- Disconnects: a guest leaving is removed with a message. If the host leaves, the race continues offline. Joins time out after 8 s with a message. Leave/close works at any point.

### Track variants
- New menu button: Standard / Reverse / Night / Sprint (60 s). It works on all 7 maps and is saved.

### Cars
- Added your hand-built **Roadstar NA** (light and balanced), **Alpo Works** (agile) and **Haijin Kei Truck** (low grip, playful). They're appended to the list so saved car choices don't shift.
- Their wheels get a pivot at the tyre centre, so they spin and steer instead of orbiting the car origin.

### Save data
- Writes are atomic: data goes to `save.tmp`, the old file is kept as `save.bak`, then the new one is renamed in.
- On load, a damaged `save.json` falls back to `.bak` and then `.tmp`. Values are type-checked and negative credits or best score are clamped.

## Breakable parts on every car
- All cars now have breakable front and rear bumpers and left and right side skirts. Before, only the Roadstar, Alpo and Haijin did.
- Cars built from a single mesh get these four parts cut out of their body mesh when the car loads.
- These parts behave like the hand-built ones: they hang, tear off and leave a hole. You can refit them at Ishikawa or fit a mismatched panel from the scrapyard. Their part states save and sync online.

## Art-pack campaign & world expansion (ALL_IN_ONE brief)
- **Cutscene director:** cutscenes are data-driven, and all 26 pack beats are mapped onto existing missions (see CAMPAIGN_ADAPTER.md).
  - Pre-mission scenes play before the race. Success scenes play once, on first clear only. Failing or retrying never advances the story.
  - Skip and replay never grant rewards; the existing reward guard is unchanged.
- **Presentation:**
  - The 8 widescreen paintings are full-screen establishing art. The baked empty dialogue bars on `harbor_meet` and `qualifiers` are cropped off, so there is only ever one runtime dialogue panel.
  - Speakers appear as angled speaker cards at about 1.8× the crop size, with name plates in the character's accent colour. The previous speaker stays on screen as a dimmed reaction inset.
  - The player uses the four real alpha pose sprites: walks in, then front, side or crouch depending on the line.
  - Overlays: snow on snow art, rain in chapter 5 shop scenes, speed lines on the final duel.
  - Camera push from 1.00 to 1.06. Music goes silent on emotional beats.
  - New "Story motion: full/reduced" setting.
- **Spoiler gates:** Sho's unmasked card, the memories painting and the chapter 5 photo panel stay locked until "The Photo" (c5_5) is cleared.
- **Chapter select:** shows the 9 new chapter panels, spoiler-gated.
- **Free roam (Kanagawa Bay):**
  - The 8 existing POIs now use the supplied GLB buildings: vertex-colour material, placement slab hidden, warm forecourt light. Kenney buildings are kept clear of every POI.
  - 11 new POIs: Midnight Junction PA, used-car dealer, old town, arcade, underground car park, drift academy, concrete arena, Sunset Ridge, Daichi's old workshop, Redline Raceway and a secret practice spot. Each has real activities built on existing events.
  - Locations gated by chapter show "???" until you reach that chapter.
  - Discovering a location pays +100 CR and 30 XP once per location; discoveries are saved.
  - The world clock now has weekdays and is saved: Thursday mountain run at the rest stop, Friday meets at the harbour and the PA. Weekly bonus is 600 CR, once per in-game week.
  - Full restoration (2500 CR) at the old workshop.
  - Dialogue at a POI shows that location's art as a framed inset over the dimmed game view, never stretched full-screen.
- **Damage:** under 25% damage, handling and top speed are no longer affected; cosmetic damage stays.
- **Save:** new keys `disc`, `wk`, `rmotion`, `clock` are added through the existing default-merge migration.

## Real deformation and panel loss
- **Dents:**
  - Dents are aimed at the car's own bounding box, so they work on every model size. They are deeper (up to 26 cm) and crumple the surface.
  - Vertex normals are bent too, so the creases catch the light.
  - Detached panels dent as well.
- **Saved dents:** dents are kept per car (the last 14 impacts) and come back on load. A full repair or restoration clears them.
- **Breakable panels:** every car can now lose its front fenders, doors and bonnet, as well as bumpers and side skirts. Hand-built parts on the Roadstar, Alpo and Haijin are kept, and only the missing panel types are cut from the body.
- **Impact location:**
  - Impacts pick the panels nearest the hit point: side hits take doors and skirts, corners take fenders. Heavy hits damage up to 3 panels.
  - Lamps only break on front and rear hits.
- **Hanging panels:** they hang realistically. Doors swing open on their front hinge, the bonnet pops up, fenders and bumpers droop. Torn-off panels tumble from their own centre.

## Controls: touch, keyboard/mouse, controller
- **Input detection:** the game uses whichever device you touched last: keyboard and mouse, controller or touch. Touch-emulated mouse events are ignored.
  - That device decides the on-screen hints and the POI prompts ("press Enter / Start / tap").
  - It also decides whether the touch pad is visible.
  - A small toast appears when you switch device.
  - Plugging in a controller switches to it automatically.
- **Touch:** the old single-touch buttons are replaced with a real multi-touch pad, so you can steer and use the gas at the same time.
  - The left side steers: tap left or right for full lock, or slide your thumb for analog steering.
  - Right side: GAS, BRAKE and E-BRAKE pedals you can slide between without lifting your thumb.
  - Short vibration on the e-brake.
  - New "Touch gas: automatic" setting (SkidStorm style): the car accelerates on its own and you just brake.
  - All inputs are released when the pad hides, so nothing gets stuck on.
- **Controller:**
  - The menus get controller focus: navigate with the d-pad or stick and press A. Focus is released while driving and in cutscenes.
  - Steering has a gentle response curve, so small stick moves are precise.
  - RB is now a second e-brake. It used to switch graphics quality mid-race.
  - The radio moved from Back to R3, so Back now reliably returns to the menu.
- **Keyboard:** Shift is a second e-brake and Backspace a second reset.

## Android performance, touch controls, branding, itch.io
- **Android performance:**
  - No MSAA on mobile; FXAA on Medium and High.
  - Smaller shadow maps (1–2K) with a shorter shadow distance and hard shadows on Low and Medium. The camera's far distance is 700 m.
  - Dynamic resolution keeps 60 fps by scaling between 55% and 100%, with FSR 1 upscaling below 85%.
  - Small scenery and lamps fade out with distance, and lamps no longer cast shadows on mobile.
  - Particle counts are cut to 35–55% on mobile.
  - Project overrides for mobile: MSAA off and a 2048 shadow atlas.
- **Touch controls:**
  - All controls stay inside the screen's safe area (notches, rounded corners).
  - New on-screen pause (II) and reset (⟲) buttons. Before, touch players could neither leave a race nor reset the car.
  - Optional **tilt steering**: tap the left side to re-centre.
  - Phones vibrate on crashes.
- **Branding:**
  - New app icon: the hero car with a 浪人 badge, plus an adaptive icon for Android.
  - Anime drift splash screen made from the key art, replacing the Godot logo.
- **CI:**
  - A headless smoke test runs the game for about 10 s and lists any script errors.
  - Optional automatic itch.io upload with butler (`BUTLER_API_KEY` secret, `ITCH_TARGET` variable).

## Drift assist mode
- New **Drift assist** toggle in Settings. It's an automatic throttle that holds a slide and backs off before a spin. Braking still works normally.
- XP is halved for any race driven with assist on.
- Assist is disabled in multiplayer, so online races stay fair.
