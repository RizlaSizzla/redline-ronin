# Test notes: be honest about what was checked

Godot is **not available** in the environment where these changes were written, so:
- **Nothing in this pass has been run.** The code was written and reviewed by reading it, but it hasn't been parsed or played.
- No APK was built: there's no Godot, Android SDK or export templates here.
- The online mode has not been tested between two devices.

## Please check in order (F5 in the editor)
1. The project opens with no script errors. If one appears, send me the line number and message.
2. Quick match: countdown, then race, then the results panel. Rematch, Next track and Menu all work.
3. Tap a wall lightly: the chain stays. Hit it harder: "BUMP · multiplier halved". Full speed: "CRASH".
4. Rivals: tags read "Name · CPU", they go around you, and they occasionally spin (Rookie most often).
5. Garage: cycle to the last 3 cars (Roadstar NA, Alpo Works, Haijin). Wheels spin in place, not around the car. The models aren't black (missing normals should be generated on import; if they're black, tell me).
6. Variant button: Reverse drives the other way, Night is dark with lamps, Sprint is 60 s.
7. Online on two PCs/phones on the same Wi-Fi: one taps Host, the other types the room code and Joins. The countdown starts together, you see each other's car with a pink name tag, and the results show both scores.
8. Close the game during a race and reopen it: credits and best score are still there.

## Added in pass (b): please check
9. Mode button: Tandem shows "TEAM" and "TANDEM x2" near the lead car. Touge Battle shows LAP/P and ends after 2 laps.
10. Variants Wet, Technical and High Speed. Rain should follow the car.
11. Garage: car turns, lights on, upgrades cost credits and change the stats line.
12. Career: chapters, art strips, missions unlock in order, results say MISSION COMPLETE or the goal.
13. Daily event card plays a fixed combo for today.
14. Online with the server: run `node server/relay.js` on a PC, set Server to `ws://<pc-ip>:8080` on two devices, and press Quick match online on both.

## Added in pass (c): please check
15. Each map looks different: sunset warm, noon neutral, night lamps glowing, Wet glossy. Bloom is not overpowering.
16. Cars have a soft shadow underneath, paint has a clear-coat shine, tyres are matte.
17. Settings → Graphics cycles Low/Medium/High. Compare FPS (Godot: Debug → Monitors, or the editor FPS counter).
18. Garage: warm and cool lights, glossy floor, dust in the air.
19. Crash at full speed 2–3 times: "HEAVY CRASH · damage %", the car pulls slightly and steams. Next race it's repaired.

## Added in pass (d): please check
20. Music: plays a full song, then the other. No 0.7 s loop. Volume setting is saved.
21. Garage: the car stays still, only the camera moves (first open, after switching cars, after a race).
22. CPU cars: smooth steering, slowing before corners, sliding with countersteer, passing without ramming. Try Reverse too.
23. Engine sound differs between Haijin (kei), Roadstar (NA) and an AWD car (turbo whistle and blow-off). Tyres squeal in drifts.
24. Menu: preview matches the map, flips with Reverse, intro panel during the countdown.
25. Settings → New career (tap twice): only Starter cars, garage shows requirements, finishing races gives XP.

## Added in pass (e): please check
26. Drift chains bank quickly once you straighten. Scoring feels fairer.
27. Side-by-side with CPU cars: bodies touch but don't overlap.
28. CPU cars hold visible drift angles with smoke and marks.
29. Crash hard into a wall: the body dents where it hit.
30. No siren sound while drifting. The engine has more low end. Tracks Redline Rush, Neon Toll and Touge Dawn play.
31. Rooftop Lot: city, parapet, floodlights. Passes: trees and grass. Docks: yard props. Minimap top right.

## Added in pass (f): please check
32. Radio widget shows station, track and artist. N/B/K and its buttons work. A song keeps playing through several quick races.
33. Settings: Music Adaptive/Radio/Shuffle, Story overrides radio, Engines/Effects volume, Credits.
34. Story Mode: Prologue mission 1 shows the scene with Gen. Skip works. Win/lose lines appear in the results. CONTINUE picks up the next mission.
35. Loaner missions (Ramen Run uses the kei truck) give your own car back afterwards.

## Known limitations
- Unused uploads: Ultimate Stylized Nature (395 MB, mostly .blend/.fbx) and the Kenney Nature Kit. The KayKit packs already cover trees and rocks in one consistent style. I can swap in or add Kenney cliffs or fences if you want.
- No performance numbers and no APK: nothing could be run here. The engine synth runs in GDScript (about 370 samples per frame). If phones stutter, say so and I'll lower its sample rate.
- No performance numbers: nothing could be run here. Please note FPS on your PC and phone per preset.
- Android uses Godot's Mobile renderer, which has no SSAO, SSR or volumetric fog. On phones the look comes from the lighting, contact shadows, materials, sky reflections and fog. That's on purpose, not a bug.
- No baked lightmaps: the maps are built in code at runtime, so baking isn't practical. Contact decals and SSAO stand in for it.
- The garage is a lit set around the car on the current map, not a separate building.
- The relay server is tested on its own (10/10). The Godot side of it is not. The server isn't deployed yet: put it on Render (server/README.md) and set the address in Online → Server.
- Mission targets and Touge CPU pace are first guesses and will need tuning after playing.
- Remote players are "ghosts": they don't collide with you (this avoids unfair lag hits).
- Android: tick **INTERNET** and **ACCESS_NETWORK_STATE** permissions in the Android export preset, or online won't connect.
- Not done in this pass (P1/P2): upgrades with diminishing returns, showcase garage room, campaign/comic port, weather, rotating events, Technical/High Speed/Wet/Construction variants, garage and results visuals matching the web version.

## 2026-12-09 art-pack pass: what was actually tested
Godot isn't available in the build sandbox, so nothing below was run in the engine.
- `tools/lint.py scripts/main.gd`: 0 issues. This is a static GDScript check for brace, indentation and duplicate-declaration errors.
- `tools/tests/test_campaign_adapter.py`: passes. It checks that:
  - all 26 pack missions are mapped and all 25 target missions exist;
  - every line has the right shape;
  - every referenced art and card file exists;
  - no unmasked or photo content appears before c5_5 in unlock order;
  - the runtime gate code is present;
  - the win scene only fires on first clear;
  - all 19 POIs are unique and spaced along the loop;
  - all GLB and plate files exist.
- Image crops were inspected visually: speaker cards are trimmed, and the baked dialogue bars are removed.
- **Not tested:** in-engine run, controller/touch on device, Android/Web performance, GLB import result, and multiplayer regression. Please run the editor once to import the new GLBs and PNGs, then report any errors.
