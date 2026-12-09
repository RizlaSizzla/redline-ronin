# Source of truth for the Redline Ronin campaign. Generates scripts/campaign_data.gd and the docs.
# maps: 0 Harbor Docks, 1 Rooftop Lot (night), 2 Drift Bowl, 3 Myogi Ridge, 4 Usui Serpent, 5 Akagi Downhill, 6 Hokkaido Snow Pass
# variants: 0 Standard 1 Reverse 2 Night 3 Sprint 4 Wet 5 Technical 6 High Speed
# modes: 0 Score Attack, 1 Tandem, 2 Touge Battle | goals: score, chain, place, clean, time
# AI personality: 0 Aggressive 1 Technical 2 Veteran 3 Rookie 4 Speed 5 Balanced
# stations: t2am, ru (Ronin Underground), ss (Street Syndicate), dg (Desert Ghosts), rf (Redline Fury)
import json
CHARS = {
 "gen": {"name": "Gen Ishikawa", "nick": "Oyaji", "color": "#c9b38a", "station": "t2am", "car": "roadstar"},
 "taku": {"name": "Taku Hayase", "nick": "Turbo", "color": "#ffb347", "station": "ss", "car": "haijin"},
 "mika": {"name": "Mika Kurose", "nick": "Harbor Fox", "color": "#e8493f", "station": "ru", "car": "raijin"},
 "ren": {"name": "Ren Akiyama", "nick": "The Quiet Line", "color": "#8fa7ff", "station": "t2am", "car": "tsubame"},
 "hana": {"name": "Hana Tachibana", "nick": "Boss", "color": "#d9b45a", "station": "ss", "car": "kaiju"},
 "daichi": {"name": "Daichi Mori", "nick": "Sensei of Rust", "color": "#d98b4a", "station": "dg", "car": "kumo"},
 "kai": {"name": "Kai Domon", "nick": "Hammer", "color": "#b0b4bb", "station": "rf", "car": "basalt"},
 "king": {"name": "The Masked King", "nick": "Sho Ishikawa", "color": "#f20b36", "station": "rf", "car": "arashi"},
 "you": {"name": "You", "nick": "", "color": "#ece7df", "station": "", "car": ""},
}
def M(id, title, ctx, map, var, mode, goal, target, pre, win, lose, bots=2, rival=None, rp=5, rcar="", car="", laps=2, ln=90,
      bonus=None, reward=300, gift="", st="t2am", inten=2, chars=()):
    return dict(id=id, title=title, ctx=ctx, map=map, variant=var, mode=mode, goal=goal, target=target, bots=bots, rival=rival or "",
        rp=rp, rcar=rcar, car=car, laps=laps, len=ln, bonus=bonus or {}, reward=reward, gift=gift, station=st, intensity=inten,
        pre=[list(x) for x in pre], win=[list(x) for x in win], lose=[list(x) for x in lose], chars=list(chars))
CH = []
CH.append(dict(id="c0", title="Prologue · First Ignition", location="Ishikawa Motors, Harbor district", art=0, station="t2am", mood="nostalgic, hopeful",
 story="You turn up at a half-shut tuning shop with a cheap Roadstar and more nerve than money. Gen Ishikawa lets you sweep the floor and maybe, if you can drive, keep a bay.",
 missions=[
 M("c0_1","Shop Keys","Gen wants to see if you can hold a slide before he lets you near his lifts.",2,0,0,"score",900,
   [["gen","You're the kid with the Roadstar. Brakes squeal, clutch slips, paint's from three different years."],["you","It runs."],["gen","Everything runs. Show me it turns. Drift Bowl, one minute. Don't hit my cones."]],
   [["gen","Hm. Your hands are better than your car."]],[["gen","Again. Slower in, earlier on the throttle."]],bots=0,ln=60,reward=200,chars=("gen",),inten=1),
 M("c0_2","Ramen Run","Taku needs his family's kei truck back from the docks before the dinner rush. Somehow it's a race.",0,0,0,"chain",500,
   [["taku","You're the new guy at Gen's? Great. I'm Taku. Turbo, if you're cool."],["taku","I bet a guy at the docks I could out-drift him in the delivery truck. I can't. You can."],["you","It's a kei truck."],["taku","It's a kei truck with heart."]],
   [["taku","He paid up in gyoza! We are fed for a week!"]],[["taku","Okay, so, the gyoza might be a loan now."]],bots=1,car="haijin",ln=60,reward=250,chars=("taku",),st="ss"),
 M("c0_3","Night Shift","After closing, Gen takes his old car out and asks you to follow. Close.",3,2,1,"score",1500,
   [["gen","Tandem. You follow me. Stay where my mirror can see you."],["you","And if I lose you?"],["gen","Then you'll see my tail lights in the next village. Stay close."]],
   [["gen","My wife used to follow like that. Fine. You can stay."]],[["gen","Too far back. A tandem's a conversation, not a chase."]],bots=1,rp=2,rcar="roadstar",ln=75,reward=300,chars=("gen",),inten=2),
 M("c0_4","Somebody Noticed","A clean run on the dock circuit gets you a flyer for the Friday harbor meet.",0,0,0,"clean",1800,
   [["gen","Friday meet at the docks. They'll laugh at that car."],["you","Let them."],["gen","Good answer. Clean lap first. Nobody respects a driver who hits the wall."]],
   [["gen","Your name's on the board now. Wrong spelling, but it's there."]],[["gen","Clean means clean. The wall doesn't care how sideways you were."]],bots=0,ln=60,reward=400,gift="alpo",chars=("gen",),inten=2),
 ]))
