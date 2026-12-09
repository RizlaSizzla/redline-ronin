extends RefCounted
# Generated from tools/campaign_story.py. Edit the story there and regenerate.
const DATA = {
 "title": "Redline Ronin",
 "tagline": "Respect is earned one corner at a time.",
 "chars": {
  "gen": {
   "name": "Gen Ishikawa",
   "nick": "Oyaji",
   "color": "#c9b38a",
   "station": "t2am",
   "car": "roadstar"
  },
  "taku": {
   "name": "Taku Hayase",
   "nick": "Turbo",
   "color": "#ffb347",
   "station": "ss",
   "car": "haijin"
  },
  "mika": {
   "name": "Mika Kurose",
   "nick": "Harbor Fox",
   "color": "#e8493f",
   "station": "ru",
   "car": "raijin"
  },
  "ren": {
   "name": "Ren Akiyama",
   "nick": "The Quiet Line",
   "color": "#8fa7ff",
   "station": "t2am",
   "car": "tsubame"
  },
  "hana": {
   "name": "Hana Tachibana",
   "nick": "Boss",
   "color": "#d9b45a",
   "station": "ss",
   "car": "kaiju"
  },
  "daichi": {
   "name": "Daichi Mori",
   "nick": "Sensei of Rust",
   "color": "#d98b4a",
   "station": "dg",
   "car": "kumo"
  },
  "kai": {
   "name": "Kai Domon",
   "nick": "Hammer",
   "color": "#b0b4bb",
   "station": "rf",
   "car": "basalt"
  },
  "king": {
   "name": "The Masked King",
   "nick": "Sho Ishikawa",
   "color": "#f20b36",
   "station": "rf",
   "car": "arashi"
  },
  "you": {
   "name": "You",
   "nick": "",
   "color": "#ece7df",
   "station": "",
   "car": ""
  }
 },
 "chapters": [
  {
   "id": "c0",
   "title": "Prologue · First Ignition",
   "location": "Ishikawa Motors, Harbor district",
   "art": 0,
   "station": "t2am",
   "mood": "nostalgic, hopeful",
   "story": "You turn up at a half-shut tuning shop with a cheap Roadstar and more nerve than money. Gen Ishikawa lets you sweep the floor and maybe, if you can drive, keep a bay.",
   "missions": [
    {
     "id": "c0_1",
     "title": "Shop Keys",
     "ctx": "Gen wants to see if you can hold a slide before he lets you near his lifts.",
     "map": 2,
     "variant": 0,
     "mode": 0,
     "goal": "score",
     "target": 900,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 60,
     "bonus": {},
     "reward": 200,
     "gift": "",
     "station": "t2am",
     "intensity": 1,
     "pre": [
      [
       "gen",
       "You're the kid with the Roadstar. Brakes squeal, clutch slips, paint's from three different years."
      ],
      [
       "you",
       "It runs."
      ],
      [
       "gen",
       "Everything runs. Show me it turns. Drift Bowl, one minute. Don't hit my cones."
      ]
     ],
     "win": [
      [
       "gen",
       "Hm. Your hands are better than your car."
      ]
     ],
     "lose": [
      [
       "gen",
       "Again. Slower in, earlier on the throttle."
      ]
     ],
     "chars": [
      "gen"
     ]
    },
    {
     "id": "c0_2",
     "title": "Ramen Run",
     "ctx": "Taku needs his family's kei truck back from the docks before the dinner rush. Somehow it's a race.",
     "map": 0,
     "variant": 0,
     "mode": 0,
     "goal": "chain",
     "target": 500,
     "bots": 1,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "haijin",
     "laps": 2,
     "len": 60,
     "bonus": {},
     "reward": 250,
     "gift": "",
     "station": "ss",
     "intensity": 2,
     "pre": [
      [
       "taku",
       "You're the new guy at Gen's? Great. I'm Taku. Turbo, if you're cool."
      ],
      [
       "taku",
       "I bet a guy at the docks I could out-drift him in the delivery truck. I can't. You can."
      ],
      [
       "you",
       "It's a kei truck."
      ],
      [
       "taku",
       "It's a kei truck with heart."
      ]
     ],
     "win": [
      [
       "taku",
       "He paid up in gyoza! We are fed for a week!"
      ]
     ],
     "lose": [
      [
       "taku",
       "Okay, so, the gyoza might be a loan now."
      ]
     ],
     "chars": [
      "taku"
     ]
    },
    {
     "id": "c0_3",
     "title": "Night Shift",
     "ctx": "After closing, Gen takes his old car out and asks you to follow. Close.",
     "map": 3,
     "variant": 2,
     "mode": 1,
     "goal": "score",
     "target": 1500,
     "bots": 1,
     "rival": "",
     "rp": 2,
     "rcar": "roadstar",
     "car": "",
     "laps": 2,
     "len": 75,
     "bonus": {},
     "reward": 300,
     "gift": "",
     "station": "t2am",
     "intensity": 2,
     "pre": [
      [
       "gen",
       "Tandem. You follow me. Stay where my mirror can see you."
      ],
      [
       "you",
       "And if I lose you?"
      ],
      [
       "gen",
       "Then you'll see my tail lights in the next village. Stay close."
      ]
     ],
     "win": [
      [
       "gen",
       "My wife used to follow like that. Fine. You can stay."
      ]
     ],
     "lose": [
      [
       "gen",
       "Too far back. A tandem's a conversation, not a chase."
      ]
     ],
     "chars": [
      "gen"
     ]
    },
    {
     "id": "c0_4",
     "title": "Somebody Noticed",
     "ctx": "A clean run on the dock circuit gets you a flyer for the Friday harbor meet.",
     "map": 0,
     "variant": 0,
     "mode": 0,
     "goal": "clean",
     "target": 1800,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 60,
     "bonus": {},
     "reward": 400,
     "gift": "alpo",
     "station": "t2am",
     "intensity": 2,
     "pre": [
      [
       "gen",
       "Friday meet at the docks. They'll laugh at that car."
      ],
      [
       "you",
       "Let them."
      ],
      [
       "gen",
       "Good answer. Clean lap first. Nobody respects a driver who hits the wall."
      ]
     ],
     "win": [
      [
       "gen",
       "Your name's on the board now. Wrong spelling, but it's there."
      ]
     ],
     "lose": [
      [
       "gen",
       "Clean means clean. The wall doesn't care how sideways you were."
      ]
     ],
     "chars": [
      "gen"
     ]
    }
   ]
  },
  {
   "id": "c1",
   "title": "Chapter 1 · Nobody Knows Your Name",
   "location": "Harbor docks and the rooftop lot",
   "art": 1,
   "station": "ss",
   "mood": "cheeky, scrappy",
   "story": "The Friday harbor meet runs on reputation, and you don't have one. Mika Kurose of the Crimson Line decides you're a tourist. Taku decides you're his ticket to being famous.",
   "missions": [
    {
     "id": "c1_1",
     "title": "Tourist",
     "ctx": "Mika's first impression of you is a shrug. Beat her crew's warm-up score.",
     "map": 0,
     "variant": 0,
     "mode": 0,
     "goal": "score",
     "target": 2600,
     "bots": 3,
     "rival": "Mika Kurose",
     "rp": 0,
     "rcar": "raijin",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 450,
     "gift": "",
     "station": "ss",
     "intensity": 2,
     "pre": [
      [
       "mika",
       "You brought a Roadstar to the docks. Cute."
      ],
      [
       "you",
       "It drifts."
      ],
      [
       "mika",
       "Everything drifts once. Show me twice in a row."
      ]
     ],
     "win": [
      [
       "mika",
       "Huh. Twice in a row."
      ]
     ],
     "lose": [
      [
       "mika",
       "Tourist. Come back when the car's older than your excuses."
      ]
     ],
     "chars": [
      "mika"
     ]
    },
    {
     "id": "c1_2",
     "title": "Delivery Window",
     "ctx": "Taku's shop has a rooftop customer. The roof has a parking lot. You see where this goes.",
     "map": 1,
     "variant": 0,
     "mode": 0,
     "goal": "chain",
     "target": 900,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "haijin",
     "laps": 2,
     "len": 60,
     "bonus": {},
     "reward": 400,
     "gift": "",
     "station": "ss",
     "intensity": 2,
     "pre": [
      [
       "taku",
       "Order for the rooftop lot, extra chashu. If we drift it there it counts as advertising."
      ],
      [
       "you",
       "That's not how advertising works."
      ],
      [
       "taku",
       "It is now."
      ]
     ],
     "win": [
      [
       "taku",
       "Customer said we were 'loud.' I'm putting that on the menu."
      ]
     ],
     "lose": [
      [
       "taku",
       "The soup survived. My dignity did not."
      ]
     ],
     "chars": [
      "taku"
     ]
    },
    {
     "id": "c1_3",
     "title": "Container Maze",
     "ctx": "The harbor crew sets up a technical layout between the stacks.",
     "map": 0,
     "variant": 5,
     "mode": 0,
     "goal": "score",
     "target": 3000,
     "bots": 3,
     "rival": "",
     "rp": 1,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {
      "type": "nocrash"
     },
     "reward": 500,
     "gift": "",
     "station": "ru",
     "intensity": 3,
     "pre": [
      [
       "mika",
       "Cones, stacks, one exit. My crew calls it the Maze."
      ],
      [
       "you",
       "What do you call it?"
      ],
      [
       "mika",
       "Easy."
      ]
     ],
     "win": [
      [
       "mika",
       "...Okay. Not easy."
      ]
     ],
     "lose": [
      [
       "mika",
       "See? Easy."
      ]
     ],
     "chars": [
      "mika"
     ]
    },
    {
     "id": "c1_4",
     "title": "Underdog Special",
     "ctx": "Three Crimson Line drivers, one race, and Taku has already told everyone you'll win.",
     "map": 3,
     "variant": 3,
     "mode": 2,
     "goal": "place",
     "target": 2,
     "bots": 3,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 1,
     "len": 90,
     "bonus": {},
     "reward": 550,
     "gift": "",
     "station": "ss",
     "intensity": 3,
     "pre": [
      [
       "taku",
       "I may have told them you're undefeated."
      ],
      [
       "you",
       "I've done four races."
      ],
      [
       "taku",
       "Undefeated in races I've watched."
      ]
     ],
     "win": [
      [
       "taku",
       "UNDEFEATED. Mostly. Technically."
      ]
     ],
     "lose": [
      [
       "taku",
       "Okay, new plan: we never speak of this."
      ]
     ],
     "chars": [
      "taku"
     ]
    },
    {
     "id": "c1_5",
     "title": "Rooftop Rumour",
     "ctx": "Word is someone posts real drift scores from the rooftop lot every Friday. You want your name up there.",
     "map": 1,
     "variant": 2,
     "mode": 0,
     "goal": "score",
     "target": 3800,
     "bots": 3,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {
      "type": "chain",
      "target": 1400
     },
     "reward": 600,
     "gift": "",
     "station": "ss",
     "intensity": 3,
     "pre": [
      [
       "taku",
       "Rooftop board. Everyone checks it. Even Mika."
      ],
      [
       "you",
       "Then let's give her something to read."
      ]
     ],
     "win": [
      [
       "mika",
       "Who put a Roadstar on my board?"
      ]
     ],
     "lose": [
      [
       "taku",
       "Your name's on the board. Below the cleaner's."
      ]
     ],
     "chars": [
      "taku",
      "mika"
     ]
    },
    {
     "id": "c1_6",
     "title": "Harbor Fox",
     "ctx": "Mika challenges you properly: one run, her rules, her home dock.",
     "map": 0,
     "variant": 0,
     "mode": 0,
     "goal": "score",
     "target": 4200,
     "bots": 1,
     "rival": "Mika Kurose",
     "rp": 0,
     "rcar": "raijin",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 900,
     "gift": "kitsune",
     "station": "ru",
     "intensity": 4,
     "pre": [
      [
       "mika",
       "My rules. Ninety seconds. Highest score keeps the bay by the crane."
      ],
      [
       "you",
       "I didn't know you could own a parking bay."
      ],
      [
       "mika",
       "You can't. That's why we race for it."
      ],
      [
       "mika",
       "Don't drive like a tourist."
      ],
      [
       "you",
       "Don't drive like you've already won."
      ]
     ],
     "win": [
      [
       "mika",
       "Fine. Keep the bay. And bring that car Friday. Crimson Line watches good drivers."
      ],
      [
       "gen",
       "She said 'good'? Write that down."
      ]
     ],
     "lose": [
      [
       "mika",
       "Bay's mine. Come back when you stop lifting at the crane."
      ]
     ],
     "chars": [
      "mika",
      "gen"
     ]
    }
   ]
  },
  {
   "id": "c2",
   "title": "Chapter 2 · Ghosts of the Mountain",
   "location": "Myogi Ridge and Akagi Downhill",
   "art": 2,
   "station": "t2am",
   "mood": "quiet, technical",
   "story": "A dented gate, a mountain road, and a driver nobody can follow. Ren Akiyama of Night Echo doesn't care about scoreboards. He cares about lines.",
   "missions": [
    {
     "id": "c2_1",
     "title": "Gate at Dusk",
     "ctx": "Gen sends you to Myogi Ridge 'to learn some manners.'",
     "map": 3,
     "variant": 0,
     "mode": 0,
     "goal": "clean",
     "target": 3000,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 500,
     "gift": "",
     "station": "t2am",
     "intensity": 2,
     "pre": [
      [
       "gen",
       "On the mountain nobody claps. The road claps, or it doesn't."
      ],
      [
       "you",
       "What does that mean?"
      ],
      [
       "gen",
       "Means don't touch the guardrail."
      ]
     ],
     "win": [
      [
       "gen",
       "No marks on the rail. Good."
      ]
     ],
     "lose": [
      [
       "gen",
       "The rail has your paint now. The mountain remembers."
      ]
     ],
     "chars": [
      "gen"
     ]
    },
    {
     "id": "c2_2",
     "title": "Tail Lights",
     "ctx": "A pair of tail lights ahead. They never brake where you expect.",
     "map": 3,
     "variant": 2,
     "mode": 1,
     "goal": "score",
     "target": 3200,
     "bots": 1,
     "rival": "Ren Akiyama",
     "rp": 1,
     "rcar": "tsubame",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 600,
     "gift": "",
     "station": "t2am",
     "intensity": 3,
     "pre": [
      [
       "you",
       "Who is that?"
      ],
      [
       "taku",
       "That's Ren Akiyama. Night Echo. People say he's never been passed on Myogi."
      ],
      [
       "you",
       "Has anyone tried?"
      ],
      [
       "taku",
       "Everyone tries."
      ]
     ],
     "win": [
      [
       "ren",
       "...You stayed close."
      ]
     ],
     "lose": [
      [
       "ren",
       "Too early."
      ]
     ],
     "chars": [
      "taku",
      "ren"
     ]
    },
    {
     "id": "c2_3",
     "title": "Downhill Lessons",
     "ctx": "Ren says one sentence to you: 'Brake once.' Prove you heard it.",
     "map": 5,
     "variant": 0,
     "mode": 2,
     "goal": "time",
     "target": 150,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 1,
     "len": 90,
     "bonus": {
      "type": "nocrash"
     },
     "reward": 600,
     "gift": "",
     "station": "dg",
     "intensity": 2,
     "pre": [
      [
       "ren",
       "Brake once. Before the corner. Not in it."
      ],
      [
       "you",
       "That's it?"
      ],
      [
       "ren",
       "That's everything."
      ]
     ],
     "win": [
      [
       "ren",
       "Better."
      ]
     ],
     "lose": [
      [
       "ren",
       "You braked three times in the last hairpin."
      ]
     ],
     "chars": [
      "ren"
     ]
    },
    {
     "id": "c2_4",
     "title": "Uphill Stubborn",
     "ctx": "Run the Ridge in reverse, uphill. Momentum or nothing.",
     "map": 3,
     "variant": 1,
     "mode": 2,
     "goal": "place",
     "target": 1,
     "bots": 2,
     "rival": "",
     "rp": 2,
     "rcar": "",
     "car": "",
     "laps": 1,
     "len": 90,
     "bonus": {},
     "reward": 650,
     "gift": "",
     "station": "t2am",
     "intensity": 3,
     "pre": [
      [
       "taku",
       "Reverse Myogi. Uphill. Your car's got the power of a rice cooker."
      ],
      [
       "you",
       "Rice cookers are reliable."
      ],
      [
       "taku",
       "That's the spirit. Kind of."
      ]
     ],
     "win": [
      [
       "taku",
       "Rice cooker power! I'm making a sticker."
      ]
     ],
     "lose": [
      [
       "taku",
       "The rice cooker needs a moment."
      ]
     ],
     "chars": [
      "taku"
     ]
    },
    {
     "id": "c2_5",
     "title": "Snow Line",
     "ctx": "Late season, Ren's crew runs the northern pass at night. Precision only.",
     "map": 6,
     "variant": 0,
     "mode": 0,
     "goal": "chain",
     "target": 1800,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 700,
     "gift": "",
     "station": "t2am",
     "intensity": 3,
     "pre": [
      [
       "ren",
       "The snow pass. Everyone drifts here. Few drift well."
      ],
      [
       "you",
       "Why are you helping me?"
      ],
      [
       "ren",
       "I'm not. I want someone to follow."
      ]
     ],
     "win": [
      [
       "ren",
       "Now I have someone to follow."
      ]
     ],
     "lose": [
      [
       "ren",
       "Snow forgives nothing. Again."
      ]
     ],
     "chars": [
      "ren"
     ]
    },
    {
     "id": "c2_6",
     "title": "The Quiet Line",
     "ctx": "Ren asks for a proper duel on the Ridge. No crowd. No board. Just the line.",
     "map": 3,
     "variant": 0,
     "mode": 2,
     "goal": "place",
     "target": 1,
     "bots": 1,
     "rival": "Ren Akiyama",
     "rp": 1,
     "rcar": "tsubame",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1100,
     "gift": "saru",
     "station": "t2am",
     "intensity": 4,
     "pre": [
      [
       "ren",
       "Two laps. Nobody watching."
      ],
      [
       "you",
       "Then why race?"
      ],
      [
       "ren",
       "Because I want to know if my line is still the right one."
      ],
      [
       "you",
       "And if I'm faster?"
      ],
      [
       "ren",
       "Then I learn something. That's better than winning."
      ]
     ],
     "win": [
      [
       "ren",
       "...Your exit on six was better than mine. Night Echo runs Thursdays. Come."
      ],
      [
       "gen",
       "Akiyama said that? Huh. He hasn't said that to anyone."
      ]
     ],
     "lose": [
      [
       "ren",
       "Close. You lifted on the last right. Next time."
      ]
     ],
     "chars": [
      "ren",
      "gen"
     ]
    }
   ]
  },
  {
   "id": "c3",
   "title": "Chapter 3 · Concrete Kingdom",
   "location": "Rooftop lot and the city circuit",
   "art": 3,
   "station": "ss",
   "mood": "loud, funny, political",
   "story": "Hana Tachibana runs the Street Syndicate like a small company with very loud cars. She's heard about the Roadstar kid. She wants a deal, and she wants to see you sweat for it.",
   "missions": [
    {
     "id": "c3_1",
     "title": "Job Interview",
     "ctx": "Hana's version of a handshake is a tandem in the rooftop lot.",
     "map": 1,
     "variant": 0,
     "mode": 1,
     "goal": "score",
     "target": 3600,
     "bots": 1,
     "rival": "",
     "rp": 2,
     "rcar": "kaiju",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 700,
     "gift": "",
     "station": "ss",
     "intensity": 3,
     "pre": [
      [
       "hana",
       "You're the mountain kid. I'm Hana. I run the Syndicate."
      ],
      [
       "you",
       "Is that a crew or a company?"
      ],
      [
       "hana",
       "Yes."
      ],
      [
       "hana",
       "Follow my lead car. If you embarrass it, you walk home."
      ]
     ],
     "win": [
      [
       "hana",
       "Okay. You're hired. Unpaid. It's an internship."
      ]
     ],
     "lose": [
      [
       "hana",
       "You drift like an intern. Again."
      ]
     ],
     "chars": [
      "hana"
     ]
    },
    {
     "id": "c3_2",
     "title": "Sticker Economy",
     "ctx": "Taku joins the Syndicate as 'head of merchandise.' He needs footage.",
     "map": 1,
     "variant": 6,
     "mode": 0,
     "goal": "score",
     "target": 4200,
     "bots": 3,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {
      "type": "chain",
      "target": 2000
     },
     "reward": 700,
     "gift": "",
     "station": "ss",
     "intensity": 3,
     "pre": [
      [
       "taku",
       "I'm in the Syndicate now. I make stickers."
      ],
      [
       "you",
       "Of what?"
      ],
      [
       "taku",
       "You. Drifting. Please drift photogenically."
      ]
     ],
     "win": [
      [
       "taku",
       "Sold forty stickers. To my mum. But still."
      ]
     ],
     "lose": [
      [
       "taku",
       "The footage is mostly wall. People like walls?"
      ]
     ],
     "chars": [
      "taku"
     ]
    },
    {
     "id": "c3_3",
     "title": "Crew Politics",
     "ctx": "Two Syndicate drivers want your spot. Hana lets you settle it on the track.",
     "map": 2,
     "variant": 5,
     "mode": 2,
     "goal": "place",
     "target": 1,
     "bots": 2,
     "rival": "",
     "rp": 0,
     "rcar": "",
     "car": "",
     "laps": 1,
     "len": 90,
     "bonus": {},
     "reward": 750,
     "gift": "",
     "station": "ss",
     "intensity": 3,
     "pre": [
      [
       "hana",
       "Kenji and Yui say you skipped the line."
      ],
      [
       "you",
       "I didn't know there was a line."
      ],
      [
       "hana",
       "There's always a line. Win and you're at the front of it."
      ]
     ],
     "win": [
      [
       "hana",
       "Front of the line. Don't get comfortable."
      ]
     ],
     "lose": [
      [
       "hana",
       "Back of the line. I'll save you a spot."
      ]
     ],
     "chars": [
      "hana"
     ]
    },
    {
     "id": "c3_4",
     "title": "Rain Check",
     "ctx": "Wet rooftop, borrowed tyres, and Hana's sponsor in the crowd.",
     "map": 1,
     "variant": 4,
     "mode": 0,
     "goal": "clean",
     "target": 3600,
     "bots": 2,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 800,
     "gift": "",
     "station": "ss",
     "intensity": 3,
     "pre": [
      [
       "hana",
       "Sponsor's watching. Do not put my lead driver into a water tank."
      ],
      [
       "you",
       "Your lead driver?"
      ],
      [
       "hana",
       "Temporary title. Don't crash."
      ]
     ],
     "win": [
      [
       "hana",
       "Sponsor liked it. I liked it more. Don't tell her."
      ]
     ],
     "lose": [
      [
       "hana",
       "The sponsor asked if crashing is 'part of the show.' It is not."
      ]
     ],
     "chars": [
      "hana"
     ]
    },
    {
     "id": "c3_5",
     "title": "The Flyer",
     "ctx": "A glossy flyer appears at every crew: the Redline League is recruiting. Hana is suspicious.",
     "map": 2,
     "variant": 6,
     "mode": 0,
     "goal": "score",
     "target": 5000,
     "bots": 3,
     "rival": "",
     "rp": 4,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 850,
     "gift": "",
     "station": "ru",
     "intensity": 3,
     "pre": [
      [
       "hana",
       "Redline League. Big money, bigger promises."
      ],
      [
       "you",
       "You don't trust it."
      ],
      [
       "hana",
       "I run a crew of thirty people who eat noodles for dinner. I don't trust free money."
      ]
     ],
     "win": [
      [
       "hana",
       "Okay. Qualify if you want. But you tell me everything you see."
      ]
     ],
     "lose": [
      [
       "hana",
       "Good. Maybe the League isn't for us anyway."
      ]
     ],
     "chars": [
      "hana"
     ]
    },
    {
     "id": "c3_6",
     "title": "Boss Fight, Kind Of",
     "ctx": "Hana challenges you herself. Winner decides whether the Syndicate enters the League.",
     "map": 1,
     "variant": 2,
     "mode": 2,
     "goal": "place",
     "target": 1,
     "bots": 1,
     "rival": "Hana Tachibana",
     "rp": 0,
     "rcar": "kaiju",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1300,
     "gift": "hibana",
     "station": "ss",
     "intensity": 4,
     "pre": [
      [
       "hana",
       "If I win, we stay out of the League."
      ],
      [
       "you",
       "And if I win?"
      ],
      [
       "hana",
       "Then we go in together, and you deal with the paperwork."
      ],
      [
       "you",
       "That's a terrible prize."
      ],
      [
       "hana",
       "Welcome to leadership."
      ]
     ],
     "win": [
      [
       "hana",
       "Fine. We're in. Taku, we need a bigger sticker budget."
      ],
      [
       "taku",
       "I KNEW IT."
      ]
     ],
     "lose": [
      [
       "hana",
       "We stay home. Maybe that's the smart call. Ask me again next month."
      ]
     ],
     "chars": [
      "hana",
      "taku"
     ]
    }
   ]
  },
  {
   "id": "c4",
   "title": "Chapter 4 · Kings of the Harbor",
   "location": "Harbor docks, wet and at night",
   "art": 1,
   "station": "ru",
   "mood": "pressure, setback",
   "story": "The League's harbor qualifiers are fast, mean and very well sponsored. Kai Domon of Iron Shogun hits like a forklift. You find out what losing feels like, and who shows up afterwards.",
   "missions": [
    {
     "id": "c4_1",
     "title": "Qualifier Heat",
     "ctx": "First League heat. Big cars, big lights, a scoreboard with a sponsor logo on it.",
     "map": 0,
     "variant": 6,
     "mode": 0,
     "goal": "score",
     "target": 5200,
     "bots": 3,
     "rival": "",
     "rp": 0,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 900,
     "gift": "",
     "station": "ru",
     "intensity": 4,
     "pre": [
      [
       "kai",
       "Roadstar kid. They let anyone in now."
      ],
      [
       "you",
       "Apparently."
      ],
      [
       "kai",
       "Stay out of my mirrors."
      ]
     ],
     "win": [
      [
       "kai",
       "...Lucky."
      ]
     ],
     "lose": [
      [
       "kai",
       "Told you. Mirrors."
      ]
     ],
     "chars": [
      "kai"
     ]
    },
    {
     "id": "c4_2",
     "title": "Forklift",
     "ctx": "Kai Domon races the way he talks. Survive a heat with him on your door.",
     "map": 0,
     "variant": 4,
     "mode": 2,
     "goal": "place",
     "target": 2,
     "bots": 3,
     "rival": "Kai Domon",
     "rp": 0,
     "rcar": "basalt",
     "car": "",
     "laps": 1,
     "len": 90,
     "bonus": {
      "type": "nocrash"
     },
     "reward": 1000,
     "gift": "",
     "station": "ru",
     "intensity": 4,
     "pre": [
      [
       "kai",
       "Hammer's my nickname. Guess why."
      ],
      [
       "you",
       "You're good with tools?"
      ],
      [
       "kai",
       "...Funny."
      ]
     ],
     "win": [
      [
       "mika",
       "You kept it clean with Hammer leaning on you. Not bad."
      ]
     ],
     "lose": [
      [
       "kai",
       "Back to the Friday meet, kid."
      ]
     ],
     "chars": [
      "kai",
      "mika"
     ]
    },
    {
     "id": "c4_3",
     "title": "The Setback",
     "ctx": "The scores on the board don't match the scores on the track. You're out.",
     "map": 0,
     "variant": 2,
     "mode": 0,
     "goal": "score",
     "target": 99999,
     "bots": 3,
     "rival": "",
     "rp": 0,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 500,
     "gift": "",
     "station": "dg",
     "intensity": 2,
     "pre": [
      [
       "hana",
       "Your score was higher than his. I watched the timing screen."
      ],
      [
       "you",
       "The board says otherwise."
      ],
      [
       "hana",
       "The board says what someone tells it to."
      ],
      [
       "you",
       "Then why race?"
      ],
      [
       "gen",
       "Because tomorrow you'll race again. Go drive. Clear your head."
      ]
     ],
     "win": [
      [
       "gen",
       "You see? Still faster than the board."
      ]
     ],
     "lose": [
      [
       "gen",
       "Doesn't matter. Nobody wins this one. That's the point."
      ]
     ],
     "chars": [
      "hana",
      "gen"
     ]
    },
    {
     "id": "c4_4",
     "title": "Harbor Fox Returns",
     "ctx": "Mika finds you at the crane bay at 3 a.m. She wants to know what you saw.",
     "map": 0,
     "variant": 2,
     "mode": 1,
     "goal": "score",
     "target": 5000,
     "bots": 1,
     "rival": "",
     "rp": 0,
     "rcar": "raijin",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1000,
     "gift": "",
     "station": "ru",
     "intensity": 3,
     "pre": [
      [
       "mika",
       "They cut you. They cut me last year."
      ],
      [
       "you",
       "You never said."
      ],
      [
       "mika",
       "I was busy pretending I didn't care."
      ],
      [
       "mika",
       "Follow me. Crimson Line knows a way back into the qualifiers."
      ]
     ],
     "win": [
      [
       "mika",
       "We're a pair now. Don't make it weird."
      ]
     ],
     "lose": [
      [
       "mika",
       "Stay closer. I'm not waiting forever."
      ]
     ],
     "chars": [
      "mika"
     ]
    },
    {
     "id": "c4_5",
     "title": "Wild Card",
     "ctx": "The Crimson Line wild-card slot. One run, wet docks, no excuses.",
     "map": 0,
     "variant": 4,
     "mode": 0,
     "goal": "chain",
     "target": 2600,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1100,
     "gift": "",
     "station": "ru",
     "intensity": 4,
     "pre": [
      [
       "mika",
       "Wild card. One run. Score high enough and they can't fake it."
      ],
      [
       "you",
       "They can fake anything."
      ],
      [
       "mika",
       "Not with half the harbor filming."
      ]
     ],
     "win": [
      [
       "mika",
       "Four hundred phones. Let them fake that."
      ]
     ],
     "lose": [
      [
       "mika",
       "Not enough. Breathe. Again."
      ]
     ],
     "chars": [
      "mika"
     ]
    },
    {
     "id": "c4_6",
     "title": "King of the Docks",
     "ctx": "The harbor final. Kai Domon, his Iron Shogun car and a crowd that now knows your name.",
     "map": 0,
     "variant": 6,
     "mode": 2,
     "goal": "place",
     "target": 1,
     "bots": 3,
     "rival": "Kai Domon",
     "rp": 0,
     "rcar": "basalt",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1600,
     "gift": "",
     "station": "rf",
     "intensity": 5,
     "pre": [
      [
       "kai",
       "Wild card. Mika's pet project."
      ],
      [
       "mika",
       "He's nobody's project."
      ],
      [
       "kai",
       "Then let's see what he is."
      ],
      [
       "you",
       "Just a guy with a Roadstar."
      ],
      [
       "kai",
       "Nobody's 'just' anything at the harbor final."
      ]
     ],
     "win": [
      [
       "kai",
       "...Respect. The League doesn't like losing control. Watch yourself."
      ],
      [
       "gen",
       "You hear that? Even the hammer's worried."
      ]
     ],
     "lose": [
      [
       "kai",
       "Go home. Get faster. Then come back."
      ]
     ],
     "chars": [
      "kai",
      "mika",
      "gen"
     ]
    }
   ]
  },
  {
   "id": "c5",
   "title": "Chapter 5 · The Long Road Home",
   "location": "Usui Serpent in the rain, and the old roads",
   "art": 4,
   "station": "dg",
   "mood": "reflective, warm",
   "story": "After the harbor, Gen sends you north with a box of parts for Daichi Mori, an old tuner who builds cars like furniture. The rain is slow. So, for once, are you.",
   "missions": [
    {
     "id": "c5_1",
     "title": "Parts Delivery",
     "ctx": "Daichi's garage is at the top of the Usui pass. The road there is half the lesson.",
     "map": 4,
     "variant": 4,
     "mode": 0,
     "goal": "clean",
     "target": 3200,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 700,
     "gift": "",
     "station": "dg",
     "intensity": 2,
     "pre": [
      [
       "gen",
       "Take these to Daichi. Don't race on the way."
      ],
      [
       "you",
       "Define race."
      ],
      [
       "gen",
       "Anything you'd enjoy."
      ]
     ],
     "win": [
      [
       "daichi",
       "You brought the box without dents. Gen trained you after all."
      ]
     ],
     "lose": [
      [
       "daichi",
       "The box arrived. So did half the mountain."
      ]
     ],
     "chars": [
      "gen",
      "daichi"
     ]
    },
    {
     "id": "c5_2",
     "title": "Old Cars, Good Cars",
     "ctx": "Daichi lends you his rebuilt wagon. It is heavier than it looks.",
     "map": 4,
     "variant": 0,
     "mode": 0,
     "goal": "score",
     "target": 3800,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "kumo",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 750,
     "gift": "",
     "station": "dg",
     "intensity": 2,
     "pre": [
      [
       "daichi",
       "Kaji wagon. Thirty years old. Every bolt was in my hand once."
      ],
      [
       "you",
       "Does it drift?"
      ],
      [
       "daichi",
       "It does everything. Slowly, and with dignity."
      ]
     ],
     "win": [
      [
       "daichi",
       "Dignity. You understand."
      ]
     ],
     "lose": [
      [
       "daichi",
       "You rushed it. Old cars know when you rush."
      ]
     ],
     "chars": [
      "daichi"
     ]
    },
    {
     "id": "c5_3",
     "title": "Why We Race",
     "ctx": "Taku drives up in the ramen truck. He wants to race the kei class. For fun.",
     "map": 2,
     "variant": 0,
     "mode": 0,
     "goal": "score",
     "target": 2500,
     "bots": 3,
     "rival": "",
     "rp": 3,
     "rcar": "",
     "car": "haijin",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 600,
     "gift": "",
     "station": "ss",
     "intensity": 2,
     "pre": [
      [
       "taku",
       "Kei cup. Just us. No sponsors, no boards."
      ],
      [
       "you",
       "For what?"
      ],
      [
       "taku",
       "For fun. Remember fun? It was great."
      ]
     ],
     "win": [
      [
       "taku",
       "See? I didn't even check the score. I checked a little."
      ]
     ],
     "lose": [
      [
       "taku",
       "You're thinking about the League. Stop it. Drift the truck."
      ]
     ],
     "chars": [
      "taku"
     ]
    },
    {
     "id": "c5_4",
     "title": "Sunset Rematch",
     "ctx": "Ren drives down to the Ridge for a rematch, no stakes.",
     "map": 3,
     "variant": 0,
     "mode": 1,
     "goal": "score",
     "target": 4500,
     "bots": 1,
     "rival": "",
     "rp": 1,
     "rcar": "tsubame",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 900,
     "gift": "",
     "station": "dg",
     "intensity": 3,
     "pre": [
      [
       "ren",
       "Daichi says you're slow now."
      ],
      [
       "you",
       "Is that bad?"
      ],
      [
       "ren",
       "He said it like a compliment."
      ]
     ],
     "win": [
      [
       "ren",
       "Smoother. Quieter. Good."
      ]
     ],
     "lose": [
      [
       "ren",
       "Still rushing the entry. It's fine. Again."
      ]
     ],
     "chars": [
      "ren"
     ]
    },
    {
     "id": "c5_5",
     "title": "The Photo",
     "ctx": "In Daichi's workshop: an old photo of Gen, Daichi, and a teenage boy in a racing jacket.",
     "map": 4,
     "variant": 2,
     "mode": 2,
     "goal": "time",
     "target": 170,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 1,
     "len": 90,
     "bonus": {},
     "reward": 900,
     "gift": "",
     "station": "t2am",
     "intensity": 3,
     "pre": [
      [
       "you",
       "Who's the kid with Gen?"
      ],
      [
       "daichi",
       "Sho. His son. The fastest boy I ever taught."
      ],
      [
       "you",
       "Gen never mentioned a son."
      ],
      [
       "daichi",
       "Sho left after an argument about money and racing. Now people call him something else."
      ],
      [
       "daichi",
       "Drive. We'll talk after."
      ]
     ],
     "win": [
      [
       "daichi",
       "They call him the Masked King. Gen knows. He just doesn't say it out loud."
      ]
     ],
     "lose": [
      [
       "daichi",
       "Again. The road will still be here."
      ]
     ],
     "chars": [
      "daichi"
     ]
    },
    {
     "id": "c5_6",
     "title": "Craftsman's Line",
     "ctx": "Daichi's last test: drive his road the way he built his cars. Beat him, cleanly.",
     "map": 4,
     "variant": 4,
     "mode": 2,
     "goal": "place",
     "target": 1,
     "bots": 1,
     "rival": "Daichi Mori",
     "rp": 2,
     "rcar": "kumo",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1500,
     "gift": "kumo",
     "station": "dg",
     "intensity": 4,
     "pre": [
      [
       "daichi",
       "I'm sixty-eight. I don't race."
      ],
      [
       "you",
       "Then why are you in the car?"
      ],
      [
       "daichi",
       "Because you need to beat someone who isn't angry."
      ],
      [
       "daichi",
       "Sho drives angry. You won't beat him like that."
      ]
     ],
     "win": [
      [
       "daichi",
       "Good. Take the wagon's old seat. It will keep you calm."
      ],
      [
       "gen",
       "Daichi gave you something? He doesn't even give me coffee."
      ]
     ],
     "lose": [
      [
       "daichi",
       "Close. Your hands were calm. Your feet weren't."
      ]
     ],
     "chars": [
      "daichi",
      "gen"
     ]
    }
   ]
  },
  {
   "id": "c6",
   "title": "Chapter 6 · Beyond the Limiter",
   "location": "Championship rounds across every road",
   "art": 5,
   "station": "ru",
   "mood": "build-up, alliances",
   "story": "The League championship. Mika, Ren, Hana and Taku all made it in their own ways. So did Kai Domon. And at the top of the board, as always, the Masked King.",
   "missions": [
    {
     "id": "c6_1",
     "title": "Opening Round",
     "ctx": "Every crew in one paddock. Everyone pretends not to be nervous.",
     "map": 2,
     "variant": 0,
     "mode": 0,
     "goal": "score",
     "target": 6000,
     "bots": 3,
     "rival": "",
     "rp": 4,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1100,
     "gift": "",
     "station": "ru",
     "intensity": 4,
     "pre": [
      [
       "hana",
       "Syndicate, Crimson, Night Echo, Dust Wanderers, all in one paddock."
      ],
      [
       "mika",
       "And Iron Shogun, being tall in a corner."
      ],
      [
       "ren",
       "...Focus."
      ]
     ],
     "win": [
      [
       "hana",
       "First blood. Taku, update the merch."
      ]
     ],
     "lose": [
      [
       "taku",
       "It's a long championship! It's fine! It's fine."
      ]
     ],
     "chars": [
      "hana",
      "mika",
      "ren",
      "taku"
     ]
    },
    {
     "id": "c6_2",
     "title": "Night Echo",
     "ctx": "A tandem round. Ren asks you to lead him.",
     "map": 3,
     "variant": 2,
     "mode": 1,
     "goal": "score",
     "target": 6500,
     "bots": 1,
     "rival": "",
     "rp": 1,
     "rcar": "tsubame",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1200,
     "gift": "",
     "station": "t2am",
     "intensity": 3,
     "pre": [
      [
       "ren",
       "You lead."
      ],
      [
       "you",
       "You've never followed anyone."
      ],
      [
       "ren",
       "Then this will be interesting."
      ]
     ],
     "win": [
      [
       "ren",
       "Your line is yours now. Not mine. Good."
      ]
     ],
     "lose": [
      [
       "ren",
       "Lead like you mean it."
      ]
     ],
     "chars": [
      "ren"
     ]
    },
    {
     "id": "c6_3",
     "title": "Evidence",
     "ctx": "Hana has the timing logs. You need a clean, high score on camera to prove the board is rigged.",
     "map": 1,
     "variant": 4,
     "mode": 0,
     "goal": "clean",
     "target": 6000,
     "bots": 2,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1300,
     "gift": "",
     "station": "ss",
     "intensity": 4,
     "pre": [
      [
       "hana",
       "I have the real timing logs. Director Kuroda edits the board."
      ],
      [
       "you",
       "So we expose him."
      ],
      [
       "hana",
       "We need one run so clean nobody can argue with the footage."
      ]
     ],
     "win": [
      [
       "hana",
       "Logs, footage, four crews as witnesses. Kuroda's done."
      ]
     ],
     "lose": [
      [
       "hana",
       "One scratch and his lawyers will call it a crash. Again."
      ]
     ],
     "chars": [
      "hana"
     ]
    },
    {
     "id": "c6_4",
     "title": "Hammer's Choice",
     "ctx": "Kai Domon finds out Iron Shogun's scores were 'helped' too. He's furious, at the League.",
     "map": 5,
     "variant": 6,
     "mode": 2,
     "goal": "place",
     "target": 1,
     "bots": 1,
     "rival": "Kai Domon",
     "rp": 0,
     "rcar": "basalt",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1400,
     "gift": "",
     "station": "rf",
     "intensity": 4,
     "pre": [
      [
       "kai",
       "They padded my scores. I never asked for that."
      ],
      [
       "you",
       "I believe you."
      ],
      [
       "kai",
       "Then race me straight. Prove I can win without them."
      ]
     ],
     "win": [
      [
       "kai",
       "Straight race. Straight loss. Feels better than a fake win."
      ]
     ],
     "lose": [
      [
       "kai",
       "...Clean win. Mine. Thanks."
      ]
     ],
     "chars": [
      "kai"
     ]
    },
    {
     "id": "c6_5",
     "title": "All Crews",
     "ctx": "With Kuroda gone, the drivers run the final themselves. One mixed tandem to decide the grid.",
     "map": 0,
     "variant": 2,
     "mode": 1,
     "goal": "score",
     "target": 7000,
     "bots": 1,
     "rival": "",
     "rp": 0,
     "rcar": "raijin",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1400,
     "gift": "",
     "station": "ru",
     "intensity": 4,
     "pre": [
      [
       "mika",
       "No director, no sponsor board. Just us."
      ],
      [
       "hana",
       "I'm keeping the sponsor. Just not the director."
      ],
      [
       "taku",
       "I'm in charge of snacks."
      ]
     ],
     "win": [
      [
       "mika",
       "Pole position. Don't waste it."
      ]
     ],
     "lose": [
      [
       "mika",
       "Second row is fine. We'll fight from there."
      ]
     ],
     "chars": [
      "mika",
      "hana",
      "taku"
     ]
    },
    {
     "id": "c6_6",
     "title": "Semi-Final",
     "ctx": "The last race before the King. Everyone you've raced is on the grid.",
     "map": 6,
     "variant": 0,
     "mode": 2,
     "goal": "place",
     "target": 1,
     "bots": 3,
     "rival": "",
     "rp": 4,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1800,
     "gift": "hayabusa",
     "station": "rf",
     "intensity": 5,
     "pre": [
      [
       "ren",
       "Win this and he'll be waiting."
      ],
      [
       "you",
       "Did you ever race him?"
      ],
      [
       "ren",
       "Once. He drives like he owes somebody money."
      ]
     ],
     "win": [
      [
       "gen",
       "Next race is him. Come to the shop first. I have something to say."
      ]
     ],
     "lose": [
      [
       "ren",
       "Again. He'll wait. He always waits."
      ]
     ],
     "chars": [
      "ren",
      "gen"
     ]
    }
   ]
  },
  {
   "id": "c7",
   "title": "Chapter 7 · The Last Ronin",
   "location": "Akagi, Myogi and the harbor, all in one night",
   "art": 5,
   "station": "rf",
   "mood": "finale",
   "story": "Gen finally says it: the Masked King is Sho, his son, who left to make racing pay because the shop never could. He kept the League alive so drivers got paid at all. Now he races for the same reason he always has: so it means something.",
   "missions": [
    {
     "id": "c7_1",
     "title": "What Gen Said",
     "ctx": "At the shop, before dawn.",
     "map": 3,
     "variant": 2,
     "mode": 0,
     "goal": "clean",
     "target": 5500,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1000,
     "gift": "",
     "station": "t2am",
     "intensity": 2,
     "pre": [
      [
       "gen",
       "Sho is my son. He left because I said racing should never be about money."
      ],
      [
       "you",
       "Was he wrong?"
      ],
      [
       "gen",
       "He paid a lot of drivers' rent with that League. Kuroda used him. He let it happen."
      ],
      [
       "gen",
       "Don't beat him to punish him. Beat him so he remembers why he started."
      ]
     ],
     "win": [
      [
       "gen",
       "Good. Now go and race my son."
      ]
     ],
     "lose": [
      [
       "gen",
       "Breathe. You're driving angry. That's his game, not yours."
      ]
     ],
     "chars": [
      "gen"
     ]
    },
    {
     "id": "c7_2",
     "title": "Qualifying I · Akagi",
     "ctx": "Stage one of the final: Akagi downhill, in front of every crew.",
     "map": 5,
     "variant": 0,
     "mode": 2,
     "goal": "place",
     "target": 1,
     "bots": 3,
     "rival": "",
     "rp": 4,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1200,
     "gift": "",
     "station": "ru",
     "intensity": 4,
     "pre": [
      [
       "mika",
       "Stage one. Go."
      ],
      [
       "taku",
       "Go go go go go."
      ]
     ],
     "win": [
      [
       "hana",
       "One down."
      ]
     ],
     "lose": [
      [
       "hana",
       "Still in it. Breathe."
      ]
     ],
     "chars": [
      "mika",
      "taku",
      "hana"
     ]
    },
    {
     "id": "c7_3",
     "title": "Qualifying II · Harbor",
     "ctx": "Stage two: the harbor, where nobody knew your name.",
     "map": 0,
     "variant": 6,
     "mode": 0,
     "goal": "score",
     "target": 7500,
     "bots": 3,
     "rival": "",
     "rp": 0,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1300,
     "gift": "",
     "station": "ru",
     "intensity": 4,
     "pre": [
      [
       "mika",
       "Your first bay's still there."
      ],
      [
       "you",
       "Is it mine?"
      ],
      [
       "mika",
       "It was always going to be."
      ]
     ],
     "win": [
      [
       "mika",
       "The crane bay's yours. Officially. I made a sign."
      ]
     ],
     "lose": [
      [
       "mika",
       "The bay will wait."
      ]
     ],
     "chars": [
      "mika"
     ]
    },
    {
     "id": "c7_4",
     "title": "The King Arrives",
     "ctx": "He takes off the helmet for the first time in years. He doesn't take off the attitude.",
     "map": 3,
     "variant": 2,
     "mode": 1,
     "goal": "score",
     "target": 7000,
     "bots": 1,
     "rival": "The Masked King",
     "rp": 4,
     "rcar": "arashi",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1500,
     "gift": "",
     "station": "rf",
     "intensity": 5,
     "pre": [
      [
       "king",
       "Dad's apprentice. In a Roadstar. That's very him."
      ],
      [
       "you",
       "He said to remind you why you started."
      ],
      [
       "king",
       "I started because the shop was empty and the rent was due."
      ],
      [
       "king",
       "Follow me. If you can stay close, we'll talk about why I kept going."
      ]
     ],
     "win": [
      [
       "king",
       "You stayed close. Nobody stays close."
      ]
     ],
     "lose": [
      [
       "king",
       "Too far. Like everyone else."
      ]
     ],
     "chars": [
      "king"
     ]
    },
    {
     "id": "c7_5",
     "title": "Last Night of the League",
     "ctx": "Every crew runs one last mixed event before the final duel. Pure celebration.",
     "map": 1,
     "variant": 2,
     "mode": 0,
     "goal": "chain",
     "target": 3200,
     "bots": 3,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1200,
     "gift": "",
     "station": "ss",
     "intensity": 3,
     "pre": [
      [
       "hana",
       "Tonight's for everyone. No board, just music."
      ],
      [
       "taku",
       "I brought the big speakers."
      ],
      [
       "ren",
       "...Too loud."
      ],
      [
       "taku",
       "PERFECT."
      ]
     ],
     "win": [
      [
       "taku",
       "Best night of my life! Until tomorrow probably."
      ]
     ],
     "lose": [
      [
       "hana",
       "Doesn't matter. Everyone's here. That's the point."
      ]
     ],
     "chars": [
      "hana",
      "taku",
      "ren"
     ]
    },
    {
     "id": "c7_6",
     "title": "The Last Ronin",
     "ctx": "Myogi Ridge. Two laps. You and Sho Ishikawa.",
     "map": 3,
     "variant": 0,
     "mode": 2,
     "goal": "place",
     "target": 1,
     "bots": 1,
     "rival": "The Masked King",
     "rp": 4,
     "rcar": "arashi",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 3000,
     "gift": "arashi",
     "station": "rf",
     "intensity": 5,
     "pre": [
      [
       "king",
       "No sponsor. No board. No mask."
      ],
      [
       "you",
       "Then what are we racing for?"
      ],
      [
       "king",
       "For the kid who swept my father's floor before you did."
      ],
      [
       "gen",
       "Sho. Drive well."
      ],
      [
       "king",
       "...I always did, Dad. Just not for the right reasons."
      ],
      [
       "you",
       "Then let's do one for the right reasons."
      ]
     ],
     "win": [
      [
       "king",
       "...Your exit on six. Ren's line, Daichi's calm, Mika's nerve. Dad's hands."
      ],
      [
       "king",
       "Keep the shop running. I'll come by. Maybe sweep the floor."
      ],
      [
       "gen",
       "Bring coffee. Daichi never does."
      ]
     ],
     "lose": [
      [
       "king",
       "Good race. Come back when you've stopped thinking about me."
      ]
     ],
     "chars": [
      "king",
      "gen"
     ]
    }
   ]
  },
  {
   "id": "c8",
   "title": "Epilogue · Roads Never End",
   "location": "Everywhere you've been",
   "art": 0,
   "station": "t2am",
   "mood": "warm, open",
   "story": "The shop is busy again. Taku sells stickers to tourists. Hana runs a clean league. Ren still drives the Ridge on Thursdays, and now someone follows him.",
   "missions": [
    {
     "id": "c8_1",
     "title": "Thursday Run",
     "ctx": "Night Echo's Thursday run. Ren lets you set the line.",
     "map": 3,
     "variant": 2,
     "mode": 1,
     "goal": "score",
     "target": 6000,
     "bots": 1,
     "rival": "",
     "rp": 1,
     "rcar": "tsubame",
     "car": "",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1000,
     "gift": "",
     "station": "t2am",
     "intensity": 2,
     "pre": [
      [
       "ren",
       "Thursday."
      ],
      [
       "you",
       "You're early."
      ],
      [
       "ren",
       "You're late. Lead."
      ]
     ],
     "win": [
      [
       "ren",
       "Same time next week."
      ]
     ],
     "lose": [
      [
       "ren",
       "Again. We have all night."
      ]
     ],
     "chars": [
      "ren"
     ]
    },
    {
     "id": "c8_2",
     "title": "Starter Cup",
     "ctx": "Hana's new League opens with a kei and starter-car cup. Everyone in cheap cars, everyone grinning.",
     "map": 2,
     "variant": 0,
     "mode": 0,
     "goal": "score",
     "target": 3000,
     "bots": 3,
     "rival": "",
     "rp": 3,
     "rcar": "",
     "car": "haijin",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 900,
     "gift": "",
     "station": "ss",
     "intensity": 2,
     "pre": [
      [
       "hana",
       "Starter Cup. Nobody gets to bring their money car."
      ],
      [
       "taku",
       "I've been training for this my whole life."
      ],
      [
       "you",
       "You've been delivering ramen."
      ],
      [
       "taku",
       "Training."
      ]
     ],
     "win": [
      [
       "taku",
       "I came second! To you! That counts as first in my family."
      ]
     ],
     "lose": [
      [
       "taku",
       "Ha! The truck wins! Rematch?"
      ]
     ],
     "chars": [
      "hana",
      "taku"
     ]
    },
    {
     "id": "c8_3",
     "title": "Roads Never End",
     "ctx": "Gen asks you to take the Roadstar out one more time. Just for the drive.",
     "map": 3,
     "variant": 2,
     "mode": 0,
     "goal": "clean",
     "target": 4000,
     "bots": 0,
     "rival": "",
     "rp": 5,
     "rcar": "",
     "car": "roadstar",
     "laps": 2,
     "len": 90,
     "bonus": {},
     "reward": 1500,
     "gift": "",
     "station": "t2am",
     "intensity": 1,
     "pre": [
      [
       "gen",
       "Take the Roadstar. Not for a race."
      ],
      [
       "you",
       "Then for what?"
      ],
      [
       "gen",
       "So you remember what it felt like when nobody knew your name."
      ]
     ],
     "win": [
      [
       "gen",
       "There. Same car. Different driver."
      ]
     ],
     "lose": [
      [
       "gen",
       "Again. There's no hurry anymore."
      ]
     ],
     "chars": [
      "gen"
     ]
    }
   ]
  }
 ]
}
