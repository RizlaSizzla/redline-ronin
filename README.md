# Redline Ronin — Godot 4 port (prototype)

Open with **Godot 4.3 or newer**: Project Manager → Import → select `project.godot` → Edit → press F5.
The first open imports the car/prop .glb files (takes a few seconds).

## Controls
- Keyboard: W/S or arrows = gas/brake, A/D = steer, Space = e-brake, R = reset to track, Esc = menu, Enter = start
- Controller: right/left trigger = gas/brake, left stick = steer, X = e-brake, Y = reset, Start = race
- Touch (phones): on-screen ◀ ▶ GAS BRK E-BRAKE buttons; in the menu tap left/right half to change car, tap top area to race

## What's in
- 23 cars (Scitizia Frota 64, CC0), spinning/steering wheels, body roll, real-time shadows
- Touge pass track with kerbs, guard rails, chevrons, lamps, trees and rocks (Scitizia Props 64, CC0)
- Arcade drift model (slip-angle grip falloff, power-over for RWD, countersteer assist, e-brake)
- Drift scoring with chains, multiplier, banking, impact severity (light bumps keep the chain, moderate halves the multiplier, heavy crashes end it); 90 s runs, best score + credits saved
- Tyre smoke, skid marks, sunset sky, glow, SSAO, fog, filmic tonemapping
- Music (Tanner Helland, CC BY 4.0) and a generated engine sound

## Android
Editor → Project → Install Android Build Template, then Project → Export → Add "Android"
(needs the Android SDK + export templates set up in Editor Settings) → Export Project → .apk.
The project uses the Mobile renderer on phones automatically.

## Online
Menu → Online:
- Quick match online / Create private room / Join with a 4-letter code: needs the relay server (server/README.md, free on Render). Set its address in the Server field.
- Host on this Wi-Fi: no server. Others join with the 6–7 character code. UDP port 7777.
Android export: enable the INTERNET and ACCESS_NETWORK_STATE permissions.

See CHANGELOG.md, TEST_NOTES.md (what is and isn't verified) and LICENSES.md.

## Not ported yet (still in the web version)
Garage parts and liveries. In the menu: ◀ ▶ car, ▲ ▼ map (W/S, D-pad), M music, Q graphics quality.