CH.append(dict(id="c1", title="Chapter 1 · Nobody Knows Your Name", location="Harbor docks and the rooftop lot", art=1, station="ss", mood="cheeky, scrappy",
 story="The Friday harbor meet runs on reputation, and you don't have one. Mika Kurose of the Crimson Line decides you're a tourist. Taku decides you're his ticket to being famous.",
 missions=[
 M("c1_1","Tourist","Mika's first impression of you is a shrug. Beat her crew's warm-up score.",0,0,0,"score",2600,
   [["mika","You brought a Roadstar to the docks. Cute."],["you","It drifts."],["mika","Everything drifts once. Show me twice in a row."]],
   [["mika","Huh. Twice in a row."]],[["mika","Tourist. Come back when the car's older than your excuses."]],bots=3,rival="Mika Kurose",rp=0,rcar="raijin",reward=450,st="ss",chars=("mika",),inten=2),
 M("c1_2","Delivery Window","Taku's shop has a rooftop customer. The roof has a parking lot. You see where this goes.",1,0,0,"chain",900,
   [["taku","Order for the rooftop lot, extra chashu. If we drift it there it counts as advertising."],["you","That's not how advertising works."],["taku","It is now."]],
   [["taku","Customer said we were 'loud.' I'm putting that on the menu."]],[["taku","The soup survived. My dignity did not."]],bots=0,car="haijin",ln=60,reward=400,st="ss",chars=("taku",),inten=2),
 M("c1_3","Container Maze","The harbor crew sets up a technical layout between the stacks.",0,5,0,"score",3000,
   [["mika","Cones, stacks, one exit. My crew calls it the Maze."],["you","What do you call it?"],["mika","Easy."]],
   [["mika","...Okay. Not easy."]],[["mika","See? Easy."]],bots=3,rp=1,reward=500,st="ru",bonus={"type":"nocrash"},chars=("mika",),inten=3),
 M("c1_4","Underdog Special","Three Crimson Line drivers, one race, and Taku has already told everyone you'll win.",3,3,2,"place",2,
   [["taku","I may have told them you're undefeated."],["you","I've done four races."],["taku","Undefeated in races I've watched."]],
   [["taku","UNDEFEATED. Mostly. Technically."]],[["taku","Okay, new plan: we never speak of this."]],bots=3,laps=1,reward=550,st="ss",chars=("taku",),inten=3),
 M("c1_5","Rooftop Rumour","Word is someone posts real drift scores from the rooftop lot every Friday. You want your name up there.",1,2,0,"score",3800,
   [["taku","Rooftop board. Everyone checks it. Even Mika."],["you","Then let's give her something to read."]],
   [["mika","Who put a Roadstar on my board?"]],[["taku","Your name's on the board. Below the cleaner's."]],bots=3,rp=5,reward=600,st="ss",bonus={"type":"chain","target":1400},chars=("taku","mika"),inten=3),
 M("c1_6","Harbor Fox","Mika challenges you properly: one run, her rules, her home dock.",0,0,0,"score",4200,
   [["mika","My rules. Ninety seconds. Highest score keeps the bay by the crane."],["you","I didn't know you could own a parking bay."],["mika","You can't. That's why we race for it."],["mika","Don't drive like a tourist."],["you","Don't drive like you've already won."]],
   [["mika","Fine. Keep the bay. And bring that car Friday. Crimson Line watches good drivers."],["gen","She said 'good'? Write that down."]],[["mika","Bay's mine. Come back when you stop lifting at the crane."]],
   bots=1,rival="Mika Kurose",rp=0,rcar="raijin",reward=900,gift="kitsune",st="ru",inten=4,chars=("mika","gen")),
 ]))
