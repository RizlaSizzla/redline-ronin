# Generates scripts/music_manifest.gd and MUSIC_CREDITS.md from the curated soundtrack list.
import json, os
D = {l.split()[0]: float(l.split()[1]) for l in open("/tmp/durs.txt") if len(l.split()) == 2}
LIC = {
 "displaced777": ("displaced777 (Bohdan Maznychenko)", "Free Phonk / Wave Game Music: free for game developers, credit appreciated", "https://playa777.itch.io/free-phonk-wave-game-music"),
 "kuro": ("KURO VANTA", "Free Starter licence: free in commercial and free games; no redistribution as a sound pack; no Content ID. AI-generated (ACE-Step) by the publisher", "inble.gumroad.com/l/hzlac"),
 "janevo": ("Janevo", "Trap Music Pack licence: free in commercial games; no resale or redistribution of the files on their own; no Content ID", "https://janevo.itch.io"),
 "yannz": ("YannZ (Yanni Ziangos)", "YannZ Game Music Pack licence (indie): credit REQUIRED: 'Music by YannZ – https://yannz41.itch.io'", "https://yannz41.itch.io"),
 "tanner": ("Tanner Helland", "CC BY 4.0: credit required", "https://tannerhelland.com"),
 "own": ("Redline Ronin (synthesized for this game)", "Project's own", "tools/music_gen.py"),
}
STATIONS = [
 {"id": "t2am", "name": "TOKYO 2AM", "freq": "86.0", "genre": "Night wave · phonk wave", "tag": "The city never sleeps.", "col": "#8f8cff", "col2": "#2a1f4d"},
 {"id": "ru", "name": "RONIN UNDERGROUND", "freq": "93.6", "genre": "Drift phonk · eurobeat · breaks", "tag": "No rules. No straight lines.", "col": "#e8493f", "col2": "#2a0c10"},
 {"id": "ss", "name": "STREET SYNDICATE", "freq": "98.4", "genre": "Trap · hip-hop · bass", "tag": "Respect is earned.", "col": "#d9b45a", "col2": "#241f12"},
 {"id": "dg", "name": "DESERT GHOSTS", "freq": "104.2", "genre": "Sunset wave · chill grooves", "tag": "Lose yourself in the road.", "col": "#f08a4b", "col2": "#33180c"},
 {"id": "rf", "name": "REDLINE FURY", "freq": "106.6", "genre": "Metal · acid breaks · dark phonk", "tag": "Beyond the limiter.", "col": "#d6d6da", "col2": "#200608"},
]
# id, title, licence key, station, genre, intensity, mood, environments, modes, story
T = [
 ("t2am_nostalgia_ocean", "Nostalgia Ocean", "displaced777", "t2am", "phonk / house / wave", 2, "nostalgic", ["menu", "night", "harbor"], ["free", "any"], ["prologue", "epilogue"]),
 ("t2am_frozen_dreams", "Frozen Dreams", "displaced777", "t2am", "wave phonk", 3, "cold, driving", ["night", "snow", "touge"], ["score", "touge"], ["mountain"]),
 ("t2am_drowning", "Drowning", "displaced777", "t2am", "wave", 3, "melancholy", ["night", "wet", "menu"], ["any"], ["setback"]),
 ("t2am_transcendental", "Transcendental", "displaced777", "t2am", "wave phonk", 3, "soaring", ["night", "touge"], ["touge", "score"], ["mountain", "finale-intro"]),
 ("t2am_way", "Way", "displaced777", "t2am", "wave phonk, dreamy", 2, "dreamy", ["night", "menu", "garage"], ["free"], ["reflective"]),
 ("t2am_rain", "Rain", "displaced777", "t2am", "wave, relaxing", 1, "calm, rainy", ["wet", "garage", "menu"], ["free"], ["reflective", "epilogue"]),
 ("t2am_silicon_age", "Silicon Age", "displaced777", "t2am", "synthwave", 2, "retro", ["menu", "garage", "city"], ["any"], ["prologue"]),
 ("t2am_waterway", "Waterway", "displaced777", "t2am", "wave phonk", 3, "flowing", ["night", "touge"], ["tandem", "score"], ["mountain"]),
 ("t2am_syntheticity", "Syntheticity", "tanner", "t2am", "synth", 2, "neon", ["menu", "city"], ["any"], []),
 ("dg_lost_in_the_sunset", "Lost in the Sunset", "displaced777", "dg", "wave", 2, "warm, wistful", ["sunset", "touge", "menu"], ["free", "tandem"], ["reflective", "epilogue"]),
 ("dg_sunburn", "Sunburn", "displaced777", "dg", "wave", 2, "lazy, golden", ["sunset", "noon"], ["free", "score"], ["reflective"]),
 ("dg_existential", "Existential (Chill)", "displaced777", "dg", "chillout", 1, "introspective", ["wet", "garage"], ["free"], ["setback", "reflective"]),
 ("dg_touge_dawn", "Touge Dawn", "own", "dg", "hip-hop, swung", 2, "easy, early morning", ["sunset", "noon", "touge"], ["free", "score"], ["reflective"]),
 ("ru_carpathian_skyline", "Carpathian Skyline", "displaced777", "ru", "drift phonk", 4, "aggressive, proud", ["touge", "harbor"], ["score", "touge"], ["rival"]),
 ("ru_comeback", "Comeback", "displaced777", "ru", "slap house", 4, "energetic", ["harbor", "city"], ["score", "touge"], ["comeback"]),
 ("ru_metropolis", "Metropolis", "displaced777", "ru", "trance-phonk", 4, "fast", ["city", "highspeed"], ["touge", "score"], []),
 ("ru_outlaws", "Outlaws", "displaced777", "ru", "wave phonk", 3, "defiant", ["harbor", "night"], ["score", "tandem"], ["crew"]),
 ("ru_fire_walk_with_me", "Fire Walk with Me", "displaced777", "ru", "breakbeat", 3, "tense", ["night", "city"], ["any"], []),
 ("ru_midnight_touge", "Midnight Touge", "kuro", "ru", "drift phonk", 4, "dark, driving", ["touge", "night"], ["touge", "score"], ["rival"]),
 ("ru_neon_clutch", "Neon Clutch", "kuro", "ru", "drift phonk", 4, "punchy", ["city", "harbor"], ["score", "tandem"], []),
 ("ru_hairpin_fever", "Hairpin Fever", "kuro", "ru", "drift phonk", 5, "relentless", ["touge", "technical"], ["touge"], ["rival"]),
 ("ru_redline_rush", "Redline Rush", "own", "ru", "eurobeat", 4, "euphoric", ["harbor", "highspeed"], ["score", "touge"], []),
 ("ss_trap_beat", "Trap Beat", "janevo", "ss", "trap", 3, "swagger", ["city", "harbor"], ["score"], ["crew"]),
 ("ss_funky_trap", "Funky Trap", "janevo", "ss", "trap", 3, "playful", ["city", "garage"], ["any"], ["humor"]),
 ("ss_future_bass_trap", "Future Bass Trap", "janevo", "ss", "future bass / trap", 3, "bright", ["city", "noon"], ["score", "tandem"], []),
 ("ss_trap_dance", "Trap Dance", "janevo", "ss", "trap", 4, "hype", ["city", "harbor"], ["score", "touge"], ["crew"]),
 ("ss_latin_trap", "Latin Trap", "janevo", "ss", "latin trap", 3, "groovy", ["city", "sunset"], ["any"], ["humor"]),
 ("ss_chill_trap_hop", "Chill Trap Hop", "janevo", "ss", "chill trap", 2, "laid back", ["garage", "menu"], ["free"], []),
 ("ss_neon_toll", "Neon Toll", "own", "ss", "trap", 3, "dark, steady", ["city", "night"], ["score"], []),
 ("ss_thugs", "Thugs", "tanner", "ss", "hip-hop", 3, "street", ["city", "garage"], ["any"], []),
 ("rf_pixel_damnation", "Pixel Damnation", "yannz", "rf", "metal / djent", 5, "furious", ["any"], ["touge", "score"], ["boss", "final"]),
 ("rf_revenges_waiting", "Revenge's Waiting", "yannz", "rf", "metal", 4, "menacing", ["any"], ["touge"], ["boss"]),
 ("rf_living_scorn", "Living Scorn", "yannz", "rf", "cinematic / ambient metal", 3, "dread", ["night"], ["any"], ["pre-boss"]),
 ("rf_apocalypse", "Apocalypse", "displaced777", "rf", "dark wave phonk", 4, "ominous", ["night", "harbor"], ["score", "touge"], ["boss"]),
 ("rf_shadows_of_chornobyl", "Shadows of Chornobyl", "displaced777", "rf", "acid breaks", 4, "urgent", ["night", "technical"], ["touge", "score"], ["boss"]),
]
tracks = []
for (tid, title, lk, st, genre, inten, mood, env, modes, story) in T:
    if tid not in D: print("missing", tid); continue
    a, lic, src = LIC[lk]
    tracks.append({"id": tid, "title": title, "artist": a, "file": f"res://music/{tid}.ogg", "station": st, "genre": genre, "intensity": inten,
        "mood": mood, "dur": round(D[tid], 1), "env": env, "modes": modes, "story": story, "license": lic, "source": src})
