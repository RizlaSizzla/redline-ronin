#!/usr/bin/env python3
"""Static checks for the art-pack campaign adapter (Godot is not available in the build sandbox)."""
import os, re, json, sys
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
def gd_const(path, name):
    s = open(os.path.join(ROOT, path)).read()
    m = re.search(r"const %s = (.*?)\n(?:const |\Z)" % name, s, re.S)
    return json.loads(m.group(1))
fails = []
def check(c, msg):
    if not c: fails.append(msg)
beats = gd_const("scripts/story_beats.gd", "BEATS"); panels = gd_const("scripts/story_beats.gd", "PANELS")
camp = gd_const("scripts/campaign_data.gd", "DATA")
order = [m["id"] for ch in camp["chapters"] for m in ch["missions"]]
check(len(order) == 49, "campaign has 49 missions")
srcs = set()
for gid, B in beats.items():
    srcs |= set(B["src"])
    check(gid == "@shop" or gid in order, "mapped mission exists: " + gid)
    for k in ("pre", "win"):
        for ln in B[k]:
            check(len(ln) == 4 and ln[1].strip() != "", "line shape %s" % gid)
            if ln[3]: check(os.path.exists(os.path.join(ROOT, ln[3][6:])), "art exists " + ln[3])
            who = "king_unmasked" if ln[0] == "king" and "unmasked" in ln[2] else ln[0]
            check(os.path.exists(os.path.join(ROOT, "campaign/cards/card_%s.png" % who)), "card exists " + who)
story = json.load(open(sys.argv[1])) if len(sys.argv) > 1 else None
if story:
    pack = {m["id"] for ch in story for m in ch["missions"]}
    check(pack == srcs, "all pack missions mapped: missing %s" % (pack - srcs))
for p in panels: check(os.path.exists(os.path.join(ROOT, p[6:])), "panel " + p)
# spoiler gate: unmasked Sho / photo painting only in missions that unlock after c5_5 is cleared,
# or in c5_5's own success scene (runs after the clear is recorded)
gate = order.index("c5_5")
for gid, B in beats.items():
    for k in ("pre", "win"):
        for ln in B[k]:
            spoil = ("unmasked" in ln[2]) or ("memories" in ln[3])
            if spoil and gid != "@shop":
                i = order.index(gid)
                check(i > gate or (i == gate and k == "win"), "spoiler leak in %s:%s" % (gid, k))
s = open(os.path.join(ROOT, "scripts/main.gd")).read()
# runtime gate code present where it must be
check('_spoiler_ok() -> bool:\n\treturn save.camp.has("c5_5")' in s, "gate function")
check('if who == "king" and ex.contains("unmasked") and _spoiler_ok()' in s, "card gate")
check('if p.contains("memories") and not _spoiler_ok()' in s, "art gate")
check('if ch == 5 and not _spoiler_ok()' in s, "chapter panel gate")
# reward duplication: win scene / bonus only on first clear
check('last_earned += int(mission.reward); win_scene = String(mission.id)' in s, "win scene only on first clear")
check(s.index('if _done(String(mission.id)): return "Mission complete (already cleared)"') < s.index('win_scene = String(mission.id)'), "replay returns before reward")
# every res:// literal for new assets exists
for p in set(re.findall(r'"res://(campaign/(?:cine|cards|player|world|panels)/[^"%]+|world/[^"%]+)"', s)):
    check(os.path.exists(os.path.join(ROOT, p)), "literal asset " + p)
for key in re.findall(r'"model": "([a-z_]+)"', s) + list(gd_const_s := []):
    check(os.path.exists(os.path.join(ROOT, "world/%s.glb" % key)), "glb " + key)
for k in ["ishikawa_motors", "ramen_shop", "convenience_store", "petrol_station", "mountain_rest", "scrapyard", "harbor", "rooftop", "arcade"]:
    check(os.path.exists(os.path.join(ROOT, "world/%s.glb" % k)), "glb " + k)
    if k != "arcade" or True: pass
for k in ["ishikawa_motors", "ramen_shop", "convenience_store", "petrol_station", "mountain_rest", "scrapyard", "harbor", "rooftop", "arcade"]:
    check(os.path.exists(os.path.join(ROOT, "campaign/world/%s.jpg" % k)), "plate " + k)
# POI ids unique and spaced along the loop
ats = sorted((float(a), i) for i, a in re.findall(r'\{"id": "([a-z]+)", "name": "[^"]+", "jp": "[^"]+", "at": ([0-9.]+)', s) for _ in [0]) if False else None
pois = re.findall(r'\{"id": "([a-z]+)", "name": "[^"]+", "jp": "[^"]+", "at": ([0-9.]+), "side": (-?1)', s)
check(len(pois) == len({p[0] for p in pois}) == 19, "19 unique POIs (got %d)" % len(pois))
for side in ("1", "-1"):
    a = sorted(float(p[1]) for p in pois if p[2] == side)
    for x, y in zip(a, a[1:]): check(y - x >= 0.029, "POI spacing side %s %.2f/%.2f" % (side, x, y))
print("\n".join("FAIL " + f for f in fails) or "all adapter checks passed")
sys.exit(1 if fails else 0)