CH.append(dict(id="c2", title="Chapter 2 · Ghosts of the Mountain", location="Myogi Ridge and Akagi Downhill", art=2, station="t2am", mood="quiet, technical",
 story="A dented gate, a mountain road, and a driver nobody can follow. Ren Akiyama of Night Echo doesn't care about scoreboards. He cares about lines.",
 missions=[
 M("c2_1","Gate at Dusk","Gen sends you to Myogi Ridge 'to learn some manners.'",3,0,0,"clean",3000,
   [["gen","On the mountain nobody claps. The road claps, or it doesn't."],["you","What does that mean?"],["gen","Means don't touch the guardrail."]],
   [["gen","No marks on the rail. Good."]],[["gen","The rail has your paint now. The mountain remembers."]],bots=0,reward=500,chars=("gen",),inten=2),
 M("c2_2","Tail Lights","A pair of tail lights ahead. They never brake where you expect.",3,2,1,"score",3200,
   [["you","Who is that?"],["taku","That's Ren Akiyama. Night Echo. People say he's never been passed on Myogi."],["you","Has anyone tried?"],["taku","Everyone tries."]],
   [["ren","...You stayed close."]],[["ren","Too early."]],bots=1,rival="Ren Akiyama",rp=1,rcar="tsubame",reward=600,inten=3,chars=("taku","ren")),
 M("c2_3","Downhill Lessons","Ren says one sentence to you: 'Brake once.' Prove you heard it.",5,0,2,"time",150,
   [["ren","Brake once. Before the corner. Not in it."],["you","That's it?"],["ren","That's everything."]],
   [["ren","Better."]],[["ren","You braked three times in the last hairpin."]],bots=0,laps=1,reward=600,st="dg",bonus={"type":"nocrash"},chars=("ren",),inten=2),
 M("c2_4","Uphill Stubborn","Run the Ridge in reverse, uphill. Momentum or nothing.",3,1,2,"place",1,
   [["taku","Reverse Myogi. Uphill. Your car's got the power of a rice cooker."],["you","Rice cookers are reliable."],["taku","That's the spirit. Kind of."]],
   [["taku","Rice cooker power! I'm making a sticker."]],[["taku","The rice cooker needs a moment."]],bots=2,laps=1,rp=2,reward=650,inten=3,chars=("taku",)),
 M("c2_5","Snow Line","Late season, Ren's crew runs the northern pass at night. Precision only.",6,0,0,"chain",1800,
   [["ren","The snow pass. Everyone drifts here. Few drift well."],["you","Why are you helping me?"],["ren","I'm not. I want someone to follow."]],
   [["ren","Now I have someone to follow."]],[["ren","Snow forgives nothing. Again."]],bots=0,reward=700,st="t2am",inten=3,chars=("ren",)),
 M("c2_6","The Quiet Line","Ren asks for a proper duel on the Ridge. No crowd. No board. Just the line.",3,0,2,"place",1,
   [["ren","Two laps. Nobody watching."],["you","Then why race?"],["ren","Because I want to know if my line is still the right one."],["you","And if I'm faster?"],["ren","Then I learn something. That's better than winning."]],
   [["ren","...Your exit on six was better than mine. Night Echo runs Thursdays. Come."],["gen","Akiyama said that? Huh. He hasn't said that to anyone."]],[["ren","Close. You lifted on the last right. Next time."]],
   bots=1,rival="Ren Akiyama",rp=1,rcar="tsubame",reward=1100,gift="saru",st="t2am",inten=4,chars=("ren","gen")),
 ]))