open("/home/claude/redline-ronin-godot/scripts/music_manifest.gd", "w").write("extends RefCounted\n# Generated by tools/music_manifest.py\nconst STATIONS = " +
    json.dumps(STATIONS, ensure_ascii=False, indent=1) + "\nconst TRACKS = " + json.dumps(tracks, ensure_ascii=False, indent=1) + "\n")
md = ["# Music credits\n", "All tracks below ship with the game. Each one's licence was checked against the file the artist ships with the pack, or the artist's store page. No track is from a YouTube rip, and no album art is used.\n",
      "## In-game credit line (Settings → Credits shows the same)\n",
      "Music by displaced777 · KURO VANTA · Janevo · YannZ (https://yannz41.itch.io, Spotify: https://open.spotify.com/intl-it/artist/76CUcHd0t0XViSm9YBbHBw) · Tanner Helland (CC BY 4.0) · original tracks by the Redline Ronin team\n",
      "\n| Track | Artist | Station | Length | Licence | Source |\n|---|---|---|---|---|---|"]
SN = {s["id"]: s["name"] for s in STATIONS}
for t in tracks:
    md.append(f"| {t['title']} | {t['artist']} | {SN[t['station']]} | {int(t['dur'])//60}:{int(t['dur'])%60:02d} | {t['license']} | {t['source']} |")
md.append("\n## Not included\n- **Desert Rock pack ('for itch', 13 GarageBand tracks):** excluded. The files carry no artist, licence or source information, so distribution permission can't be confirmed. If you tell me the itch.io page, I can add them to DESERT GHOSTS (the manifest already supports it).\n- **Night Wave tracks not picked:** Broken Hopes, Disintegration, Don't Give Up, Follow Your Dreams, Till The End. These were left out to keep download size down. Alternate formats (MP3 copies of OGG tracks, the WAV and MP3 versions of the YannZ pack, and the intro-tag-only file) were dropped as duplicates.\n- **Licences:** none of these permit redistributing the audio files on their own, so don't publish the music folder separately. Don't register gameplay videos with Content ID claims on this music.\n")
open("/home/claude/redline-ronin-godot/MUSIC_CREDITS.md", "w").write("\n".join(md) + "\n")
print(len(tracks), "tracks")
