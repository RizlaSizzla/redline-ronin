# Art pack → game campaign adapter

The ALL_IN_ONE pack (`mission_story.json`) uses 26 story mission IDs. The game already has 49 playable missions (`scripts/campaign_data.gd`). Every pack mission is mapped onto an existing mission, so no playable mission was replaced and no new mechanics were invented. `tools/import_aio.py` imports the art and writes `scripts/story_beats.gd`.

| Pack ID | Game mission | Note |
|---|---|---|
| drift_bowl | c0_1 Shop Keys | |
| ramen_run | c0_2 Ramen Run | |
| follow_gen | c0_3 Night Shift | |
| friday_meet | c1_1 Tourist | |
| sticker_run | c1_4 Underdog Special | |
| crane_bay | c1_6 Harbor Fox | |
| myogi_down | c2_3 Downhill Lessons | |
| myogi_up | c2_4 Uphill Stubborn | |
| snow_line | c2_5 Snow Line | |
| ren_duel | c2_6 The Quiet Line | |
| syndicate_trial | c3_1 Job Interview | |
| league_entry | c3_6 Boss Fight, Kind Of | |
| qualifier | c4_1 Qualifier Heat | |
| three_am | c4_4 Harbor Fox Returns | music falls silent |
| harbor_final | c4_6 King of the Docks | |
| rain_drive | c5_1 Parts Delivery | rain overlay |
| old_photo | c5_5 The Photo | **spoiler gate**: memories art and Sho unmasked unlock on this clear |
| timing_logs | c6_3 Evidence | |
| clean_race | c6_4 Hammer's Choice | |
| drivers_league | c6_5 All Crews | |
| sho_confession | c7_6 The Last Ronin (pre) | story-only checkpoint, plays before the duel, silent |
| last_duel | c7_6 The Last Ronin | |
| homecoming | Ishikawa Motors POI in free roam | Plays when you visit the shop after c7_6. If you never visit, it plays before c8_1. |
| thursday_run | c8_1 Thursday Run | |
| cheap_car_cup | c8_2 Starter Cup | |
| last_roadstar | c8_3 Roads Never End | |

Substitutions:
- The 23 game missions with no pack beats keep their own dialogue and the chapter art.
- Speaker IDs are mapped: `player` → `you`, and `sho_masked`/`sho_unmasked` → `king`, with the expression `unmasked`.
- The pack's lines close each exchange, after the mission's existing lines. Duplicate lines are skipped.