CH.append(dict(id="c3", title="Chapter 3 · Concrete Kingdom", location="Rooftop lot and the city circuit", art=3, station="ss", mood="loud, funny, political",
 story="Hana Tachibana runs the Street Syndicate like a small company with very loud cars. She's heard about the Roadstar kid. She wants a deal, and she wants to see you sweat for it.",
 missions=[
 M("c3_1","Job Interview","Hana's version of a handshake is a tandem in the rooftop lot.",1,0,1,"score",3600,
   [["hana","You're the mountain kid. I'm Hana. I run the Syndicate."],["you","Is that a crew or a company?"],["hana","Yes."],["hana","Follow my lead car. If you embarrass it, you walk home."]],
   [["hana","Okay. You're hired. Unpaid. It's an internship."]],[["hana","You drift like an intern. Again."]],bots=1,rp=2,rcar="kaiju",reward=700,st="ss",chars=("hana",),inten=3),
 M("c3_2","Sticker Economy","Taku joins the Syndicate as 'head of merchandise.' He needs footage.",1,6,0,"score",4200,
   [["taku","I'm in the Syndicate now. I make stickers."],["you","Of what?"],["taku","You. Drifting. Please drift photogenically."]],
   [["taku","Sold forty stickers. To my mum. But still."]],[["taku","The footage is mostly wall. People like walls?"]],bots=3,reward=700,st="ss",bonus={"type":"chain","target":2000},chars=("taku",),inten=3),
 M("c3_3","Crew Politics","Two Syndicate drivers want your spot. Hana lets you settle it on the track.",2,5,2,"place",1,
   [["hana","Kenji and Yui say you skipped the line."],["you","I didn't know there was a line."],["hana","There's always a line. Win and you're at the front of it."]],
   [["hana","Front of the line. Don't get comfortable."]],[["hana","Back of the line. I'll save you a spot."]],bots=2,laps=1,rp=0,reward=750,st="ss",chars=("hana",),inten=3),
 M("c3_4","Rain Check","Wet rooftop, borrowed tyres, and Hana's sponsor in the crowd.",1,4,0,"clean",3600,
   [["hana","Sponsor's watching. Do not put my lead driver into a water tank."],["you","Your lead driver?"],["hana","Temporary title. Don't crash."]],
   [["hana","Sponsor liked it. I liked it more. Don't tell her."]],[["hana","The sponsor asked if crashing is 'part of the show.' It is not."]],bots=2,reward=800,st="ss",chars=("hana",),inten=3),
 M("c3_5","The Flyer","A glossy flyer appears at every crew: the Redline League is recruiting. Hana is suspicious.",2,6,0,"score",5000,
   [["hana","Redline League. Big money, bigger promises."],["you","You don't trust it."],["hana","I run a crew of thirty people who eat noodles for dinner. I don't trust free money."]],
   [["hana","Okay. Qualify if you want. But you tell me everything you see."]],[["hana","Good. Maybe the League isn't for us anyway."]],bots=3,rp=4,reward=850,st="ru",inten=3,chars=("hana",)),
 M("c3_6","Boss Fight, Kind Of","Hana challenges you herself. Winner decides whether the Syndicate enters the League.",1,2,2,"place",1,
   [["hana","If I win, we stay out of the League."],["you","And if I win?"],["hana","Then we go in together, and you deal with the paperwork."],["you","That's a terrible prize."],["hana","Welcome to leadership."]],
   [["hana","Fine. We're in. Taku, we need a bigger sticker budget."],["taku","I KNEW IT."]],[["hana","We stay home. Maybe that's the smart call. Ask me again next month."]],
   bots=1,rival="Hana Tachibana",rp=0,rcar="kaiju",reward=1300,gift="hibana",st="ss",inten=4,chars=("hana","taku")),
 ]))
CH.append(dict(id="c4", title="Chapter 4 · Kings of the Harbor", location="Harbor docks, wet and at night", art=1, station="ru", mood="pressure, setback",
 story="The League's harbor qualifiers are fast, mean and very well sponsored. Kai Domon of Iron Shogun hits like a forklift. You find out what losing feels like, and who shows up afterwards.",
 missions=[
 M("c4_1","Qualifier Heat","First League heat. Big cars, big lights, a scoreboard with a sponsor logo on it.",0,6,0,"score",5200,
   [["kai","Roadstar kid. They let anyone in now."],["you","Apparently."],["kai","Stay out of my mirrors."]],
   [["kai","...Lucky."]],[["kai","Told you. Mirrors."]],bots=3,rp=0,reward=900,st="ru",inten=4,chars=("kai",)),
 M("c4_2","Forklift","Kai Domon races the way he talks. Survive a heat with him on your door.",0,4,2,"place",2,
   [["kai","Hammer's my nickname. Guess why."],["you","You're good with tools?"],["kai","...Funny."]],
   [["mika","You kept it clean with Hammer leaning on you. Not bad."]],[["kai","Back to the Friday meet, kid."]],bots=3,laps=1,rival="Kai Domon",rp=0,rcar="basalt",reward=1000,st="ru",bonus={"type":"nocrash"},chars=("kai","mika"),inten=4),
 M("c4_3","The Setback","The scores on the board don't match the scores on the track. You're out.",0,2,0,"score",99999,
   [["hana","Your score was higher than his. I watched the timing screen."],["you","The board says otherwise."],["hana","The board says what someone tells it to."],["you","Then why race?"],["gen","Because tomorrow you'll race again. Go drive. Clear your head."]],
   [["gen","You see? Still faster than the board."]],[["gen","Doesn't matter. Nobody wins this one. That's the point."]],bots=3,rp=0,reward=500,st="dg",inten=2,chars=("hana","gen")),
 M("c4_4","Harbor Fox Returns","Mika finds you at the crane bay at 3 a.m. She wants to know what you saw.",0,2,1,"score",5000,
   [["mika","They cut you. They cut me last year."],["you","You never said."],["mika","I was busy pretending I didn't care."],["mika","Follow me. Crimson Line knows a way back into the qualifiers."]],
   [["mika","We're a pair now. Don't make it weird."]],[["mika","Stay closer. I'm not waiting forever."]],bots=1,rp=0,rcar="raijin",reward=1000,st="ru",inten=3,chars=("mika",)),
 M("c4_5","Wild Card","The Crimson Line wild-card slot. One run, wet docks, no excuses.",0,4,0,"chain",2600,
   [["mika","Wild card. One run. Score high enough and they can't fake it."],["you","They can fake anything."],["mika","Not with half the harbor filming."]],
   [["mika","Four hundred phones. Let them fake that."]],[["mika","Not enough. Breathe. Again."]],bots=0,reward=1100,st="ru",inten=4,chars=("mika",)),
 M("c4_6","King of the Docks","The harbor final. Kai Domon, his Iron Shogun car and a crowd that now knows your name.",0,6,2,"place",1,
   [["kai","Wild card. Mika's pet project."],["mika","He's nobody's project."],["kai","Then let's see what he is."],["you","Just a guy with a Roadstar."],["kai","Nobody's 'just' anything at the harbor final."]],
   [["kai","...Respect. The League doesn't like losing control. Watch yourself."],["gen","You hear that? Even the hammer's worried."]],[["kai","Go home. Get faster. Then come back."]],
   bots=3,laps=2,rival="Kai Domon",rp=0,rcar="basalt",reward=1600,gift="",st="rf",inten=5,chars=("kai","mika","gen")),
 ]))
CH.append(dict(id="c5", title="Chapter 5 · The Long Road Home", location="Usui Serpent in the rain, and the old roads", art=4, station="dg", mood="reflective, warm",
 story="After the harbor, Gen sends you north with a box of parts for Daichi Mori, an old tuner who builds cars like furniture. The rain is slow. So, for once, are you.",
 missions=[
 M("c5_1","Parts Delivery","Daichi's garage is at the top of the Usui pass. The road there is half the lesson.",4,4,0,"clean",3200,
   [["gen","Take these to Daichi. Don't race on the way."],["you","Define race."],["gen","Anything you'd enjoy."]],
   [["daichi","You brought the box without dents. Gen trained you after all."]],[["daichi","The box arrived. So did half the mountain."]],bots=0,reward=700,st="dg",inten=2,chars=("gen","daichi")),
 M("c5_2","Old Cars, Good Cars","Daichi lends you his rebuilt wagon. It is heavier than it looks.",4,0,0,"score",3800,
   [["daichi","Kaji wagon. Thirty years old. Every bolt was in my hand once."],["you","Does it drift?"],["daichi","It does everything. Slowly, and with dignity."]],
   [["daichi","Dignity. You understand."]],[["daichi","You rushed it. Old cars know when you rush."]],bots=0,car="kumo",reward=750,st="dg",chars=("daichi",),inten=2),
 M("c5_3","Why We Race","Taku drives up in the ramen truck. He wants to race the kei class. For fun.",2,0,0,"score",2500,
   [["taku","Kei cup. Just us. No sponsors, no boards."],["you","For what?"],["taku","For fun. Remember fun? It was great."]],
   [["taku","See? I didn't even check the score. I checked a little."]],[["taku","You're thinking about the League. Stop it. Drift the truck."]],bots=3,car="haijin",rp=3,reward=600,st="ss",chars=("taku",),inten=2),
 M("c5_4","Sunset Rematch","Ren drives down to the Ridge for a rematch, no stakes.",3,0,1,"score",4500,
   [["ren","Daichi says you're slow now."],["you","Is that bad?"],["ren","He said it like a compliment."]],
   [["ren","Smoother. Quieter. Good."]],[["ren","Still rushing the entry. It's fine. Again."]],bots=1,rp=1,rcar="tsubame",reward=900,st="dg",chars=("ren",),inten=3),
 M("c5_5","The Photo","In Daichi's workshop: an old photo of Gen, Daichi, and a teenage boy in a racing jacket.",4,2,2,"time",170,
   [["you","Who's the kid with Gen?"],["daichi","Sho. His son. The fastest boy I ever taught."],["you","Gen never mentioned a son."],["daichi","Sho left after an argument about money and racing. Now people call him something else."],["daichi","Drive. We'll talk after."]],
   [["daichi","They call him the Masked King. Gen knows. He just doesn't say it out loud."]],[["daichi","Again. The road will still be here."]],bots=0,laps=1,reward=900,st="t2am",inten=3,chars=("daichi",)),
 M("c5_6","Craftsman's Line","Daichi's last test: drive his road the way he built his cars. Beat him, cleanly.",4,4,2,"place",1,
   [["daichi","I'm sixty-eight. I don't race."],["you","Then why are you in the car?"],["daichi","Because you need to beat someone who isn't angry."],["daichi","Sho drives angry. You won't beat him like that."]],
   [["daichi","Good. Take the wagon's old seat. It will keep you calm."],["gen","Daichi gave you something? He doesn't even give me coffee."]],[["daichi","Close. Your hands were calm. Your feet weren't."]],
   bots=1,rival="Daichi Mori",rp=2,rcar="kumo",reward=1500,gift="kumo",st="dg",inten=4,chars=("daichi","gen")),
 ]))
CH.append(dict(id="c6", title="Chapter 6 · Beyond the Limiter", location="Championship rounds across every road", art=5, station="ru", mood="build-up, alliances",
 story="The League championship. Mika, Ren, Hana and Taku all made it in their own ways. So did Kai Domon. And at the top of the board, as always, the Masked King.",
 missions=[
 M("c6_1","Opening Round","Every crew in one paddock. Everyone pretends not to be nervous.",2,0,0,"score",6000,
   [["hana","Syndicate, Crimson, Night Echo, Dust Wanderers, all in one paddock."],["mika","And Iron Shogun, being tall in a corner."],["ren","...Focus."]],
   [["hana","First blood. Taku, update the merch."]],[["taku","It's a long championship! It's fine! It's fine."]],bots=3,rp=4,reward=1100,st="ru",inten=4,chars=("hana","mika","ren","taku")),
 M("c6_2","Night Echo","A tandem round. Ren asks you to lead him.",3,2,1,"score",6500,
   [["ren","You lead."],["you","You've never followed anyone."],["ren","Then this will be interesting."]],
   [["ren","Your line is yours now. Not mine. Good."]],[["ren","Lead like you mean it."]],bots=1,rp=1,rcar="tsubame",reward=1200,st="t2am",inten=3,chars=("ren",)),
 M("c6_3","Evidence","Hana has the timing logs. You need a clean, high score on camera to prove the board is rigged.",1,4,0,"clean",6000,
   [["hana","I have the real timing logs. Director Kuroda edits the board."],["you","So we expose him."],["hana","We need one run so clean nobody can argue with the footage."]],
   [["hana","Logs, footage, four crews as witnesses. Kuroda's done."]],[["hana","One scratch and his lawyers will call it a crash. Again."]],bots=2,reward=1300,st="ss",inten=4,chars=("hana",)),
 M("c6_4","Hammer's Choice","Kai Domon finds out Iron Shogun's scores were 'helped' too. He's furious, at the League.",5,6,2,"place",1,
   [["kai","They padded my scores. I never asked for that."],["you","I believe you."],["kai","Then race me straight. Prove I can win without them."]],
   [["kai","Straight race. Straight loss. Feels better than a fake win."]],[["kai","...Clean win. Mine. Thanks."]],bots=1,laps=2,rival="Kai Domon",rp=0,rcar="basalt",reward=1400,st="rf",inten=4,chars=("kai",)),
 M("c6_5","All Crews","With Kuroda gone, the drivers run the final themselves. One mixed tandem to decide the grid.",0,2,1,"score",7000,
   [["mika","No director, no sponsor board. Just us."],["hana","I'm keeping the sponsor. Just not the director."],["taku","I'm in charge of snacks."]],
   [["mika","Pole position. Don't waste it."]],[["mika","Second row is fine. We'll fight from there."]],bots=1,rp=0,rcar="raijin",reward=1400,st="ru",inten=4,chars=("mika","hana","taku")),
 M("c6_6","Semi-Final","The last race before the King. Everyone you've raced is on the grid.",6,0,2,"place",1,
   [["ren","Win this and he'll be waiting."],["you","Did you ever race him?"],["ren","Once. He drives like he owes somebody money."]],
   [["gen","Next race is him. Come to the shop first. I have something to say."]],[["ren","Again. He'll wait. He always waits."]],
   bots=3,laps=2,rp=4,reward=1800,gift="hayabusa",st="rf",inten=5,chars=("ren","gen")),
 ]))
CH.append(dict(id="c7", title="Chapter 7 · The Last Ronin", location="Akagi, Myogi and the harbor, all in one night", art=5, station="rf", mood="finale",
 story="Gen finally says it: the Masked King is Sho, his son, who left to make racing pay because the shop never could. He kept the League alive so drivers got paid at all. Now he races for the same reason he always has: so it means something.",
 missions=[
 M("c7_1","What Gen Said","At the shop, before dawn.",3,2,0,"clean",5500,
   [["gen","Sho is my son. He left because I said racing should never be about money."],["you","Was he wrong?"],["gen","He paid a lot of drivers' rent with that League. Kuroda used him. He let it happen."],["gen","Don't beat him to punish him. Beat him so he remembers why he started."]],
   [["gen","Good. Now go and race my son."]],[["gen","Breathe. You're driving angry. That's his game, not yours."]],bots=0,reward=1000,st="t2am",inten=2,chars=("gen",)),
 M("c7_2","Qualifying I · Akagi","Stage one of the final: Akagi downhill, in front of every crew.",5,0,2,"place",1,
   [["mika","Stage one. Go."],["taku","Go go go go go."]],
   [["hana","One down."]],[["hana","Still in it. Breathe."]],bots=3,rp=4,reward=1200,st="ru",inten=4,chars=("mika","taku","hana")),
 M("c7_3","Qualifying II · Harbor","Stage two: the harbor, where nobody knew your name.",0,6,0,"score",7500,
   [["mika","Your first bay's still there."],["you","Is it mine?"],["mika","It was always going to be."]],
   [["mika","The crane bay's yours. Officially. I made a sign."]],[["mika","The bay will wait."]],bots=3,rp=0,reward=1300,st="ru",inten=4,chars=("mika",)),
 M("c7_4","The King Arrives","He takes off the helmet for the first time in years. He doesn't take off the attitude.",3,2,1,"score",7000,
   [["king","Dad's apprentice. In a Roadstar. That's very him."],["you","He said to remind you why you started."],["king","I started because the shop was empty and the rent was due."],["king","Follow me. If you can stay close, we'll talk about why I kept going."]],
   [["king","You stayed close. Nobody stays close."]],[["king","Too far. Like everyone else."]],bots=1,rival="The Masked King",rp=4,rcar="arashi",reward=1500,st="rf",inten=5,chars=("king",)),
 M("c7_5","Last Night of the League","Every crew runs one last mixed event before the final duel. Pure celebration.",1,2,0,"chain",3200,
   [["hana","Tonight's for everyone. No board, just music."],["taku","I brought the big speakers."],["ren","...Too loud."],["taku","PERFECT."]],
   [["taku","Best night of my life! Until tomorrow probably."]],[["hana","Doesn't matter. Everyone's here. That's the point."]],bots=3,rp=5,reward=1200,st="ss",inten=3,chars=("hana","taku","ren")),
 M("c7_6","The Last Ronin","Myogi Ridge. Two laps. You and Sho Ishikawa.",3,0,2,"place",1,
   [["king","No sponsor. No board. No mask."],["you","Then what are we racing for?"],["king","For the kid who swept my father's floor before you did."],["gen","Sho. Drive well."],["king","...I always did, Dad. Just not for the right reasons."],["you","Then let's do one for the right reasons."]],
   [["king","...Your exit on six. Ren's line, Daichi's calm, Mika's nerve. Dad's hands."],["king","Keep the shop running. I'll come by. Maybe sweep the floor."],["gen","Bring coffee. Daichi never does."]],
   [["king","Good race. Come back when you've stopped thinking about me."]],
   bots=1,laps=2,rival="The Masked King",rp=4,rcar="arashi",reward=3000,gift="arashi",st="rf",inten=5,chars=("king","gen")),
 ]))
CH.append(dict(id="c8", title="Epilogue · Roads Never End", location="Everywhere you've been", art=0, station="t2am", mood="warm, open",
 story="The shop is busy again. Taku sells stickers to tourists. Hana runs a clean league. Ren still drives the Ridge on Thursdays, and now someone follows him.",
 missions=[
 M("c8_1","Thursday Run","Night Echo's Thursday run. Ren lets you set the line.",3,2,1,"score",6000,
   [["ren","Thursday."],["you","You're early."],["ren","You're late. Lead."]],
   [["ren","Same time next week."]],[["ren","Again. We have all night."]],bots=1,rp=1,rcar="tsubame",reward=1000,st="t2am",inten=2,chars=("ren",)),
 M("c8_2","Starter Cup","Hana's new League opens with a kei and starter-car cup. Everyone in cheap cars, everyone grinning.",2,0,0,"score",3000,
   [["hana","Starter Cup. Nobody gets to bring their money car."],["taku","I've been training for this my whole life."],["you","You've been delivering ramen."],["taku","Training."]],
   [["taku","I came second! To you! That counts as first in my family."]],[["taku","Ha! The truck wins! Rematch?"]],bots=3,car="haijin",rp=3,reward=900,st="ss",inten=2,chars=("hana","taku")),
 M("c8_3","Roads Never End","Gen asks you to take the Roadstar out one more time. Just for the drive.",3,2,0,"clean",4000,
   [["gen","Take the Roadstar. Not for a race."],["you","Then for what?"],["gen","So you remember what it felt like when nobody knew your name."]],
   [["gen","There. Same car. Different driver."]],[["gen","Again. There's no hurry anymore."]],bots=0,car="roadstar",reward=1500,st="t2am",inten=1,chars=("gen",)),
 ]))

out = {"title": "Redline Ronin", "tagline": "Respect is earned one corner at a time.", "chars": CHARS, "chapters": CH}
open("/home/claude/redline-ronin-godot/scripts/campaign_data.gd", "w").write(
    "extends RefCounted\n# Generated from tools/campaign_story.py. Edit the story there and regenerate.\nconst DATA = " + json.dumps(out, ensure_ascii=False, indent=1) + "\n")
n = sum(len(c["missions"]) for c in CH)
# music map
ST = {"t2am": "TOKYO 2AM", "ru": "RONIN UNDERGROUND", "ss": "STREET SYNDICATE", "dg": "DESERT GHOSTS", "rf": "REDLINE FURY"}
MAPN = ["Harbor Docks", "Rooftop Lot", "Drift Bowl", "Myogi Ridge", "Usui Serpent", "Akagi Downhill", "Hokkaido Snow Pass"]
VN = ["Standard", "Reverse", "Night", "Sprint", "Wet", "Technical", "High Speed"]; MN = ["Score Attack", "Tandem", "Touge Battle"]
md = ["# Campaign music map\n", "Stations are applied by the soundtrack director when the music mode is Adaptive (or when 'cinematic overrides' is on in Radio mode). Intensity 1–5 picks tracks inside the station. Character themes are in CHARACTER_BIBLE.md.\n"]
for c in CH:
    md.append(f"\n## {c['title']}\nDefault station: **{ST[c['station']]}** · mood: {c['mood']}\n\n| # | Mission | Where | Mode | Goal | Station | Int. | Reward |\n|---|---|---|---|---|---|---|---|")
    for m in c["missions"]:
        g = m["goal"]; t = m["target"]
        goal = {"place": f"finish P{t} or better" if t > 1 else "win", "score": f"score {t}", "chain": f"one chain {t}", "clean": f"score {t}, no heavy crash", "time": f"under {t} s"}[g]
        if m["id"] == "c4_3": goal = "the scripted setback: drive it out"
        md.append(f"| {m['id']} | {m['title']} | {MAPN[m['map']]} · {VN[m['variant']]} | {MN[m['mode']]} | {goal} | {ST[m['station']]} | {m['intensity']} | {m['reward']} CR{' + ' + m['gift'] if m['gift'] else ''} |")
open("/home/claude/redline-ronin-godot/CAMPAIGN_MUSIC_MAP.md", "w").write("\n".join(md) + "\n")
print("missions", n)
