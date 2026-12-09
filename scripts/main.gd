extends Node3D
## Redline Ronin (Godot 4 port) — arcade top-down touge drifting.
## Everything is built in code so the project stays small and readable.

# ---------------------------------------------------------------- data
const CARS := [
	# id, name, model, accel, top speed (m/s), grip, turn, drive
	["kitsune", "Hayate Kaminari 84", "rastilho", 15.0, 46.0, 9.0, 2.6, "RWD"],
	["raijin", "Akatsuki Sora 90", "braseiro", 16.5, 50.0, 9.5, 2.7, "RWD"],
	["momo", "Hayate Amae 77", "dengo", 14.0, 44.0, 8.6, 2.6, "RWD"],
	["kaiju", "Kurogane Hinoko V6", "brasa", 18.0, 52.0, 9.0, 2.5, "RWD"],
	["tsubame", "Akatsuki Hinoko R", "chispa", 17.0, 52.0, 9.8, 2.8, "RWD"],
	["oni", "Kurogane Andon 4D", "candeia", 15.5, 48.0, 9.2, 2.5, "RWD"],
	["kumo", "Kurogane Kaji Wagon", "forja", 15.0, 47.0, 9.0, 2.4, "RWD"],
	["ryu", "Ryujin Uzu GT", "redemoinho", 19.0, 55.0, 10.0, 2.7, "RWD"],
	["saru", "Hayate Hiro Spider", "fornalha", 16.0, 49.0, 9.6, 2.9, "RWD"],
	["stern", "Shirokane Inazuma 4D", "relampago", 17.0, 51.0, 9.8, 2.6, "RWD"],
	["kazer", "Hayate Hibachi RS", "faisca", 16.0, 48.0, 9.8, 2.8, "RWD"],
	["andon", "Hayate Kama RWD", "caldeira", 17.0, 49.0, 9.4, 2.9, "RWD"],
	["basalt", "Ryujin Genbu R", "basalto", 19.5, 55.0, 10.2, 2.7, "RWD"],
	["kasai", "Ryujin Kasai VR", "fogareiro", 21.0, 58.0, 10.0, 2.7, "RWD"],
	["hayabusa", "Ryujin Chochin SR", "lampiao", 22.0, 60.0, 10.6, 2.8, "RWD"],
	["shogun", "Shirokane Iwa Evo", "granito", 20.0, 56.0, 11.5, 2.6, "AWD"],
	["inazuma", "Shirokane Raiun AWD", "trovao", 19.0, 54.0, 11.2, 2.6, "AWD"],
	["arashi", "Ryujin Arashi R4", "temporal", 22.0, 58.0, 11.8, 2.7, "AWD"],
	["kazers", "Shirokane Kogarashi", "minuano", 18.0, 53.0, 10.4, 2.7, "RWD"],
	["hibana", "Akatsuki Kinako 4D", "quindim", 16.0, 50.0, 9.6, 2.6, "RWD"],
	["yamabiko", "Mameshiba Coco", "cocada", 12.0, 40.0, 8.4, 3.0, "RWD"],
	["kurogane", "Mameshiba Hiuchi Truck", "isqueiro", 12.5, 41.0, 8.0, 2.8, "RWD"],
	["hilift", "Kurogane Taimatsu Pickup", "ticao", 14.0, 45.0, 8.4, 2.4, "RWD"],
	# hand-built models (appended so existing saves keep their car index)
	["roadstar", "Roadstar NA", "roadstar", 14.5, 46.0, 9.4, 2.9, "RWD"],      # light, balanced, forgiving
	["alpo", "Alpo Works", "alpo", 15.5, 47.0, 9.9, 3.1, "RWD"],               # agile, quick to rotate
	["haijin", "Haijin Kei Truck", "haijin", 11.5, 38.0, 7.6, 3.0, "RWD"],     # low grip, playful, slow
]

# Touge layout (from the web version's "ridge" pass), metres.
const MAPS := [
	{"name": "Harbor Docks · sunset", "arena": 80.0, "ground": "#3a3d44", "top": "#2b3a6b", "hor": "#f6a26b", "sun": "#ffd2a1", "fog": "#e9a27c", "obs": [[0,0,5],[-22,-14,2.5],[22,14,2.5],[-22,16,2],[22,-16,2]]},
	{"name": "Rooftop Lot · night", "theme": "rooftop", "arena": 70.0, "ground": "#2a2c33", "top": "#070b18", "hor": "#3a2a5a", "sun": "#b8a8ff", "fog": "#1a1830", "night": true, "obs": [[-14,0,3],[14,0,3],[0,-20,2],[0,20,2]]},
	{"name": "Drift Bowl · noon", "arena": 90.0, "ground": "#4a4c52", "top": "#3f7fd8", "hor": "#cfe6ff", "sun": "#fff3dc", "fog": "#cfe0f0", "obs": [[0,0,8],[-30,-30,2],[30,30,2],[30,-30,2],[-30,30,2]]},
	{"name": "Myogi Ridge · sunset", "scale": 2.2, "w": 15.0, "ground": "#5d7a3a", "top": "#2b3a6b", "hor": "#f6a26b", "sun": "#ffd2a1", "fog": "#e9a27c", "pts": [[-90,-40],[-60,-70],[-10,-78],[30,-60],[70,-74],[100,-40],[92,0],[60,10],[40,-12],[20,6],[48,30],[96,40],[84,78],[30,84],[-10,60],[-30,82],[-80,80],[-100,40],[-76,10],[-104,-12]]},
	{"name": "Usui Serpent · dusk", "scale": 2.2, "w": 14.0, "ground": "#4f6b3a", "top": "#1d2350", "hor": "#d77fa1", "sun": "#ffb0c8", "fog": "#9a7fb0", "pts": [[-60,-60],[60,-60],[71,-49],[60,-38],[-60,-38],[-71,-27],[-60,-16],[60,-16],[71,-5],[60,6],[-60,6],[-71,17],[-60,28],[60,28],[71,39],[60,50],[-60,50],[-92,46],[-102,20],[-98,-20],[-102,-50],[-86,-68]]},
	{"name": "Akagi Downhill · noon", "scale": 2.4, "w": 16.0, "ground": "#6f8a45", "top": "#3f7fd8", "hor": "#cfe6ff", "sun": "#fff3dc", "fog": "#cfe0f0", "pts": [[-80,-60],[-20,-72],[40,-66],[80,-40],[70,-10],[30,-14],[10,8],[40,26],[84,30],[90,66],[50,84],[0,70],[-30,84],[-76,70],[-60,40],[-90,20],[-64,0],[-96,-24]]},
	{"name": "Hokkaido Snow Pass · night", "scale": 2.4, "w": 16.0, "ground": "#dfe6ee", "top": "#070b18", "hor": "#26345a", "sun": "#9fb4ff", "fog": "#1a2440", "night": true, "pts": [[-90,-40],[-60,-70],[-10,-78],[30,-60],[70,-74],[100,-40],[92,0],[60,10],[40,-12],[20,6],[48,30],[96,40],[84,78],[30,84],[-10,60],[-30,82],[-80,80],[-100,40],[-76,10],[-104,-12]]},
	{"name": "Kanagawa Bay · free roam", "theme": "world", "scale": 3.0, "w": 16.0, "ground": "#55664a", "top": "#2b3a6b", "hor": "#f6a26b", "sun": "#ffd2a1", "fog": "#e9a27c",
	 "pts": [[-60,-70],[-20,-78],[20,-74],[52,-66],[70,-50],[74,-28],[66,-8],[74,12],[70,34],[52,46],[34,40],[22,54],[34,70],[14,82],[-8,72],[-24,84],[-44,72],[-36,54],[-58,44],[-72,22],[-66,0],[-76,-24],[-74,-50]]},
	{"name": "Maastricht · dusk", "theme": "maastricht", "scale": 1.0, "w": 12.0, "ground": "#6d6a64", "top": "#3a4766", "hor": "#e8a07a", "sun": "#ffc9a0", "fog": "#b9a59a",
	 "pts": [[-70,75],[-60,110],[-45,140],[-20,150],[20,150],[40,140],[48,115],[52,90],[90,85],[150,82],[200,78],[240,70],[245,50],[200,40],[140,42],[90,40],[45,38],[0,38],[-40,38],[-44,10],[-44,-30],[-50,-80],[-70,-120],[-85,-160],[-95,-190],[-120,-175],[-135,-130],[-140,-80],[-150,-40],[-150,0],[-130,30],[-100,55]]}
]
var map_idx = 0
var TRACK_PTS: Array = MAPS[3].pts   # first touge layout (maps 0-2 are arenas without pts)
var TRACK_SCALE = 2.2
var ROAD_W = 15.0
var track_root: Node3D
var env: Environment
var sun: DirectionalLight3D
var ground_mat: StandardMaterial3D
var bots: Array = []
var arena := 0.0
var obs: Array = []
var zone: MeshInstance3D
var zone_t := 0.0
var music_on = true
var hq = true

enum S { MENU, RACE, RESULT }
var state = S.MENU
var car_idx = 0
var save = {"ver": 2, "best": 0, "credits": 0, "car": 0, "map": 0, "variant": 0, "music": true, "hq": true, "name": "", "mode": 0, "up": {}, "camp": [], "event_day": "", "relay": "wss://redline-ronin-relay.onrender.com", "gfx": -1, "xp": 0, "mvol": 0.8, "owned": [], "online_races": 0, "last_owned": "roadstar", "mmode": 0, "mstation": 0, "cine": false, "evol": 1.0, "fvol": 1.0, "seen": [], "stance": {}, "dmg": {}, "parts": {}, "mismatch": {}, "collect": [], "style": {}, "keep_dmg": true, "dmg_mode": 0, "sb_refresh": "", "sb_email": "", "cloud_ver": 0, "disc": [], "wk": {}, "rmotion": false, "clock": 1200.0, "dents": {}, "tgas": false, "tsteer": 0, "assist": false}

# ---------------------------------------------------------------- nodes
var cam: Camera3D
var car_root: Node3D
var car_model: Node3D
var wheels = {}            # name -> Node3D
var smoke: Array[GPUParticles3D] = []
var skid_mm: MultiMeshInstance3D
var skid_i = 0
var hud: CanvasLayer
var lbl = {}
var touch: Control
var engine_player: AudioStreamPlayer
var music: AudioStreamPlayer

# ---------------------------------------------------------------- track
var center: PackedVector2Array = []   # centreline samples (x,z)
var tang: PackedVector2Array = []
var near_i = 0

# ---------------------------------------------------------------- car state
var pos = Vector2.ZERO
var vel = Vector2.ZERO
var yaw = 0.0
var yaw_rate = 0.0
var steer = 0.0
var spec: Array
var spin = 0.0

# ---------------------------------------------------------------- scoring
var chain = 0.0
var mult = 1.0
var score = 0.0
var bank_t = 0.0
var race_t = 0.0
const RACE_LEN := 90.0
const BANK_DELAY := 0.55     # seconds out of a drift before the chain is banked (was 1.2)
var crash_n = 0
var wall_t = 0.0
# handling profile multipliers (1.0 = original tuning; set HANDLING_BASELINE to compare)
const HANDLING_BASELINE := false
var hresp = 1.0
var hslide = 1.0
var hbrake = 1.0
const HANDLING := {
	"roadstar": {"kg": 960, "wb": 2.27, "resp": 1.12, "slide": 1.0, "brake": 1.08},
	"alpo": {"kg": 940, "wb": 2.40, "resp": 1.18, "slide": 1.08, "brake": 1.0},
	"haijin": {"kg": 760, "wb": 1.90, "resp": 1.06, "slide": 0.82, "brake": 0.9},
}
func _handling(c: Array) -> Dictionary:
	if HANDLING_BASELINE: return {"resp": 1.0, "slide": 1.0, "brake": 1.0}
	var id = String(c[0])
	if HANDLING.has(id): return HANDLING[id]
	var e = _engine_for(c)
	if c[7] == "AWD": return {"resp": 0.94, "slide": 1.12, "brake": 1.05}   # planted, harder to unstick
	if e == "kei": return {"resp": 1.08, "slide": 0.9, "brake": 0.92}        # light, loose
	if e == "turbo6": return {"resp": 0.95, "slide": 1.0, "brake": 1.04}     # heavy, fast
	if e == "v6": return {"resp": 0.97, "slide": 0.95, "brake": 1.0}
	return {"resp": 1.0, "slide": 1.0, "brake": 1.0}
var race_len = RACE_LEN
const VARIANTS := ["Standard", "Reverse", "Night", "Sprint", "Wet", "Technical", "High Speed"]
var variant = 0
var crash_flash = 0.0

func _ready() -> void:
	_load_save()
	car_idx = clampi(int(save.car), 0, CARS.size() - 1)
	map_idx = clampi(int(save.map), 0, MAPS.size() - 1); music_on = bool(save.music); hq = bool(save.hq)
	variant = clampi(int(save.variant), 0, VARIANTS.size() - 1); mode = clampi(int(save.mode), 0, MODES.size() - 1)
	if String(save.name) == "": save.name = "Driver%02d" % (randi() % 100); _write_save()
	_net_init()
	if int(save.ver) < 3:
		# existing players keep every car they could drive before (nothing is locked retroactively)
		var played = int(save.credits) > 0 or int(save.best) > 0
		var o = []
		for c in CARS:
			if played or STARTERS.has(String(c[0])): o.append(String(c[0]))
		save.owned = o; save.xp = _xp_for(1 + int(save.credits) / 500); save.ver = 3; _write_save()
	if not save.owned.has(String(CARS[car_idx][0])): car_idx = _car_index(String(save.last_owned)); save.car = car_idx
	if String(save.relay) == "ws://127.0.0.1:8080": save.relay = "wss://redline-ronin-relay.onrender.com"   # old default → live server
	gfx = int(save.gfx)
	if gfx < 0 or gfx > 2: gfx = (1 if OS.has_feature("mobile") else 2) if bool(save.hq) else 0
	_build_theme()
	_setup_input()
	_build_environment()
	_load_map()
	_build_skids()
	_build_rain()
	_build_hud()
	_build_audio()
	_spawn_car()
	_spawn_bots()
	_apply_quality()
	_reset_car()
	_enter_menu()
	_input_boot()
	_cloud_start()

# ================================================================= input
func _setup_input() -> void:
	var map = {
		"radio_next": [KEY_N, JOY_BUTTON_RIGHT_STICK],
		"radio_prev": [KEY_B],
		"radio_skip": [KEY_K],
		"accel": [KEY_W, KEY_UP, JOY_BUTTON_A],
		"brake": [KEY_S, KEY_DOWN, JOY_BUTTON_B],
		"left": [KEY_A, KEY_LEFT, JOY_BUTTON_DPAD_LEFT],
		"right": [KEY_D, KEY_RIGHT, JOY_BUTTON_DPAD_RIGHT],
		"handbrake": [KEY_SPACE, KEY_SHIFT, JOY_BUTTON_X, JOY_BUTTON_RIGHT_SHOULDER],
		"reset": [KEY_R, KEY_BACKSPACE, JOY_BUTTON_Y],
		"confirm": [KEY_ENTER, JOY_BUTTON_START],
		"back": [KEY_ESCAPE, JOY_BUTTON_BACK],
		"map_up": [KEY_W, KEY_UP, JOY_BUTTON_DPAD_UP],
		"map_down": [KEY_S, KEY_DOWN, JOY_BUTTON_DPAD_DOWN],
		"music": [KEY_M, JOY_BUTTON_LEFT_SHOULDER],
		"quality": [KEY_Q],
	}
	for a in map:
		if not InputMap.has_action(a):
			InputMap.add_action(a, 0.15)
		for k in map[a]:
			var ev: InputEvent
			if (k is int) and k >= KEY_SPACE:
				ev = InputEventKey.new(); ev.physical_keycode = k
			else:
				ev = InputEventJoypadButton.new(); ev.button_index = k
			InputMap.action_add_event(a, ev)
	# analog: left stick steers, triggers drive
	var ax = [["left", JOY_AXIS_LEFT_X, -1.0], ["right", JOY_AXIS_LEFT_X, 1.0], ["accel", JOY_AXIS_TRIGGER_RIGHT, 1.0], ["brake", JOY_AXIS_TRIGGER_LEFT, 1.0]]
	for e in ax:
		var m = InputEventJoypadMotion.new(); m.axis = e[1]; m.axis_value = e[2]
		InputMap.action_add_event(e[0], m)

# ================================================================= world
func _build_environment() -> void:
	env = Environment.new()
	var sky = Sky.new()
	var sm = ProceduralSkyMaterial.new()
	sm.sky_top_color = Color("#2b3a6b"); sm.sky_horizon_color = Color("#f6a26b")
	sm.ground_horizon_color = Color("#c77a58"); sm.ground_bottom_color = Color("#2a2030")
	sm.sun_angle_max = 20.0; sm.sun_curve = 0.08
	sky.sky_material = sm
	env.background_mode = Environment.BG_SKY; env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY; env.ambient_light_energy = 0.9
	env.tonemap_mode = Environment.TONE_MAPPER_ACES; env.tonemap_exposure = 1.0
	env.glow_enabled = true; env.glow_intensity = 0.6; env.glow_bloom = 0.05; env.glow_hdr_threshold = 1.2
	env.ssao_enabled = true; env.ssao_intensity = 1.0
	env.fog_enabled = true; env.fog_light_color = Color("#e9a27c"); env.fog_density = 0.0025; env.fog_sky_affect = 0.3
	env.adjustment_enabled = true; env.adjustment_saturation = 1.12; env.adjustment_contrast = 1.06
	var we = WorldEnvironment.new(); we.environment = env; add_child(we)

	sun = DirectionalLight3D.new()
	sun.light_color = Color("#ffd2a1"); sun.light_energy = 1.6
	sun.rotation_degrees = Vector3(-38, -35, 0)
	sun.shadow_enabled = true; sun.directional_shadow_max_distance = 140.0
	sun.shadow_blur = 1.5
	add_child(sun)

	cam = Camera3D.new(); cam.fov = 52.0; cam.far = 1500.0; add_child(cam)

	# ground
	var g = MeshInstance3D.new(); var pm = PlaneMesh.new(); pm.size = Vector2(900, 900); g.mesh = pm; ground_node = g
	ground_mat = StandardMaterial3D.new(); var gm = ground_mat; gm.albedo_color = Color("#5d7a3a"); gm.roughness = 1.0
	g.material_override = gm; g.position.y = -0.02; add_child(g)

# ================================================================= track
func _cr(p0: Vector2, p1: Vector2, p2: Vector2, p3: Vector2, t: float) -> Vector2:
	var t2 = t * t; var t3 = t2 * t
	return 0.5 * ((2.0 * p1) + (-p0 + p2) * t + (2.0 * p0 - 5.0 * p1 + 4.0 * p2 - p3) * t2 + (-p0 + 3.0 * p1 - 3.0 * p2 + p3) * t3)

func _load_map() -> void:
	var M: Dictionary = MAPS[map_idx].duplicate()
	var vname: String = VARIANTS[variant]
	if vname == "Night" and not M.get("night", false):
		M.night = true; M.top = "#070b18"; M.hor = "#2a2a52"; M.sun = "#a8b4ff"; M.fog = "#161a30"
	if vname == "Wet":
		M.top = "#3a4352"; M.hor = "#77808f"; M.fog = "#6b7482"; M.sun = "#c8d2e0"
	if M.has("pts"): TRACK_PTS = M.pts; TRACK_SCALE = M.scale; ROAD_W = M.w
	if vname == "Technical": ROAD_W *= 0.8
	elif vname == "High Speed": ROAD_W *= 1.25
	surf_k = 0.85 if vname == "Wet" else 1.0
	ground_mat.roughness = 0.25 if vname == "Wet" else 0.95
	if track_root: track_root.queue_free()
	track_root = Node3D.new(); add_child(track_root)
	center = PackedVector2Array(); tang = PackedVector2Array(); near_i = 0
	var sm: ProceduralSkyMaterial = env.sky.sky_material
	sm.sky_top_color = Color(M.top); sm.sky_horizon_color = Color(M.hor); sm.ground_horizon_color = Color(M.hor).darkened(0.3)
	env.fog_light_color = Color(M.fog); sun.light_color = Color(M.sun)
	var night: bool = M.get("night", false)
	sun.light_energy = 0.35 if night else 1.6; env.ambient_light_energy = 0.35 if night else 0.9
	ground_mat.albedo_color = Color(M.ground)
	if ground_node: ground_node.position.y = -0.02
	if vname == "Technical" and M.has("arena"):
		var ob: Array = M.obs.duplicate(); ob.append_array([[-8, -10, 1.2], [8, 10, 1.2], [-20, 18, 1.2]]); M.obs = ob
	arena = M.get("arena", 0.0); obs = []; zone = null; road_mat = null; props_dyn.clear()
	if arena > 0.0:
		_build_arena(M)
		if M.get("theme", "") != "rooftop": _dress_lot(arena)
	else:
		_build_track()
		if M.get("theme", "") == "maastricht": _build_maastricht()
		else: _dress_track(M); _dress_roadside(M)
		if M.get("theme", "") == "world": _build_world()
	if vname == "Reverse":      # drive the same layout the other way round
		center.reverse(); tang.reverse()
		for i in tang.size(): tang[i] = -tang[i]
	_plan_speeds()
	if night:
		for i in range(0, center.size(), 30):
			var l = OmniLight3D.new(); l.light_color = Color("#ffc27a"); l.light_energy = 3.0; l.omni_range = 26.0
			l.omni_attenuation = 1.4; l.light_volumetric_fog_energy = 1.5; l.distance_fade_enabled = true; l.distance_fade_begin = 90.0; l.distance_fade_length = 20.0
			var nrm = Vector2(-tang[i].y, tang[i].x)
			var p = center[i] + nrm * (ROAD_W * 0.5 + 3.0); l.position = Vector3(p.x, 6.0, p.y); track_root.add_child(l)
	_apply_look(M, vname)
	_mist(M, vname)
	_spawn_pickups()
	if car_root:
		_spawn_bots(); _reset_car()

func _build_track() -> void:
	var pts: Array[Vector2] = []
	for p in TRACK_PTS: pts.append(Vector2(p[0], p[1]) * TRACK_SCALE)
	var n = pts.size()
	for i in n:
		for k in 24:
			center.append(_cr(pts[(i - 1 + n) % n], pts[i], pts[(i + 1) % n], pts[(i + 2) % n], k / 24.0))
	var m = center.size()
	for i in m:
		tang.append((center[(i + 1) % m] - center[(i - 1 + m) % m]).normalized())

	# road + kerbs + shoulders in one mesh, vertex coloured
	var st = SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var bands = [[-ROAD_W * 0.5 - 3.0, -ROAD_W * 0.5 - 1.2, Color("#5e5544")], [-ROAD_W * 0.5 - 1.2, -ROAD_W * 0.5, Color.WHITE], [-ROAD_W * 0.5, ROAD_W * 0.5, Color("#2d2f34")], [ROAD_W * 0.5, ROAD_W * 0.5 + 1.2, Color.WHITE], [ROAD_W * 0.5 + 1.2, ROAD_W * 0.5 + 3.0, Color("#5e5544")]]
	for i in m:
		var j = (i + 1) % m
		var na = Vector2(-tang[i].y, tang[i].x); var nb = Vector2(-tang[j].y, tang[j].x)
		for b in bands:
			var col: Color = b[2]
			if col == Color("#2d2f34"): continue
			if col == Color.WHITE and (i / 3) % 2 == 0: col = Color("#d23a32")
			var y = 0.02 if col == Color("#2d2f34") else 0.04
			var a0: Vector2 = center[i] + na * b[0]; var a1: Vector2 = center[i] + na * b[1]
			var b0: Vector2 = center[j] + nb * b[0]; var b1: Vector2 = center[j] + nb * b[1]
			for v in [a0, b0, b1, a0, b1, a1]:
				st.set_color(col); st.set_normal(Vector3.UP); st.add_vertex(Vector3(v.x, y, v.y))
	var road = MeshInstance3D.new(); road.mesh = st.commit()
	var rm = StandardMaterial3D.new(); rm.vertex_color_use_as_albedo = true; rm.roughness = 0.85; road_mat = rm
	road.material_override = rm; track_root.add_child(road)
	_road_surface(m)

	# guard rails on the outside of bends, trees + rocks beyond, chevrons in hairpins
	var rail: PackedScene = load("res://props/guard_rail.glb")
	var trees = [load("res://props/arvoreta_pinheiro.glb"), load("res://props/arvoreta_folhosa.glb"), load("res://props/arbusto.glb")]
	var rocks: PackedScene = load("res://props/pedras_monte.glb")
	var chevL: PackedScene = load("res://props/placa_chevron_esq.glb")
	var chevR: PackedScene = load("res://props/placa_chevron_dir.glb")
	var lamp: PackedScene = load("res://props/poste_luz.glb")
	var rng = RandomNumberGenerator.new(); rng.seed = 7
	for i in range(0, m, 4):
		var t = tang[i]; var nrm = Vector2(-t.y, t.x)
		var turn = tang[(i - 8 + m) % m].cross(tang[(i + 8) % m])
		var outer = -1.0 if turn > 0 else 1.0
		if rail and absf(turn) > 0.05:
			_place(rail, center[i] + nrm * outer * (ROAD_W * 0.5 + 3.6), atan2(t.x, t.y) + PI * 0.5, 1.0)
		if absf(turn) > 0.35 and i % 16 == 0:
			_place(chevL if outer < 0 else chevR, center[i] + nrm * outer * (ROAD_W * 0.5 + 5.5), atan2(nrm.x * -outer, nrm.y * -outer), 1.4)
		if i % 40 == 0 and lamp:
			_place(lamp, center[i] + nrm * -outer * (ROAD_W * 0.5 + 4.0), atan2(t.x, t.y), 1.0)
		for k in 2:
			var side = 1.0 if rng.randf() < 0.5 else -1.0
			var p: Vector2 = center[i] + nrm * side * rng.randf_range(ROAD_W * 0.5 + 8.0, ROAD_W * 0.5 + 40.0)
			if k == 0 and _track_dist(p) > ROAD_W * 0.5 + 6.0 and rng.randf() < 0.3:
				_place(trees[rng.randi() % trees.size()], p, rng.randf() * TAU, rng.randf_range(1.6, 3.2))
		if i % 20 == 0 and rocks:
			_place(rocks, center[i] + nrm * -outer * (ROAD_W * 0.5 + 9.0), rng.randf() * TAU, rng.randf_range(1.5, 3.0))

func _dress_track_hook() -> void:
	pass
# ---- SkidStorm-style arena: open lot, tyre walls, obstacles to drift around, moving score zone
func _build_arena(M: Dictionary) -> void:
	var A = arena
	var roof = M.get("theme", "") == "rooftop"
	var lot = MeshInstance3D.new(); var pm = PlaneMesh.new(); pm.size = Vector2(A, A); lot.mesh = pm
	var lm = StandardMaterial3D.new(); lm.albedo_color = Color(M.ground); lm.roughness = 0.9; road_mat = lm; lot.material_override = lm; lot.position.y = 0.01; track_root.add_child(lot)
	var st = SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for k in range(-4, 5):
		for ax in 2:
			var a = Vector2(k * A / 10.0, -A * 0.45); var b = Vector2(k * A / 10.0 + 0.25, A * 0.45)
			if ax == 1: a = Vector2(a.y, a.x); b = Vector2(b.y, b.x)
			for v in [Vector2(a.x, a.y), Vector2(b.x, a.y), Vector2(b.x, b.y), Vector2(a.x, a.y), Vector2(b.x, b.y), Vector2(a.x, b.y)]:
				st.set_color(Color(1, 1, 1, 0.25)); st.set_normal(Vector3.UP); st.add_vertex(Vector3(v.x, 0.03, v.y))
	var lines = MeshInstance3D.new(); lines.mesh = st.commit(); var lnm = StandardMaterial3D.new(); lnm.vertex_color_use_as_albedo = true
	lnm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; lines.material_override = lnm; track_root.add_child(lines)
	var tyres: PackedScene = load("res://props/pneus_pilha_3.glb"); var cone: PackedScene = load("res://props/cone_transito.glb"); var lamp: PackedScene = load("res://props/poste_luz.glb")
	for k in range(int(A / 3.0)):
		var t = -A * 0.5 + k * 3.0 + 1.5
		if roof: continue
		for p in [Vector2(t, -A * 0.5), Vector2(t, A * 0.5), Vector2(-A * 0.5, t), Vector2(A * 0.5, t)]: _dyn_place(tyres, p, randf() * TAU, 1.3, 0.85, 3.0)
	for o in M.obs:
		if roof: obs.append([Vector2(o[0], o[1]), float(o[2])]); continue
		var c = Vector2(o[0], o[1]); var r: float = o[2]
		if r >= 2.5: obs.append([c, r])          # cone rings are knockable, tyre walls stay solid
		var n = int(r * 3.0) + 4
		for k in n: _dyn_place(tyres if r > 2.5 else cone, c + Vector2(cos(k * TAU / n), sin(k * TAU / n)) * r, randf() * TAU, 1.2, 0.85 if r > 2.5 else 0.35, 3.0 if r > 2.5 else 0.6, r <= 2.5)
	if roof: _decorate_rooftop(M, String(VARIANTS[variant]))
	else:
		for p in [Vector2(-A * 0.5, -A * 0.5), Vector2(A * 0.5, A * 0.5), Vector2(-A * 0.5, A * 0.5), Vector2(A * 0.5, -A * 0.5)]: _place(lamp, p * 0.98, 0.0, 1.4)
	# loop path around the obstacles for rivals + respawn
	var R0 = A * 0.3
	for k in 240:
		var a = k / 240.0 * TAU
		center.append(Vector2(sin(a) * R0 * 1.15, sin(a) * cos(a) * R0 * 1.3))
	for i in center.size(): tang.append((center[(i + 1) % 240] - center[(i - 1 + 240) % 240]).normalized())
	zone = MeshInstance3D.new(); var cyl = CylinderMesh.new(); cyl.top_radius = 7.0; cyl.bottom_radius = 7.0; cyl.height = 0.05; zone.mesh = cyl
	var zm = StandardMaterial3D.new(); zm.albedo_color = Color(0.92, 0.09, 0.55, 0.35); zm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	zm.emission_enabled = true; zm.emission = Color("#eb168b"); zm.emission_energy_multiplier = 1.5; zm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	zone.material_override = zm; zone.position = Vector3(A * 0.25, 0.05, 0); track_root.add_child(zone)

func _place(ps: PackedScene, p: Vector2, ry: float, s: float) -> void:
	if ps == null: return
	var n: Node3D = ps.instantiate(); n.position = Vector3(p.x, 0, p.y); n.rotation.y = ry; n.scale = Vector3.ONE * s
	track_root.add_child(n)

func _track_dist(p: Vector2) -> float:
	var best = INF
	for i in range(0, center.size(), 3):
		best = minf(best, p.distance_squared_to(center[i]))
	return sqrt(best)

# nearest centreline sample, searched around the last one (cheap per frame)
func _nearest(p: Vector2) -> int:
	var m = center.size(); var best = INF; var bi = near_i
	for k in range(-30, 31):
		var i = (near_i + k + m) % m
		var d = p.distance_squared_to(center[i])
		if d < best: best = d; bi = i
	near_i = bi
	return bi

# ================================================================= car
func _spawn_car() -> void:
	if car_root: car_root.queue_free()
	_apply_upgrades()
	car_root = Node3D.new(); add_child(car_root)
	var ps: PackedScene = load("res://cars/%s.glb" % spec[2])
	car_model = ps.instantiate(); car_root.add_child(car_model)
	wheels.clear()
	for w in ["Roda_DE", "Roda_DD", "Roda_TE", "Roda_TD"]:
		var n = car_model.find_child(w, true, false)
		if n: wheels[w] = n
	dent_orig.clear()
	_fix_wheels(car_model, wheels)
	call_deferred("_restore_damage")
	eprof = ENGINES[_engine_for(CARS[car_idx])]
	var sh = car_model.find_child("Sombra", true, false)
	if sh: sh.visible = false   # real shadows replace the baked blob
	_cast_shadows(car_model)
	_hd_textures(car_model, spec[2])
	_car_dress(car_model); _contact_shadow(car_root)
	my_lamps = _car_lamps(car_root, car_model, true)
	call_deferred("_find_parts")
	underglow = null
	call_deferred("_apply_style")
	call_deferred("_car_probe")
	dmg_smoke = _make_smoke(); dmg_smoke.amount = 10; dmg_smoke.position = Vector3(0, 0.8, 1.5); dmg_smoke.emitting = false; car_root.add_child(dmg_smoke)
	_repair()
	headlights.clear()
	smoke.clear()
	for sx in [-0.55, 0.55]:
		var hl = SpotLight3D.new(); hl.light_color = Color("#fff1d0"); hl.light_energy = 6.0; hl.spot_range = 40.0; hl.spot_angle = 28.0
		hl.position = Vector3(sx, 0.7, 2.1); hl.rotation.y = PI; hl.rotation.x = -0.12; hl.light_volumetric_fog_energy = 3.0; car_root.add_child(hl); headlights.append(hl)
		if not look.is_empty(): hl.light_energy = float(look.head); hl.visible = hl.light_energy > 0.05
	for w in ["Roda_TE", "Roda_TD"]:
		var p = _make_smoke()
		car_root.add_child(p)
		p.position = wheels[w].position if wheels.has(w) else Vector3(0.7 if w == "Roda_TE" else -0.7, 0.3, -1.2)
		p.position.y = 0.15
		smoke.append(p)

# The hand-built GLBs have their wheels baked in place (node origin at 0,0,0),
# so each wheel gets a pivot at its tyre centre to spin and steer correctly.
func _fix_wheels(root: Node3D, wd: Dictionary) -> void:
	var names = {"wheel_LF": "Roda_DE", "wheel_RF": "Roda_DD", "wheel_LR": "Roda_TE", "wheel_RR": "Roda_TD"}
	for k in names:
		var wn = root.find_child(k, true, false)
		if wn == null or not (wn is Node3D): continue
		var tire = wn.find_child(k + "_tire", true, false)
		var c = Vector3.ZERO
		if tire is MeshInstance3D and tire.mesh: c = tire.transform * tire.mesh.get_aabb().get_center()
		var piv = Node3D.new(); piv.name = names[k]
		wn.get_parent().add_child(piv); piv.position = wn.position + c
		wn.reparent(piv)
		wd[names[k]] = piv

func _hd_textures(n: Node, model: String) -> void:
	if n is MeshInstance3D and n.mesh:
		for si in n.mesh.get_surface_count():
			var m = n.get_active_material(si)
			if m is BaseMaterial3D:
				var key = ""
				var nm = String(m.resource_name).to_lower()
				if nm.begins_with("carroceria"): key = "carroceria"
				elif nm.begins_with("roda"): key = "roda"
				elif nm.begins_with("placa"): key = "placa"
				var path = "res://cars/hd/%s_%s.webp" % [model, key]
				if key != "" and ResourceLoader.exists(path):
					var mm = m.duplicate(); mm.albedo_texture = load(path)
					mm.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
					n.set_surface_override_material(si, mm)
	for c in n.get_children(): _hd_textures(c, model)

func _cast_shadows(n: Node) -> void:
	if n is GeometryInstance3D: n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	for c in n.get_children(): _cast_shadows(c)

# ---- rivals: follow the racing line with a scripted drift, score like the player
# ---- CPU rivals: a small car model per bot (position, heading, speed, yaw rate),
# driven by look-ahead steering and a curvature-based speed plan. The body, wheels and
# drift angle are derived from that motion, so what you see is what the bot is doing.
# Personalities only change parameters of the shared controller.
const BOT_P := [
	{"tag": "Aggressive", "spd": 1.04, "off": -1.6, "wob": 0.35, "mis": 0.03, "ang": 1.25, "grip": 1.0, "look": 0.9, "pass": 1.0},
	{"tag": "Technical", "spd": 0.99, "off": 1.2, "wob": 0.1, "mis": 0.01, "ang": 1.1, "grip": 1.06, "look": 1.15, "pass": 0.5},
	{"tag": "Veteran", "spd": 1.01, "off": 0.0, "wob": 0.15, "mis": 0.012, "ang": 1.0, "grip": 1.03, "look": 1.1, "pass": 0.3},
	{"tag": "Rookie", "spd": 0.9, "off": 2.2, "wob": 0.5, "mis": 0.06, "ang": 0.9, "grip": 0.92, "look": 0.8, "pass": 0.7},
	{"tag": "Speed", "spd": 1.08, "off": -2.2, "wob": 0.2, "mis": 0.03, "ang": 0.7, "grip": 0.97, "look": 1.0, "pass": 0.9},
	{"tag": "Balanced", "spd": 1.0, "off": 0.8, "wob": 0.2, "mis": 0.02, "ang": 1.0, "grip": 1.0, "look": 1.0, "pass": 0.6},
]
const BOT_NAMES := ["Ren", "Hana", "Daichi", "Kaito", "Mio", "Sora"]
const AI_LAT_G := 13.0       # m/s² cornering the planner assumes
const AI_BRAKE := 11.0
var bot_count = 3
var race_seed = 0
var vcap := PackedFloat32Array()

# per-sample speed limit from curvature, then a backward pass so bots brake *before* corners
func _plan_speeds() -> void:
	var m = center.size(); vcap.resize(m)
	if m < 8: return
	for i in m:
		var a = tang[(i - 3 + m) % m]; var b = tang[(i + 3) % m]
		var ds = maxf(center[(i + 3) % m].distance_to(center[(i - 3 + m) % m]), 0.5)
		var k = absf(a.angle_to(b)) / ds
		vcap[i] = minf(60.0, sqrt(AI_LAT_G / maxf(k, 0.0005)))
	for pp in 2:
		for j in range(m - 1, -1, -1):
			var nx = (j + 1) % m
			var ds2 = center[j].distance_to(center[nx])
			vcap[j] = minf(vcap[j], sqrt(vcap[nx] * vcap[nx] + 2.0 * AI_BRAKE * ds2))

func _spawn_bots() -> void:
	for b in bots:
		if is_instance_valid(b.node): b.node.queue_free()
	bots.clear()
	var m = center.size()
	if m < 4: return
	if vcap.size() != m: _plan_speeds()
	for k in bot_count:
		var c: Array = _rival_car(k)
		var n: Node3D = (load("res://cars/%s.glb" % c[2]) as PackedScene).instantiate()
		var sh = n.find_child("Sombra", true, false); if sh: sh.visible = false
		_cast_shadows(n); _car_dress(n); _contact_shadow(n); track_root.add_child(n); _car_lamps(n, n, false)
		var wd = {}
		for w in ["Roda_DE", "Roda_DD", "Roda_TE", "Roda_TD"]:
			var wn = n.find_child(w, true, false)
			if wn: wd[w] = wn
		_fix_wheels(n, wd)
		var P: Dictionary = BOT_P[(k + map_idx) % BOT_P.size()]
		var bname: String = BOT_NAMES[k]
		var lead = mode == 1 and k == 0
		if lead: P = {"tag": "Lead", "spd": 0.92, "off": 0.0, "wob": 0.1, "mis": 0.0, "ang": 1.3, "grip": 1.05, "look": 1.2, "pass": 0.0}
		if not mission.is_empty() and k == 0 and (String(mission.rival) != "" or String(mission.rcar) != ""):
			var who = String(mission.rival)
			if who == "" and mission.chars.size() > 0: who = String(CAMP.DATA.chars[mission.chars[0]].name)
			bname = who; P = (BOT_P[clampi(int(mission.rp), 0, BOT_P.size() - 1)] as Dictionary).duplicate()
			P.spd = (0.92 if lead else 0.97) + 0.02 * int(mission.ch); P.tag = "Lead" if lead else "Rival"
		var tag = Label3D.new(); tag.text = "%s · CPU" % bname; tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		tag.position = Vector3(0, 2.6, 0); tag.pixel_size = 0.01; tag.font_size = 40; tag.outline_size = 10
		tag.modulate = Color("#c9c1da"); tag.no_depth_test = true; n.add_child(tag)
		var i0 = 14 if lead else posmod(m - 10 * (k + 1), m)
		var lat0 = 0.0 if lead else (2.5 if k % 2 == 0 else -2.5)
		var p0 = center[i0] + Vector2(-tang[i0].y, tang[i0].x) * lat0
		var h0 = atan2(tang[i0].x, tang[i0].y)
		n.position = Vector3(p0.x, 0, p0.y); n.rotation.y = h0
		bots.append({"node": n, "name": bname, "P": P, "p": p0, "h": h0, "v": 0.0, "yr": 0.0, "i": i0, "lat": lat0, "drift": 0.0, "steer": 0.0,
			"spin": 0.0, "wheels": wd, "top": float(c[4]) * 0.8 * float(P.spd), "acc": float(c[3]) * 0.85,
			"score": 0.0, "prog": float(i0 if i0 < m / 2 else i0 - m), "ft": -1.0, "chain": 0.0, "mult": 1.0, "bank": 0.0, "mis": 0.0, "ph": randf() * TAU,
			"snd": _attach_engine_3d(n), "tx": p0, "th": h0})
		if gfx >= 1:
			var sm = _make_smoke(); sm.amount = 40; sm.position = Vector3(0, 0.3, -1.4); n.add_child(sm); bots[-1].smk = sm

func _rival_car(k: int) -> Array:
	if k == 0 and not mission.is_empty() and String(mission.get("rcar", "")) != "": return CARS[_car_index(String(mission.rcar))]
	var t = clampi(_tier(String(CARS[car_idx][0])), 1, 3)
	var pool = []
	for c in CARS:
		var ti = _tier(String(c[0]))
		if (ti == t or ti == t + 1) and c != CARS[car_idx] and c[7] == "RWD": pool.append(c)
	if pool.is_empty(): return CARS[(car_idx + 3 + k * 5) % CARS.size()]
	return pool[(k * 3 + map_idx + race_seed) % pool.size()]

func _bot_near(b: Dictionary) -> int:
	var m = center.size(); var best = INF; var bi: int = b.i
	for k in range(-12, 13):
		var j = (int(b.i) + k + m) % m
		var d = b.p.distance_squared_to(center[j])
		if d < best: best = d; bi = j
	return bi

func _step_bots(dt: float) -> void:
	var m = center.size()
	if m < 8: return
	var racing = state == S.RACE and race_t >= 0.0
	var pi = _nearest(pos)
	var half = (ROAD_W * 0.5 - 1.5) if arena <= 0.0 else 7.0
	var remote_bots = net_on and not is_host
	for b in bots:
		if not is_instance_valid(b.node): continue
		var P: Dictionary = b.P
		if remote_bots:
			# online guest: show the host's bots, smoothed (no local AI, no snapping)
			b.p = b.p.lerp(b.tx, clampf(dt * 10.0, 0, 1)); b.h = lerp_angle(b.h, b.th, clampf(dt * 10.0, 0, 1))
			b.node.position = Vector3(b.p.x, 0, b.p.y); b.node.rotation.y = b.h
			_bot_wheels(b, dt)
			continue
		var ni = _bot_near(b)
		var di_step = ni - int(b.i)
		if di_step > m / 2: di_step -= m
		elif di_step < -m / 2: di_step += m
		if racing: b.prog += di_step
		b.i = ni
		if racing and mode == 2 and b.ft < 0.0 and b.prog >= laps * m: b.ft = race_t
		var nrm = Vector2(-tang[ni].y, tang[ni].x)
		var my_lat = (b.p - center[ni]).dot(nrm)
		# --- choose a lane: personality line + gentle wander, move over to pass or avoid
		var lat_t = float(P.off) + sin(race_t * 0.5 + b.ph) * float(P.wob) * 1.6
		var spd_cap = INF
		var others = [[pos, vel.length(), pi]]
		for o in bots:
			if o != b and is_instance_valid(o.node): others.append([o.p, o.v, int(o.i)])
		for o in others:
			var di = posmod(int(o[2]) - ni, m)
			if di > m / 2: di -= m
			if di <= 0 or di > 16: continue           # only cars just ahead matter
			var o_lat = (o[0] - center[ni]).dot(nrm)
			if absf(o_lat - my_lat) < 3.4:
				var side = 1.0 if o_lat < 0.0 else -1.0
				if float(P.pass) > 0.4 and b.v > float(o[1]) + 1.0: lat_t = o_lat + side * 4.2       # overtake on the open side
				else: spd_cap = minf(spd_cap, float(o[1]) * 0.97)                                   # or tuck in behind, never ram
		lat_t = clampf(lat_t, -half, half)
		if absf(my_lat) > half + 2.0: lat_t = 0.0                                                  # off line: rejoin smoothly
		b.lat = move_toward(b.lat, lat_t, dt * 1.6)
		# --- speed plan: corner limit ahead, personality pace, mistakes
		var look_i = int(clampf(b.v * 0.9, 4.0, 40.0))
		var vt = minf(float(b.top), vcap[(ni + look_i) % m] * sqrt(float(P.grip)) * float(P.spd))
		vt = minf(vt, vcap[ni] * sqrt(float(P.grip)) * 1.05)
		vt = minf(vt, spd_cap)
		if absf(my_lat) > half + 2.0: vt = minf(vt, 16.0)
		if b.mis > 0.0: b.mis -= dt; vt *= 0.55
		elif racing and randf() < float(P.mis) * dt and b.v > 15.0: b.mis = 1.3; b.chain = 0.0; b.mult = 1.0
		if not racing: vt = 0.0
		var dv = vt - b.v
		b.v += clampf(dv, -AI_BRAKE * dt, float(b.acc) * dt * (1.0 - clampf(b.v / maxf(float(b.top), 1.0), 0.0, 0.9)))
		b.v = maxf(b.v, 0.0)
		# --- look-ahead (pure pursuit) steering with a rate-limited yaw rate
		var L = (6.0 + b.v * 0.45) * float(P.look)
		var ahead = int(L / maxf(center[ni].distance_to(center[(ni + 1) % m]), 0.5))
		var j = (ni + clampi(ahead, 2, 60)) % m
		var tp = center[j] + Vector2(-tang[j].y, tang[j].x) * b.lat
		var to = tp - b.p
		var err = wrapf(atan2(to.x, to.y) - b.h, -PI, PI)
		var want_yr = 2.0 * sin(err) * maxf(b.v, 2.0) / maxf(L, 1.0)
		var max_yr = AI_LAT_G * 1.3 / maxf(b.v, 4.0) + 0.4
		if b.mis > 0.0: want_yr += sin(race_t * 6.0 + b.ph) * 0.9
		want_yr = clampf(want_yr, -max_yr, max_yr)
		b.yr = move_toward(b.yr, want_yr, dt * 4.0)
		b.h = wrapf(b.h + b.yr * dt, -PI, PI)
		b.p += Vector2(sin(b.h), cos(b.h)) * b.v * dt
		# --- drift angle from lateral acceleration: the rear steps out in fast corners, then catches
		var alat = b.v * b.yr
		var want_d = 0.0
		var ja = (ni + clampi(int(b.v * 0.6), 3, 25)) % m
		var turn_ahead = tang[ni].cross(tang[ja])                   # which way the next bend goes
		var bend = absf(turn_ahead)
		if b.v > 10.0 and (absf(alat) > 2.5 or bend > 0.12):
			var sgn = signf(alat) if absf(alat) > 2.5 else signf(-turn_ahead)
			var amt = maxf(clampf(absf(alat) / AI_LAT_G, 0.0, 1.0), clampf(bend * 2.2, 0.0, 1.0))
			want_d = sgn * amt * 0.8 * float(P.ang)                   # up to ~45° for the big-angle drivers
		if b.mis > 0.0: want_d *= 1.8
		# initiation: a short feint the other way as a new bend starts (Scandinavian flick)
		var fe = float(b.get("feint", 0.0))
		if absf(want_d) > 0.25 and absf(b.drift) < 0.08 and fe <= 0.0 and b.v > 14.0: b.feint = 0.22; b.fsgn = -signf(want_d)
		if fe > 0.0: b.feint = fe - dt; want_d = float(b.fsgn) * 0.22
		# angle hunts a little with throttle, like a driver modulating the slide
		if absf(want_d) > 0.2: want_d += sin(race_t * 3.1 + b.ph) * 0.06 * float(P.ang)
		# spring-damper: the car swings into the angle, slightly overshoots, then settles
		var dspd = float(b.get("dv", 0.0))
		dspd += ((want_d - b.drift) * 26.0 - dspd * 7.5) * dt
		b.dv = dspd; b.drift = clampf(b.drift + dspd * dt, -0.95, 0.95)
		# sliding costs speed and pushes the car a touch wide, like real scrub
		if absf(b.drift) > 0.25:
			b.v *= 1.0 - absf(b.drift) * 0.18 * dt
			b.lat += signf(b.drift) * absf(b.drift) * 0.6 * dt
		b.node.position = Vector3(b.p.x, 0, b.p.y)
		b.node.rotation.y = b.h + b.drift
		_bot_wheels(b, dt)
		# same scoring rules as the player
		if racing:
			var deg = rad_to_deg(absf(b.drift))
			if deg > 10.0 and b.v > 7.5 and b.mis <= 0.0:
				b.chain += deg * b.v * 0.06 * dt; b.mult = minf(b.mult + dt * 0.25, 5.0); b.bank = 0.0
			else:
				b.bank += dt
				if b.bank > BANK_DELAY and b.chain > 0.0: b.score += b.chain * b.mult; b.chain = 0.0; b.mult = 1.0
		# contact with the player: two-circle bodies, both cars give way, light bumps keep the chain
		if state == S.RACE:
			var push = _resolve_cars(pos, yaw, b.p, b.h + b.drift)
			if push != Vector2.ZERO:
				var n2 = push.normalized(); pos += push * 0.6; b.p -= push * 0.4
				var into = -(vel - Vector2(sin(b.h), cos(b.h)) * b.v).dot(n2)
				if into > 0.0: vel += n2 * into * 0.7; b.v = maxf(0.0, b.v - into * 0.3); _impact(into, n2)
	# bots never overlap each other
	for a in bots.size():
		for c in range(a + 1, bots.size()):
			var A = bots[a]; var B = bots[c]
			var pushb = _resolve_cars(A.p, A.h + A.drift, B.p, B.h + B.drift)
			if pushb != Vector2.ZERO: A.p += pushb * 0.5; B.p -= pushb * 0.5

func _bot_wheels(b: Dictionary, dt: float) -> void:
	b.spin += b.v * dt / 0.3
	var bk = clampf((absf(b.drift) - 0.15) * 2.2, 0.0, 1.0) * clampf((b.v - 6.0) / 8.0, 0.0, 1.0)
	var key = str(b.node.get_instance_id())
	for w in ["Roda_TE", "Roda_TD"]:
		if b.wheels.has(w) and is_instance_valid(b.wheels[w]): _skid_at(key + w, b.wheels[w].global_position, bk * 0.8)
	if b.has("smk") and is_instance_valid(b.smk): b.smk.emitting = bk > 0.1; b.smk.amount_ratio = clampf(bk, 0.3, 1.0)
	var front_steer = clampf(b.yr * 0.25 - b.drift * 0.9, -0.5, 0.5)   # countersteer while sliding
	for w in b.wheels:
		var wn: Node3D = b.wheels[w]
		if is_instance_valid(wn): wn.rotation = Vector3(b.spin, front_steer if w.begins_with("Roda_D") else 0.0, 0)

func _bot_total(b: Dictionary) -> float:
	return b.score + b.chain * b.mult

func _reset_car() -> void:
	near_i = 0
	pos = center[0]; yaw = atan2(tang[0].x, tang[0].y)
	vel = Vector2.ZERO; yaw_rate = 0.0; steer = 0.0

func _reset_on_track() -> void:
	var i = _nearest(pos)
	pos = center[i]; yaw = atan2(tang[i].x, tang[i].y); vel = tang[i] * 6.0; yaw_rate = 0.0
	_lose_chain()

# ---- arcade drift model (same idea as the web version, tuned in metres)
func _step_car(dt: float) -> void:
	var accel_in = Input.get_action_strength("accel")
	var brake_in = Input.get_action_strength("brake")
	if state == S.MENU: vel = Vector2.ZERO; yaw_rate = 0.0; steer = 0.0   # showroom car never moves
	var steer_in = Input.get_action_strength("left") - Input.get_action_strength("right")
	if int(save.dmg_mode) == 0: steer_in = clampf(steer_in + maxf(0.0, damage - 0.25) * 0.13 * dmg_side, -1.0, 1.0)   # bent steering pulls slightly
	if input_dev == "pad": steer_in = signf(steer_in) * pow(absf(steer_in), 1.45)
	# DRIFT ASSIST (single player only): automatic throttle that holds a slide and eases off before a spin
	if bool(save.assist) and not net_on and state == S.RACE and race_t >= 0.0:
		race_assisted = true
		var f0 = Vector2(sin(yaw), cos(yaw)); var r0 = Vector2(cos(yaw), -sin(yaw))
		var sl = absf(atan2(vel.dot(r0), maxf(absf(vel.dot(f0)), 1.0)))
		if brake_in < 0.1: accel_in = maxf(accel_in, clampf(1.0 - maxf(0.0, sl - 0.45) * 1.4, 0.4, 1.0))
		if sl > 1.0: accel_in = minf(accel_in, 0.35)
	var hb = Input.is_action_pressed("handbrake")
	if state != S.RACE or race_t < 0.0: accel_in = 0.0; brake_in = 0.0; steer_in = 0.0; hb = false
	steer = move_toward(steer, steer_in, dt * lerpf(7.0, 4.2, clampf(vel.length() / 40.0, 0.0, 1.0)))   # calmer hands at speed

	var fwd = Vector2(sin(yaw), cos(yaw)); var right = Vector2(cos(yaw), -sin(yaw))
	var vf = vel.dot(fwd); var vr = vel.dot(right)
	var speed = vel.length()
	var slip = atan2(vr, maxf(absf(vf), 1.0))

	var top: float = spec[4] * (1.0 - (0.0 if int(save.dmg_mode) == 1 else maxf(0.0, damage - 0.25)) * 0.09) * (0.88 if arena <= 0.0 else 1.0)   # passes are narrow: a bit less top end
	var acc: float = spec[3]; var grip: float = spec[5]; var turn: float = spec[6]
	if eprof.turbo: acc *= 0.86 + 0.18 * float(eng.boost)      # turbo lag, then a bit of shove
	if state == S.RACE and vf < -3.0 and speed > 5.0 and chain > 0.0: _toast("SPIN-OUT · chain lost", Color("#f20b36")); _lose_chain()
	if accel_in > 0.0: vf += acc * accel_in * (1.0 - clampf(vf / top, 0.0, 1.0) * 0.85) * dt
	if brake_in > 0.0: vf -= (22.0 * hbrake if vf > 0.5 else 8.0) * brake_in * dt
	vf -= vf * 0.12 * dt                                   # rolling + air drag
	if hb: vf -= signf(vf) * 6.0 * dt

	# yaw: steering scaled by speed, countersteer assist while sliding
	var sf = clampf(speed / 7.0, 0.0, 1.0) * (1.0 - clampf((speed - 30.0) / 60.0, 0.0, 0.35))
	var target = steer * turn * sf * signf(vf + 0.01)
	var sliding = absf(slip) > 0.18 or hb
	if sliding:
		target += -slip * 1.6 * clampf(speed / 15.0, 0.0, 1.0)          # car rotates into the slide
		target += steer * 0.9 * sf                                       # extra authority to hold angle
		if spec[7] == "RWD": target += signf(slip) * accel_in * 0.35 * sf # power-over
	# weight transfer: braking or lifting mid-corner loads the front and helps the car rotate
	if speed > 12.0 and not sliding:
		target += steer * turn * sf * (0.16 * brake_in + (0.1 if accel_in < 0.1 else 0.0))
	yaw_rate = lerpf(yaw_rate, target, clampf(dt * (4.6 if not sliding else 3.3) * hresp, 0.0, 1.0))
	yaw += yaw_rate * dt

	# lateral grip: progressive falloff past the slip limit → long, holdable drifts
	var g = grip * surf_k
	if hb: g *= 0.22
	elif absf(slip) > 0.2: g *= lerpf(0.58, 0.37 * hslide, clampf((absf(slip) - 0.2) / 0.6, 0.0, 1.0)) * (1.0 - accel_in * (0.25 if spec[7] == "RWD" else 0.08))
	if absf(slip) > 0.2: g *= lerpf(1.0, 0.86, clampf(speed / 40.0, 0.0, 1.0))   # momentum carries a fast slide
	vr = move_toward(vr, 0.0, g * dt * (1.0 + absf(vr) * 0.05))
	vf -= absf(sin(slip)) * 1.2 * dt
	vel = fwd * vf + right * vr
	pos += vel * dt

	if arena > 0.0:
		_arena_collide()
	else:
		_track_collide()
	_after_collide(dt, vf, vr, top, accel_in, brake_in, slip, sliding, speed)

func _hit(nrm: Vector2) -> void:
	var into = -vel.dot(nrm)
	if into > 0.0:
		wall_t = 0.35
		vel += nrm * into * 1.6; vel *= 0.82
		_impact(into, nrm)

# Impact severity: light contact keeps the chain, a moderate hit halves the
# multiplier once (0.8 s grace, no stacking), only a heavy crash ends it.
const HIT_LIGHT := 5.0
const HIT_HEAVY := 9.5
var grace_t = 0.0
func _impact(into: float, nrm := Vector2.ZERO) -> void:
	if into <= 2.0: return
	_hit_sound(into)
	if into > HIT_HEAVY:
		crash_flash = 0.4; Input.start_joy_vibration(0, 0.6, 0.8, 0.25)
		if input_dev == "touch": Input.vibrate_handheld(60)
		_take_damage(into, nrm)
		if chain > 0.0: _toast("CRASH · chain lost", Color("#f20b36"))
		_lose_chain()
	elif into > HIT_LIGHT:
		crash_flash = maxf(crash_flash, 0.2); Input.start_joy_vibration(0, 0.3, 0.4, 0.15)
		if chain > 0.0 and grace_t <= 0.0:
			mult = maxf(1.0, mult * 0.5); _toast("BUMP · multiplier halved", Color("#ffb347"))
		grace_t = 0.8
	else:
		crash_flash = maxf(crash_flash, 0.06)
		if chain > 0.0: grace_t = maxf(grace_t, 0.5)

func _arena_collide() -> void:
	var h = arena * 0.5 - 2.2
	if pos.x > h: pos.x = h; _hit(Vector2(-1, 0))
	if pos.x < -h: pos.x = -h; _hit(Vector2(1, 0))
	if pos.y > h: pos.y = h; _hit(Vector2(0, -1))
	if pos.y < -h: pos.y = -h; _hit(Vector2(0, 1))
	if absf(pos.x) >= h or absf(pos.y) >= h:
		var wn = Vector2(-signf(pos.x), 0) if absf(pos.x) >= h else Vector2(0, -signf(pos.y))
		_nudge_props(pos - wn * 2.2, wn, vel.length())
	for o in obs:
		var d = pos - o[0]; var r: float = o[1] + 1.8
		if d.length() < r and d.length() > 0.01:
			var n = d.normalized(); pos = o[0] + n * r; _hit(n); _nudge_props(o[0] + n * o[1], n, vel.length())

func _track_collide() -> void:
	var i = _nearest(pos)
	var nrm = Vector2(-tang[i].y, tang[i].x)
	var off = (pos - center[i]).dot(nrm)
	var lim = ROAD_W * 0.5 + 2.6
	if absf(off) > lim:
		pos -= nrm * (absf(off) - lim) * signf(off)
		var into = vel.dot(nrm) * signf(off)
		if into > 0.0:
			wall_t = 0.35
			vel -= nrm * signf(off) * into * 1.6
			vel *= 0.82
			_impact(into, -nrm * signf(off))

func _after_collide(dt: float, vf: float, vr: float, top: float, accel_in: float, brake_in: float, slip: float, sliding: bool, speed: float) -> void:
	# visuals
	car_root.position = Vector3(pos.x, 0, pos.y)
	car_root.rotation.y = yaw
	var lean = clampf(-vr * 0.018, -0.09, 0.09) + dmg_side * damage * 0.035
	car_model.rotation.z = lerpf(car_model.rotation.z, lean, dt * 6.0)
	car_model.rotation.x = lerpf(car_model.rotation.x, -clampf(accel_in - brake_in, -1, 1) * 0.035, dt * 3.5)
	spin += vf * dt / 0.3
	for w in wheels:
		var n: Node3D = wheels[w]
		n.rotation = Vector3(spin, ((steer * 0.45 - (slip * 0.6 if sliding else 0.0)) if w.begins_with("Roda_D") else 0.0) + (dmg_toe if w == dmg_wheel else 0.0), float(n.get_meta("camber", 0.0)))
	if dmg_smoke: dmg_smoke.emitting = damage > 0.45 and state == S.RACE
	var slip_k = clampf((absf(slip) - 0.15) * 2.0, 0.0, 1.0) * clampf((speed - 5.0) / 8.0, 0.0, 1.0)
	if Input.is_action_pressed("handbrake") and speed > 4.0 and state == S.RACE: slip_k = maxf(slip_k, 0.5)
	for p in smoke:
		p.emitting = slip_k > 0.08; p.amount_ratio = clampf(slip_k, 0.25, 1.0)
	for w in ["Roda_TE", "Roda_TD"]:
		if wheels.has(w): _skid_at(w, car_root.to_global(wheels[w].position), slip_k * 0.9 if slip_k > 0.08 else 0.0)

	if engine_player: _audio_update(dt, vf, top, accel_in, slip, sliding, speed)
	_lamps_tick(brake_in, vf)

	_score(dt, slip, speed, sliding)

# ================================================================= skid marks
# ================================================================= scoring
func _score(dt: float, slip: float, speed: float, sliding: bool) -> void:
	if state != S.RACE: return
	race_t += dt
	if race_t < 0.0: return
	grace_t = maxf(0.0, grace_t - dt)
	if arena > 0.0 and zone:
		zone_t += dt
		if zone_t > 12.0:
			zone_t = 0.0; zone.position = Vector3(randf_range(-0.35, 0.35) * arena, 0.05, randf_range(-0.35, 0.35) * arena)
	var ang = rad_to_deg(absf(slip))
	wall_t = maxf(0.0, wall_t - dt)
	if sliding and ang > 10.0 and speed > 7.5 and wall_t <= 0.0:
		var pts = ang * speed * 0.06      # points per second (same as 60 fps before; no longer frame-rate dependent)
		tandem_k = _tandem_factor() if mode == 1 else 1.0
		pts *= tandem_k
		if zone and arena > 0.0 and Vector2(zone.position.x, zone.position.z).distance_to(pos) < 7.0: pts *= 2.0
		chain += pts * dt
		mult = minf(mult + dt * 0.25, 5.0)
		bank_t = 0.0
	else:
		bank_t += dt
		if bank_t > BANK_DELAY and chain > 0.0 and grace_t <= 0.0: _bank()
	_track_progress()
	if mode == 2:
		if prog >= laps * center.size(): finish_t = race_t; _finish()
		elif race_t >= 240.0: _finish()
	elif race_t >= race_len and not free_mode: _finish()

func _bank() -> void:
	best_chain = maxf(best_chain, chain * mult)
	score += chain * mult
	chain = 0.0; mult = 1.0

func _lose_chain() -> void:
	chain = 0.0; mult = 1.0; bank_t = 0.0; grace_t = 0.0

var res_panel: Control
var res_lbl: Label
var res_hint: Label
var res_btns := {}
var last_earned = 0
var last_newbest = false
var last_mission = ""
var last_xp = ""

func _place_of(p: float, ft: float) -> int:
	# 1-based race position from finish time (if finished) or progress
	var n = 1
	var others = []
	for b in bots: others.append([b.get("ft", -1.0), b.prog])
	for id in remotes: others.append([remotes[id].ft, remotes[id].prog])
	for o in others:
		if ft >= 0.0:
			if o[0] >= 0.0 and o[0] < ft: n += 1
		elif o[0] >= 0.0 or o[1] > p: n += 1
	return n

func _finish() -> void:
	_bank()
	state = S.RESULT
	var place = _place_of(prog, finish_t)
	if mode != 2:
		place = 1
		for b in bots: place += 1 if _bot_total(b) > score else 0
		for id in remotes: place += 1 if float(remotes[id].score) > score else 0
	last_earned = int(score / 10.0)
	if mode == 2: last_earned += [0, 400, 250, 150][mini(place, 3)] if place <= 3 else 50
	if mode == 1: last_earned = int(_team_score() / 10.0)
	var ev = _daily()
	if mission.is_empty() and not free_mode and map_idx == ev["map"] and variant == ev.variant and mode == ev.mode and String(save.event_day) != ev.key:
		last_earned *= 2; save.event_day = ev.key
	last_mission = _check_mission(place)
	_weekly_finish()
	save.credits = int(save.credits) + last_earned
	last_newbest = int(score) > int(save.best)
	if last_newbest: save.best = int(score)
	last_xp = _award_xp(place)
	_write_save()
	if net_on:
		_net_final()
		_report_ranked(place, 1 + remotes.size() + bots.size())
	_cloud_push()
	lbl.center.visible = false
	if touch: touch.visible = false
	for k in ["left", "right", "accel", "brake", "handbrake"]: Input.action_release(k)
	_show_results()
	_play_win_scene()

func _team_score() -> float:
	var t = score
	for b in bots: t += _bot_total(b)
	for id in remotes: t += remotes[id].score
	return t

func _touge_cmp(a: Array, c: Array) -> bool:
	if a[1] >= 0.0 and c[1] >= 0.0: return a[1] < c[1]
	if a[1] >= 0.0 or c[1] >= 0.0: return a[1] >= 0.0
	return a[2] > c[2]

func _fmt_t(t: float) -> String:
	return "%d:%04.1f" % [int(t) / 60, fmod(t, 60.0)]

func _show_results() -> void:
	if res_panel == null: _build_results()
	var rows = ""
	if mode == 2:
		var board = [["You", finish_t, prog, ""]]
		for b in bots: board.append([b.name, b.get("ft", -1.0), b.prog, "CPU"])
		for id in remotes: board.append([remotes[id].name, remotes[id].ft, remotes[id].prog, "online"])
		board.sort_custom(_touge_cmp)
		var m = maxf(1.0, float(center.size() * laps))
		rows = "TOUGE BATTLE\n\n"
		for k in board.size():
			var e = board[k]
			rows += "%d.  %s   %s   %s\n" % [k + 1, e[0], _fmt_t(e[1]) if e[1] >= 0.0 else "DNF %d%%" % int(clampf(e[2] / m, 0, 1) * 100.0), e[3]]
		rows += "\nDrift style %d" % int(score)
	else:
		var board = [["You", score, ""]]
		for b in bots: board.append([b.name, _bot_total(b), "CPU · " + b.P.tag])
		for id in remotes: board.append([remotes[id].name, remotes[id].score, "online" + ("" if remotes[id].done else " · driving")])
		board.sort_custom(func(a, c): return a[1] > c[1])
		rows = ("TANDEM · TEAM %d\n\n" % int(_team_score())) if mode == 1 else ("フィニッシュ  FINISH%s\n\n" % ("   NEW BEST!" if last_newbest else ""))
		for k in board.size():
			rows += "%d.  %s  %d   %s\n" % [k + 1, board[k][0], int(board[k][1]), board[k][2]]
	rows += "\n+%d credits" % last_earned
	if last_mission != "": rows += "\n" + last_mission
	for ln in last_story:
		var C: Dictionary = CAMP.DATA.chars.get(String(ln[0]), {"name": String(ln[0])})
		rows += "\n%s: “%s”" % [String(C.name), String(ln[1])]
	if last_xp != "": rows += "\n" + last_xp
	res_lbl.text = rows
	var client = net_on and not is_host
	res_btns.again.disabled = client; res_btns.next.disabled = client
	res_btns.again.text = "Host picks next" if client else ("Retry mission" if not mission.is_empty() else "Rematch")
	res_btns.next.text = "Career ▶" if not mission.is_empty() else "Next track ▶"
	res_btns.menu.text = "Leave room" if net_on else "Menu"
	res_hint.text = ("Next round starts in %d s" % room_left) if (net_on and room_left >= 0) else "Enter / A = again · ▶ = next · Esc = menu"
	res_panel.visible = true

func _build_results() -> void:
	res_panel = PanelContainer.new(); res_panel.add_theme_stylebox_override("panel", _sb(Color(0.08, 0.07, 0.11, 0.93), 22, Color(1, 1, 1, 0.1)))
	res_panel.set_anchors_preset(Control.PRESET_CENTER); res_panel.custom_minimum_size = Vector2(680, 0)
	res_panel.position = Vector2(-340, -300); hud.add_child(res_panel)
	var v = VBoxContainer.new(); v.add_theme_constant_override("separation", 14); res_panel.add_child(v)
	var rl = SpeedLinesBG.new(); rl.set_anchors_preset(Control.PRESET_FULL_RECT); rl.mouse_filter = Control.MOUSE_FILTER_IGNORE; rl.col = Color(1, 1, 1, 0.06); res_panel.add_child(rl)
	res_lbl = Label.new(); res_lbl.add_theme_font_size_override("font_size", 24); res_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; v.add_child(res_lbl)
	var h = HBoxContainer.new(); h.add_theme_constant_override("separation", 12); v.add_child(h)
	res_btns.again = _btn("Rematch", true); res_btns.again.pressed.connect(_rematch)
	res_btns.next = _btn("Next track ▶"); res_btns.next.pressed.connect(_next_track)
	res_btns.menu = _btn("Menu"); res_btns.menu.pressed.connect(_leave_results)
	for k in ["again", "next", "menu"]: res_btns[k].size_flags_horizontal = Control.SIZE_EXPAND_FILL; h.add_child(res_btns[k])
	res_hint = Label.new(); res_hint.add_theme_font_size_override("font_size", 20)
	res_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; res_hint.add_theme_color_override("font_color", Color("#a79fb8")); v.add_child(res_hint)

func _rematch() -> void:
	if net_on:
		if is_host: _net_start_host()
		return
	if not mission.is_empty(): _run_mission(mission.ch, mission.idx); return
	_start_race()

func _next_track() -> void:
	if net_on and not is_host: return
	if not mission.is_empty():
		mission = {}; _enter_menu(); _open_career(); return
	map_idx = (map_idx + 1) % MAPS.size()
	if mode == 2 and MAPS[map_idx].has("arena"): map_idx = 3
	save.map = map_idx; _write_save(); _load_map()
	_rematch()

func _leave_results() -> void:
	if net_on: _net_leave()
	mission = {}
	_enter_menu()

# ================================================================= camera
func _update_camera(dt: float) -> void:
	var p = car_root.global_position
	if state == S.MENU:
		var a = Time.get_ticks_msec() * 0.0003
		cam.fov = 45.0
		cam.global_position = p + Vector3(sin(a) * 8.0, 2.8, cos(a) * 8.0)
		cam.look_at(p + Vector3(0, 0.6, 0))
		cam.h_offset = -2.6
		return
	# SkidStorm-style 2.5D: fixed angle, north-up, looks ahead of the car's motion
	var spd = vel.length()
	var lead = Vector3(vel.x, 0, vel.y) * 0.35
	var h = 26.0 + spd * 0.22
	var want = p + lead + Vector3(0, h, -h * 0.42)
	cam.global_position = cam.global_position.lerp(want, clampf(dt * 4.0, 0, 1))
	cam.rotation = Vector3(deg_to_rad(-67.0), PI, 0)
	cam.fov = 45.0
	if crash_flash > 0.0:
		crash_flash -= dt
		cam.h_offset = randf_range(-0.15, 0.15) * crash_flash * 4.0
	else:
		cam.h_offset = 0.0

# ================================================================= HUD + menus
func _build_hud() -> void:
	hud = CanvasLayer.new(); add_child(hud)
	var font_big = 64; var font = 28
	for k in ["title", "score", "chain", "time", "speed", "center", "hint", "toast"]:
		var l = Label.new(); l.add_theme_font_size_override("font_size", font)
		l.add_theme_color_override("font_color", Color("#f5f1ec"))
		l.add_theme_color_override("font_outline_color", Color("#14121b")); l.add_theme_constant_override("outline_size", 10)
		hud.add_child(l); lbl[k] = l
	lbl.title.add_theme_font_size_override("font_size", font_big)
	lbl.title.add_theme_color_override("font_color", Color("#f20b36"))
	lbl.title.position = Vector2(40, 30); lbl.title.text = "REDLINE RONIN"
	lbl.score.position = Vector2(40, 30)
	lbl.chain.set_anchors_preset(Control.PRESET_CENTER_TOP); lbl.chain.position = Vector2(-160, 30)
	lbl.chain.add_theme_color_override("font_color", Color("#eb168b")); lbl.chain.add_theme_font_size_override("font_size", 40)
	lbl.time.set_anchors_preset(Control.PRESET_TOP_RIGHT); lbl.time.position = Vector2(-220, 30)
	lbl.speed.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT); lbl.speed.position = Vector2(-240, -90)
	lbl.speed.add_theme_font_size_override("font_size", 44)
	lbl.center.set_anchors_preset(Control.PRESET_CENTER); lbl.center.position = Vector2(-260, -120)
	lbl.center.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; lbl.center.custom_minimum_size = Vector2(520, 0)
	lbl.center.add_theme_font_size_override("font_size", 40)
	lbl.hint.set_anchors_preset(Control.PRESET_BOTTOM_LEFT); lbl.hint.position = Vector2(40, -70)
	lbl.hint.add_theme_font_size_override("font_size", 22)
	lbl.toast.set_anchors_preset(Control.PRESET_CENTER_TOP); lbl.toast.position = Vector2(-260, 92); lbl.toast.custom_minimum_size = Vector2(520, 0)
	lbl.toast.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; lbl.toast.add_theme_font_size_override("font_size", 26)
	_build_vignette()
	_build_touch()

var toast_t = 0.0
func _toast(t: String, c := Color("#f5f1ec")) -> void:
	lbl.toast.text = t; lbl.toast.add_theme_color_override("font_color", c); lbl.toast.modulate.a = 1.0; toast_t = 1.6

func _build_touch() -> void:
	var td = TouchDrive.new(); td.set_anchors_preset(Control.PRESET_FULL_RECT); td.mouse_filter = Control.MOUSE_FILTER_IGNORE
	td.blocked = func() -> bool: return _story_active() or (poi_panel != null and is_instance_valid(poi_panel)) or state != S.RACE
	td.auto_gas = bool(save.tgas); td.tilt = int(save.tsteer) == 1
	td.on_pause = func():
		if net_on: _net_leave()
		_enter_menu()
	td.on_reset = func(): _reset_on_track()
	hud.add_child(td); touch = td
	_touch_vis()

func _touch_vis() -> void:
	if touch: touch.visible = input_dev == "touch" and state == S.RACE

var menu: Control
var free_mode := false
var m_lbl := {}
func _sb(col: Color, r := 14, border := Color(0, 0, 0, 0)) -> StyleBoxFlat:
	var s = StyleBoxFlat.new(); s.bg_color = col; s.set_corner_radius_all(mini(r, 3))   # angular, motorsport-style
	if border.a > 0: s.set_border_width_all(2); s.border_color = border
	if col.a > 0.5 and r > 3: _comic(s)
	s.content_margin_left = 18; s.content_margin_right = 18; s.content_margin_top = 10; s.content_margin_bottom = 10
	return s

func _btn(t: String, primary := false) -> Button:
	var b = Button.new(); b.text = t; b.focus_mode = Control.FOCUS_NONE; b.custom_minimum_size = Vector2(0, 56)
	b.add_theme_font_size_override("font_size", 24)
	if f_head: b.add_theme_font_override("font", f_head)
	var base = RED if primary else Color(1, 1, 1, 0.08)
	b.add_theme_stylebox_override("normal", _sb(base))
	b.add_theme_stylebox_override("hover", _sb(base.lightened(0.15)))
	b.add_theme_stylebox_override("pressed", _sb(base.darkened(0.2)))
	b.add_theme_color_override("font_color", Color("#f5f1ec"))
	return b

func _card(title: String, sub: String, primary := false) -> Button:
	var b = Button.new(); b.focus_mode = Control.FOCUS_NONE; b.custom_minimum_size = Vector2(0, 104)
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT; b.text = title + "\n" + sub
	b.add_theme_font_size_override("font_size", 26)
	var base = Color("#eb168b") if primary else Color(0.08, 0.07, 0.11, 0.86)
	var bd = Color(0, 0, 0, 0) if primary else Color(1, 1, 1, 0.08)
	b.add_theme_stylebox_override("normal", _sb(base, 18, bd)); b.add_theme_stylebox_override("hover", _sb(base.lightened(0.08), 18, bd))
	b.add_theme_stylebox_override("pressed", _sb(base.darkened(0.15), 18, bd)); b.add_theme_stylebox_override("disabled", _sb(base, 18, bd))
	b.add_theme_color_override("font_color", Color("#f5f1ec")); b.add_theme_color_override("font_disabled_color", Color(0.96, 0.95, 0.93, 0.45))
	return b

func _cycle_variant() -> void:
	variant = (variant + 1) % VARIANTS.size(); save.variant = variant; _write_save(); _load_map(); _menu_text()

func _map(d: int) -> void:
	map_idx = (map_idx + d + MAPS.size()) % MAPS.size(); save.map = map_idx; _write_save(); _load_map(); _menu_text()
func _toggle_music() -> void:
	_music_set_on(not music_on); _menu_text()
func _toggle_q() -> void:
	gfx = (gfx + 1) % 3; save.gfx = gfx; _write_save(); _apply_quality(); _menu_text()

func _enter_menu() -> void:
	if menu == null: _build_menu()
	menu.visible = true
	state = S.MENU
	_reset_car()
	lbl.title.visible = false; lbl.score.visible = false; lbl.chain.visible = false; lbl.time.visible = false; lbl.speed.visible = false
	lbl.center.visible = false
	if res_panel: res_panel.visible = false
	if garage_open: _close_garage()
	_menu_text()
	lbl.hint.text = ""
	if intro: intro.visible = false
	_end_loaner(); _music_event("menu")
	if touch: touch.visible = false

func _start_race() -> void:
	state = S.RACE
	score = 0.0; chain = 0.0; mult = 1.0; race_t = -3.0; grace_t = 0.0
	race_len = 60.0 if VARIANTS[variant] == "Sprint" else RACE_LEN
	if not bool(save.keep_dmg): _repair()
	crash_n = 0; wall_t = 0.0; race_seed = randi() % 97
	_reset_props()
	laps = int(mission.get("laps", 2)) if not mission.is_empty() else 2
	_music_event("race"); _music_duck(-3.0)
	_ensure_owned_car()
	prog = 0.0; last_i = 0; finish_t = -1.0; best_chain = 0.0; tandem_k = 1.0
	if mode == 2 and MAPS[map_idx].has("arena"):
		map_idx = 3; _load_map()
	if not mission.is_empty():
		race_len = float(mission["len"]); bot_count = int(mission.bots)
	elif not net_on:
		bot_count = [3, 1, 3][mode]
	if garage_open: _close_garage()
	if career: career.visible = false
	_spawn_bots()
	_reset_car()
	lbl.title.visible = false; lbl.center.visible = false
	if menu: menu.visible = false
	if res_panel: res_panel.visible = false
	if net_panel: net_panel.visible = false
	_spawn_remotes()
	_show_intro()
	_minimap_start()
	_mobile_trim()
	race_assisted = false
	if bool(save.assist): _toast("DRIFT ASSIST · half XP" if not net_on else "Drift assist is off in multiplayer", MUTED)
	for k in ["score", "chain", "time", "speed"]: lbl[k].visible = true
	lbl.hint.text = _drive_hint()
	_touch_vis()

func _unhandled_input(e: InputEvent) -> void:
	if _story_active():
		if e.is_action_pressed("confirm") or e.is_action_pressed("accel"): _story_next()
		elif e.is_action_pressed("back"): _story_end()
		return
	if e.is_action_pressed("radio_next"): _radio_station(1); return
	if e.is_action_pressed("radio_prev"): _radio_station(-1); return
	if e.is_action_pressed("radio_skip"): _radio_skip(); return
	if state == S.MENU:
		if e.is_action_pressed("map_up") or e.is_action_pressed("map_down"):
			_map(1 if e.is_action_pressed("map_down") else -1); return
		if e.is_action_pressed("music"):
			_music_set_on(not music_on); _menu_text(); return
		if e.is_action_pressed("quality"):
			_toggle_q(); return
		if e.is_action_pressed("left"): _cycle(-1)
		elif e.is_action_pressed("right"): _cycle(1)
		elif e.is_action_pressed("confirm"): _start_race()
	elif state == S.RACE:
		if not poi_here.is_empty() and (e.is_action_pressed("confirm") or (e is InputEventScreenTouch and e.pressed and e.position.x > 300 and e.position.x < 900)): _poi_open(); return
		if e.is_action_pressed("reset"): _reset_on_track()
		if e.is_action_pressed("back"):
			if net_on: _net_leave()
			_enter_menu()
	elif state == S.RESULT:
		if e.is_action_pressed("confirm"): _rematch()
		elif e.is_action_pressed("back"): _leave_results()
		elif e.is_action_pressed("right"): _next_track()

func _cycle(d: int) -> void:
	car_idx = (car_idx + d + CARS.size()) % CARS.size()
	save.car = car_idx; _write_save()
	_spawn_car(); _reset_car(); _menu_text()

# ================================================================= audio
# ================================================================= soundtrack director + radio
# One authoritative music manager: two players for short crossfades, songs carry on across
# races, results and menus. Adaptive mode picks the station from context; Radio mode keeps
# the player's station; Shuffle plays everything. Data lives in scripts/music_manifest.gd.
const MUS = preload("res://scripts/music_manifest.gd")
const MUSIC_MODES := ["Adaptive", "Radio", "Shuffle"]
var m_players: Array = []
var m_cur = 0
var m_track := {}
var m_history: Array = []
var m_plays := {}
var m_want := "t2am"
var m_want_int = 2
var m_duck = 0.0
var sfx_hit: AudioStreamPlayer
var screech: AudioStreamPlayer

func _ensure_bus(nm: String) -> void:
	if AudioServer.get_bus_index(nm) != -1: return
	AudioServer.add_bus(); var i = AudioServer.bus_count - 1
	AudioServer.set_bus_name(i, nm); AudioServer.set_bus_send(i, "Master")

func _mix_levels() -> void:
	for b in [["Engines", "evol"], ["FX", "fvol"]]:
		var i = AudioServer.get_bus_index(b[0])
		if i != -1: AudioServer.set_bus_volume_db(i, linear_to_db(clampf(float(save[b[1]]), 0.0, 1.0) + 0.0001))

func _build_audio() -> void:
	for b in ["Music", "Engines", "FX"]: _ensure_bus(b)
	_mix_levels()
	if m_players.is_empty():
		for k in 2:
			var p = AudioStreamPlayer.new(); p.bus = "Music"; p.volume_db = -60.0; add_child(p)
			p.finished.connect(_on_song_end.bind(k)); m_players.append(p)
	music = m_players[0]
	sfx_hit = AudioStreamPlayer.new(); sfx_hit.bus = "FX"; add_child(sfx_hit)
	screech = AudioStreamPlayer.new(); screech.bus = "FX"; add_child(screech)
	if ResourceLoader.exists("res://sfx/tyre_screech.ogg"):
		var ss = load("res://sfx/tyre_screech.ogg")
		if "loop" in ss: ss.loop = true
		screech.stream = ss
	if ResourceLoader.exists("res://music/impact.mp3"): sfx_hit.stream = load("res://music/impact.mp3")
	engine_player = AudioStreamPlayer.new(); engine_player.bus = "Engines"; add_child(engine_player)
	var gen = AudioStreamGenerator.new(); gen.mix_rate = MIX; gen.buffer_length = 0.15
	engine_player.stream = gen; engine_player.volume_db = -13.0; engine_player.play()
	_build_bot_loop()
	_music_event("menu")

func _station(id: String) -> Dictionary:
	for s in MUS.STATIONS:
		if s.id == id: return s
	return MUS.STATIONS[0]

func _music_target_db() -> float:
	return linear_to_db(clampf(float(save.mvol), 0.0, 1.0) + 0.0001) - 7.0 + m_duck

# context → [station, intensity, important]
func _music_context(ev: String) -> Array:
	if ev == "menu" or ev == "career": return ["t2am", 2, false]
	if ev == "garage": return ["ss" if int(save.car) % 2 == 0 else "t2am", 2, false]
	if not mission.is_empty():
		return [String(mission.station), int(mission.intensity), int(mission.intensity) >= 5]
	var M: Dictionary = MAPS[map_idx]; var nm = String(M.name).to_lower(); var vn: String = VARIANTS[variant]
	var night = M.get("night", false) or vn == "Night"
	if free_mode: return ["t2am" if night else ("dg" if nm.contains("sunset") or nm.contains("dusk") else "ss"), 2, false]
	if net_on: return ["ru" if randi() % 2 == 0 else "ss", 4, false]
	if mode == 1: return ["ru", 3, false]
	if M.get("theme", "") == "rooftop": return ["ss", 3, false]
	if map_idx == 0: return ["ru", 4, false]
	if vn in ["High Speed", "Technical"]: return ["ru", 4, false]
	if M.has("pts") and night: return ["t2am", 3, false]
	if M.has("pts") and (nm.contains("sunset") or nm.contains("dusk")): return ["dg", 3, false]
	if vn == "Wet": return ["t2am", 3, false]
	return ["ru", 3, false]

func _music_event(ev: String) -> void:
	var c = _music_context(ev)
	var mm = int(save.mmode)
	var important: bool = c[2]
	if mm == 1:   # manual radio: the player's station wins unless cinematic overrides are allowed
		var own = MUS.STATIONS[clampi(int(save.mstation), 0, MUS.STATIONS.size() - 1)].id
		if important and bool(save.cine): m_want = c[0]
		else: m_want = own; important = false
	elif mm == 2: m_want = ""; important = false
	else: m_want = c[0]
	m_want_int = int(c[1])
	if not music_on: return
	if m_track.is_empty(): _play_next(); return
	# only cut in for big moments, and only if the current song doesn't already fit
	if important and (String(m_track.station) != m_want or int(m_track.intensity) < 4): _play_next()

func _pick_track() -> Dictionary:
	var pool = []
	for t in MUS.TRACKS:
		if m_want == "" or t.station == m_want: pool.append(t)
	if pool.is_empty(): pool = MUS.TRACKS.duplicate()
	var recent = m_history.slice(maxi(0, m_history.size() - mini(3, pool.size() - 1)))
	var total = 0.0; var ws = []
	for t in pool:
		var w = 0.0 if recent.has(t.id) else 1.0 / (1.0 + float(m_plays.get(t.id, 0))) * exp(-absf(float(t.intensity) - m_want_int) * 0.7)
		ws.append(w); total += w
	if total <= 0.0: return pool[randi() % pool.size()]
	var r = randf() * total
	for k in pool.size():
		r -= ws[k]
		if r <= 0.0: return pool[k]
	return pool[-1]

func _play_next(back := false) -> void:
	for tries in 4:
		var t: Dictionary
		if back and m_history.size() >= 2:
			m_history.pop_back(); var id = m_history.pop_back()
			for x in MUS.TRACKS:
				if x.id == id: t = x
		if t.is_empty(): t = _pick_track()
		if _crossfade_to(t): return
		back = false

func _crossfade_to(t: Dictionary) -> bool:
	var path = String(t.file)
	if not ResourceLoader.exists(path): push_warning("music: missing " + path); return false
	var st = load(path)
	if not (st is AudioStream) or st.get_length() < 20.0: push_warning("music: skipped " + path); return false
	if "loop" in st: st.loop = false
	var old: AudioStreamPlayer = m_players[m_cur]
	m_cur = 1 - m_cur
	var nw: AudioStreamPlayer = m_players[m_cur]
	nw.stream = st; nw.volume_db = -40.0; nw.play(); nw.stream_paused = not music_on
	music = nw
	var tw = create_tween().set_parallel(true)
	tw.tween_property(nw, "volume_db", _music_target_db(), 1.4)
	if old.playing:
		tw.tween_property(old, "volume_db", -60.0, 1.4)
		tw.chain().tween_callback(old.stop)
	m_track = t; m_history.append(String(t.id)); m_plays[t.id] = int(m_plays.get(t.id, 0)) + 1
	if m_history.size() > 30: m_history.pop_front()
	_now_playing()
	return true

func _on_song_end(k: int) -> void:
	if k == m_cur and music_on: _play_next()

func _music_duck(db: float, secs := 0.6) -> void:
	m_duck = db
	if m_players.is_empty(): return
	create_tween().tween_property(m_players[m_cur], "volume_db", _music_target_db(), secs)

func _music_volume() -> void:
	if not m_players.is_empty(): m_players[m_cur].volume_db = _music_target_db()

func _music_set_on(on: bool) -> void:
	music_on = on; save.music = on; _write_save()
	for p in m_players: p.stream_paused = not on
	if on and (m_track.is_empty() or not m_players[m_cur].playing): _play_next()

func _notification(what: int) -> void:
	if m_players.is_empty(): return
	if what == NOTIFICATION_APPLICATION_PAUSED or (what == NOTIFICATION_APPLICATION_FOCUS_OUT and OS.has_feature("mobile")):
		for p in m_players: p.stream_paused = true
	elif what == NOTIFICATION_APPLICATION_RESUMED or what == NOTIFICATION_APPLICATION_FOCUS_IN:
		for p in m_players: p.stream_paused = not music_on
		if music_on and not m_players[m_cur].playing: _play_next()

# ---- player controls
func _radio_station(d: int) -> void:
	var n = MUS.STATIONS.size()
	var cur = clampi(int(save.mstation), 0, n - 1)
	if int(save.mmode) == 1: cur = (cur + d + n) % n
	else:
		for i in n:
			if MUS.STATIONS[i].id == String(m_track.get("station", "t2am")): cur = (i + d + n) % n
	save.mstation = cur; save.mmode = 1; _write_save()    # choosing a station = manual radio
	m_want = MUS.STATIONS[cur].id; m_want_int = 3; _play_next(); _menu_text()

func _radio_skip(back := false) -> void:
	_play_next(back)

func _cycle_music_mode() -> void:
	save.mmode = (int(save.mmode) + 1) % MUSIC_MODES.size(); _write_save()
	_music_event("race" if state == S.RACE else "menu"); _menu_text()
	_toast("Music: " + MUSIC_MODES[int(save.mmode)])

# ---- radio widget + now-playing
var radio: PanelContainer
var r_lbl := {}
var radio_t = 0.0
func _build_radio() -> void:
	radio = PanelContainer.new(); var s = StyleBoxFlat.new(); s.bg_color = Color(INK, 0.82); s.border_width_left = 4
	s.content_margin_left = 8; s.content_margin_right = 8; s.content_margin_top = 6; s.content_margin_bottom = 6
	radio.add_theme_stylebox_override("panel", s); r_lbl.style = s; hud.add_child(radio)
	var h = HBoxContainer.new(); h.add_theme_constant_override("separation", 8); radio.add_child(h)
	var badge = PanelContainer.new(); var bs = StyleBoxFlat.new(); bs.set_corner_radius_all(3); bs.border_width_bottom = 3
	badge.add_theme_stylebox_override("panel", bs); badge.custom_minimum_size = Vector2(62, 46); r_lbl.bstyle = bs; h.add_child(badge)
	var fq = _head("86.0", 18); fq.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; fq.vertical_alignment = VERTICAL_ALIGNMENT_CENTER; badge.add_child(fq); r_lbl.freq = fq
	var v = VBoxContainer.new(); v.custom_minimum_size = Vector2(230, 0); v.add_theme_constant_override("separation", 0); h.add_child(v)
	var nm = _head("TOKYO 2AM", 18); v.add_child(nm); r_lbl.name = nm
	var tr = Label.new(); tr.add_theme_font_size_override("font_size", 14); tr.clip_text = true; tr.custom_minimum_size = Vector2(230, 0); v.add_child(tr); r_lbl.track = tr
	for d in [["◀", func(): _radio_station(-1)], ["▶", func(): _radio_station(1)], ["»", func(): _radio_skip()]]:
		var b = _menu_item(d[0]); b.custom_minimum_size = Vector2(34, 40); b.add_theme_font_size_override("font_size", 18); b.pressed.connect(d[1]); h.add_child(b)
	_radio_place()

func _radio_place() -> void:
	if radio == null: return
	if state == S.RACE:
		radio.set_anchors_preset(Control.PRESET_TOP_LEFT); radio.position = Vector2(34, 84)
	else:
		radio.set_anchors_preset(Control.PRESET_BOTTOM_LEFT); radio.position = Vector2(424, -92)

func _now_playing() -> void:
	if radio == null and hud: _build_radio()
	if radio == null: return
	var st = _station(String(m_track.get("station", "t2am")))
	r_lbl.freq.text = String(st.freq); r_lbl.name.text = String(st.name); r_lbl.name.add_theme_color_override("font_color", Color(st.col))
	r_lbl.track.text = "%s — %s" % [m_track.get("title", ""), m_track.get("artist", "")]
	r_lbl.style.border_color = Color(st.col); r_lbl.bstyle.bg_color = Color(st.col2); r_lbl.bstyle.border_color = Color(st.col)
	radio.modulate.a = 1.0; radio_t = 4.0

func _radio_tick(dt: float) -> void:
	if radio == null: return
	_radio_place()
	radio.visible = not _story_active()
	if radio_t > 0.0: radio_t -= dt
	elif state == S.RACE: radio.modulate.a = lerpf(radio.modulate.a, 0.55, dt * 2.0)
	else: radio.modulate.a = lerpf(radio.modulate.a, 0.9, dt * 2.0)

# ---- credits
var credits_panel: PanelContainer
func _toggle_credits() -> void:
	if credits_panel == null:
		credits_panel = PanelContainer.new(); var s = StyleBoxFlat.new(); s.bg_color = Color(INK, 0.96); s.border_width_top = 3; s.border_color = RED
		s.content_margin_left = 22; s.content_margin_right = 22; s.content_margin_top = 16; s.content_margin_bottom = 16
		credits_panel.add_theme_stylebox_override("panel", _comic(s)); credits_panel.set_anchors_preset(Control.PRESET_CENTER)
		credits_panel.custom_minimum_size = Vector2(760, 0); credits_panel.position = Vector2(-380, -270); hud.add_child(credits_panel)
		var v = VBoxContainer.new(); credits_panel.add_child(v)
		v.add_child(_head("CREDITS", 28, RED))
		var l = Label.new(); l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; l.add_theme_font_size_override("font_size", 15); v.add_child(l)
		var by = {}
		for t in MUS.TRACKS:
			if not by.has(t.artist): by[t.artist] = []
			by[t.artist].append(t.title)
		var txt = "MUSIC\n"
		for a in by: txt += "%s: %s\n" % [a, ", ".join(by[a])]
		txt += "Music by YannZ – https://yannz41.itch.io · Spotify: open.spotify.com/intl-it/artist/76CUcHd0t0XViSm9YBbHBw\nTanner Helland tracks: CC BY 4.0\n\n"
		txt += "ART & MODELS\nScitizia Frota / Props 64 by kayquer (CC0) · KayKit Forest Nature & Resource Bits by Kay Lousberg (CC0) · Kenney Particle Pack (CC0)\n"
		l.text = txt
		var b = _menu_item("CLOSE"); b.pressed.connect(_toggle_credits); v.add_child(b)
		credits_panel.visible = false
	credits_panel.visible = not credits_panel.visible

# ---- engine profiles: the same synth, different cylinder count, rev range, gearing, turbo
const MIX := 22050
const ENGINES := {
	"kei": {"res": 560.0, "mid": 0.8, "bass": 0.5, "cyl": 3, "idle": 1150.0, "red": 8800.0, "gears": [3.7, 2.3, 1.55, 1.15, 0.9], "tone": 0.55, "grit": 0.35, "turbo": false, "db": -14.0},
	"na4": {"res": 430.0, "mid": 1.0, "bass": 0.75, "cyl": 4, "idle": 950.0, "red": 7800.0, "gears": [3.4, 2.05, 1.45, 1.1, 0.86], "tone": 0.45, "grit": 0.2, "turbo": false, "db": -13.0},
	"na4hi": {"res": 500.0, "mid": 0.95, "bass": 0.65, "cyl": 4, "idle": 1000.0, "red": 8600.0, "gears": [3.5, 2.2, 1.6, 1.25, 1.0], "tone": 0.5, "grit": 0.15, "turbo": false, "db": -13.0},
	"v6": {"res": 300.0, "mid": 1.1, "bass": 1.0, "cyl": 6, "idle": 800.0, "red": 7000.0, "gears": [3.2, 1.95, 1.35, 1.02, 0.8], "tone": 0.35, "grit": 0.3, "turbo": false, "db": -12.0},
	"turbo4": {"res": 380.0, "mid": 1.0, "bass": 0.85, "cyl": 4, "idle": 900.0, "red": 7200.0, "gears": [3.3, 1.95, 1.35, 1.02, 0.8], "tone": 0.38, "grit": 0.25, "turbo": true, "db": -12.5},
	"turbo6": {"res": 330.0, "mid": 1.05, "bass": 0.95, "cyl": 6, "idle": 850.0, "red": 7400.0, "gears": [3.2, 1.9, 1.32, 1.0, 0.78, 0.64], "tone": 0.3, "grit": 0.2, "turbo": true, "db": -12.0},
}
var eprof: Dictionary = ENGINES.na4
var eng := {"pop": 0.0, "rpm": 900.0, "gear": 0, "boost": 0.0, "bov": 0.0, "shift": 0.0, "squeal": 0.0, "thud": 0.0, "load": 0.0, "lim": 0.0, "lim_t": 0.0, "thr": 0.0}
var _sq1 = 0.0; var _sq2 = 0.0
var _r1 = 0.0; var _r2 = 0.0; var _phc = 0.0; var _popv = 0.0; var _sub = 0.0
var _ph = 0.0; var _ph2 = 0.0; var _ph3 = 0.0; var _lp = 0.0; var _lpn = 0.0; var _th = 0.0

func _engine_for(c: Array) -> String:
	var id = String(c[0])
	if id in ["haijin", "kurogane", "yamabiko"]: return "kei"
	if id in ["roadstar", "alpo", "saru", "tsubame"]: return "na4hi"
	if String(c[1]).contains("V6"): return "v6"
	if c[7] == "AWD" or float(c[4]) >= 55.0: return "turbo6"
	if float(c[3]) >= 17.0: return "turbo4"
	return "na4"

func _audio_update(dt: float, vf: float, top: float, accel_in: float, slip: float, sliding: bool, speed: float) -> void:
	var P = eprof; var gears: Array = P.gears
	var red: float = P.red; var idle: float = P.idle
	var v = absf(vf)
	# gear selection with hysteresis
	var g: int = clampi(int(eng.gear), 0, gears.size() - 1)
	var rpm_in = func(gi: int) -> float: return idle * 0.55 + v / maxf(top, 1.0) * red * 1.02 * float(gears[gi]) / float(gears[-1])
	if rpm_in.call(g) > red * 0.96 and g < gears.size() - 1: g += 1; eng.shift = 0.14
	elif g > 0 and rpm_in.call(g - 1) < red * 0.72: g -= 1; eng.shift = 0.1
	eng.gear = g
	var target = maxf(idle, rpm_in.call(g))
	if v < 3.0: target = idle + accel_in * (red - idle) * 0.65       # free rev at standstill
	if sliding and accel_in > 0.2: target += absf(sin(slip)) * accel_in * 2200.0   # wheelspin flare
	if eng.shift > 0.0: eng.shift -= dt; target *= 0.82
	target = minf(target, red)
	eng.rpm = lerpf(eng.rpm, target, clampf(dt * (10.0 if target > eng.rpm else 5.0), 0, 1))
	# rev limiter bounce
	eng.lim_t -= dt
	if eng.rpm > red * 0.985 and accel_in > 0.5:
		if eng.lim_t <= 0.0: eng.lim = 1.0 - eng.lim; eng.lim_t = 0.045
	else: eng.lim = 0.0
	eng.thr = lerpf(eng.thr, accel_in, clampf(dt * 8.0, 0, 1))
	eng.load = lerpf(eng.load, clampf(accel_in * (1.0 if eng.shift <= 0.0 else 0.2), 0.0, 1.0), clampf(dt * 6.0, 0, 1))
	if eng.thr > 0.6 and accel_in < 0.1 and eng.rpm > red * 0.55: eng.pop = 0.7    # lift-off at high revs: overrun crackle
	eng.pop = maxf(0.0, float(eng.pop) - dt)
	if P.turbo:
		var want = accel_in * clampf((eng.rpm - idle) / (red * 0.6), 0.0, 1.0)
		if accel_in < 0.2 and eng.boost > 0.55: eng.bov = 1.0
		eng.boost = move_toward(eng.boost, want, dt * (1.2 if want > eng.boost else 4.0))
	eng.bov = maxf(0.0, eng.bov - dt * 3.0)
	var sq = clampf((absf(slip) - 0.14) * 2.4, 0.0, 1.0) * clampf((speed - 4.0) / 10.0, 0.0, 1.0)
	if Input.is_action_pressed("handbrake") and speed > 5.0: sq = maxf(sq, 0.6)
	eng.squeal = lerpf(eng.squeal, sq if state == S.RACE else 0.0, clampf(dt * 7.0, 0, 1))
	if screech:
		var q = float(eng.squeal)
		if q > 0.04 and not screech.playing: screech.play(randf() * 2.5)
		elif q <= 0.02 and screech.playing: screech.stop()
		screech.volume_db = lerpf(-30.0, -7.0, sqrt(clampf(q, 0.0, 1.0)))
		screech.pitch_scale = 0.9 + clampf(speed / 40.0, 0.0, 1.0) * 0.18 + q * 0.08
	engine_player.volume_db = float(P.db)
	for b in bots:
		if b.has("snd") and is_instance_valid(b.snd):
			b.snd.pitch_scale = clampf(0.55 + absf(b.v) / 30.0 * 1.25 + absf(b.drift) * 0.3, 0.5, 2.2)
			b.snd.volume_db = -8.0 if state == S.RACE else -40.0

func _hit_sound(into: float) -> void:
	eng.thud = clampf(into / 12.0, 0.2, 1.0)
	if sfx_hit and sfx_hit.stream and into > HIT_LIGHT:
		sfx_hit.pitch_scale = randf_range(0.85, 1.1); sfx_hit.volume_db = lerpf(-12.0, -2.0, clampf((into - HIT_LIGHT) / 8.0, 0, 1)); sfx_hit.play()

func _fill_engine() -> void:
	if engine_player == null or not engine_player.playing: return
	var pb = engine_player.get_stream_playback() as AudioStreamGeneratorPlayback
	if pb == null: return
	var P = eprof
	var fire = eng.rpm / 60.0 * float(P.cyl) * 0.5          # firing frequency
	var crank = eng.rpm / 60.0
	var rn = clampf(eng.rpm / float(P.red), 0.0, 1.0)
	var tone: float = P.tone; var grit: float = P.grit
	var ld: float = eng.load; var amp = (0.0 if eng.lim > 0.5 else 1.0) * (0.5 + ld * 0.5)
	var cut = 0.04 + ld * 0.2 + rn * 0.16                   # off-throttle = muffled; on load it opens up
	var w0 = TAU * float(P.res) * (0.85 + rn * 0.4) / MIX   # exhaust resonance rises a little with revs
	var rr = 0.972; var a1 = 2.0 * rr * cos(w0); var a2 = rr * rr
	var mid: float = float(P.mid) * (0.7 + ld * 0.5); var bass: float = float(P.bass) * (1.0 - rn * 0.45) * (0.75 + ld * 0.5)
	var drive = 1.1 + ld * 0.6
	var boost: float = eng.boost; var bov: float = eng.bov; var sq: float = eng.squeal
	var whistle = 1800.0 + boost * 900.0
	var thud: float = eng.thud; var popping = float(eng.pop) > 0.0
	var n = pb.get_frames_available()
	for i in n:
		_ph = fmod(_ph + fire / MIX, 1.0)
		_phc = fmod(_phc + crank / MIX, 1.0)
		_ph2 = fmod(_ph2 + whistle / MIX, 1.0)
		_th += 1.0 / MIX
		var saw = _ph * 2.0 - 1.0
		var pulse = 1.0 if _ph < 0.32 else -0.45
		var nz = randf() * 2.0 - 1.0
		var lump = 1.0 + sin(_phc * TAU) * 0.22 * (1.0 - rn)           # uneven firing at low revs = rumble
		var s = (saw * tone + pulse * (1.0 - tone) + nz * grit * 0.5) * amp * lump
		_lp += (s - _lp) * cut
		var y = s * 0.004 + a1 * _r1 - a2 * _r2; _r2 = _r1; _r1 = y      # midtone body (2-pole resonator)
		_sub += (sin(_ph * PI) * 2.0 - 1.0 - _sub) * 0.02                # sub-octave, smoothed
		var o = _lp * 0.45 + y * mid + (_sub * 0.5 + sin(_phc * TAU) * 0.22) * bass * amp
		if boost > 0.05: o += sin(_ph2 * TAU) * boost * 0.006            # turbo: a hint of spool, not a whistle
		if bov > 0.0:
			_lpn += (nz - _lpn) * 0.06                                        # soft, low "pssh"
			o += _lpn * bov * 0.35
		if thud > 0.01:
			o += nz * thud * 0.35; thud *= 0.9993
		o = tanh(o * drive) * 0.75
		pb.push_frame(Vector2(o, o))
	eng.thud = thud

# CPU cars: one shared, seamless synthesized engine loop played through 3D players
var bot_loop: AudioStreamWAV
func _build_bot_loop() -> void:
	var cycle = 210            # 22050 / 210 = 105 Hz, an exact number of cycles in the loop
	var frames = cycle * 60
	var data = PackedByteArray(); data.resize(frames * 2)
	var lp = 0.0
	for i in frames:
		var ph = float(i % cycle) / cycle
		var s = (ph * 2.0 - 1.0) * 0.5 + (0.6 if ph < 0.3 else -0.3) * 0.5
		lp += (s - lp) * 0.25
		data.encode_s16(i * 2, int(clampf(lp * 0.6, -1, 1) * 32767.0))
	bot_loop = AudioStreamWAV.new(); bot_loop.format = AudioStreamWAV.FORMAT_16_BITS; bot_loop.mix_rate = MIX
	bot_loop.loop_mode = AudioStreamWAV.LOOP_FORWARD; bot_loop.loop_begin = 0; bot_loop.loop_end = frames; bot_loop.data = data

func _attach_engine_3d(n: Node3D) -> AudioStreamPlayer3D:
	var a = AudioStreamPlayer3D.new(); a.stream = bot_loop; a.bus = "Engines"; a.unit_size = 9.0; a.max_distance = 90.0
	a.attenuation_model = AudioStreamPlayer3D.ATTENUATION_INVERSE_DISTANCE; a.volume_db = -8.0; a.autoplay = true
	n.add_child(a)
	return a

# ================================================================= loop
func _process(dt: float) -> void:
	dt = minf(dt, 1.0 / 30.0)
	_pad_focus_tick(dt)
	_dyn_res_tick(dt)
	_step_car(dt)
	_step_bots(dt)
	_step_props(dt)
	_update_camera(dt)
	_fill_engine()
	if rain:
		rain.emitting = VARIANTS[variant] == "Wet"
		rain.global_position = car_root.global_position + Vector3(0, 16, 0)
	if state == S.RACE:
		lbl.score.text = "SCORE %d" % int(score)
		var ct = ("+%d  x%.1f" % [int(chain), mult]) if chain > 0.0 else ""
		if mode == 1 and chain > 0.0 and tandem_k > 1.0: ct += "   TANDEM x%.1f" % tandem_k
		lbl.chain.text = ct
		if mode == 2:
			var m = maxi(1, center.size())
			lbl.time.text = "LAP %d/%d  P%d/%d" % [mini(laps, int(maxf(0.0, prog) / m) + 1), laps, _place_of(prog, finish_t), 1 + bots.size() + remotes.size()]
		elif mode == 1:
			lbl.score.text = "TEAM %d" % int(_team_score())
			lbl.time.text = "%02d" % int(clampf(race_len - race_t, 0.0, race_len))
		else:
			lbl.time.text = "FREE" if free_mode else "%02d" % int(clampf(race_len - race_t, 0.0, race_len))
		lbl.speed.text = "%d km/h" % int(vel.length() * 3.6)
		if intro and intro.visible:
			i_lbl.bar.value = 3.0 + minf(race_t, 0.0)
			if race_t >= 0.0: intro.visible = false; _music_duck(0.0, 1.5)
		if race_t < 0.0:
			lbl.center.visible = true; lbl.center.text = str(int(ceil(-race_t)))
		elif race_t < 0.8:
			lbl.center.visible = true; lbl.center.text = "GO!"
		else:
			lbl.center.visible = false
	if toast_t > 0.0:
		toast_t -= dt; lbl.toast.modulate.a = clampf(toast_t / 0.4, 0.0, 1.0)
	_net_process(dt)
	_radio_tick(dt)
	_poi_tick()
	_world_clock(dt)
	_probe_tick(dt)
	_pickups_tick(dt)
	if Engine.get_process_frames() % 30 == 0: _ambience()
	if state == S.RACE: _minimap_tick(dt)
	elif minimap: minimap.visible = false

# ================================================================= save
# ---- save data: validated on load, written atomically with a backup copy
func _load_save() -> void:
	for p in ["user://save.json", "user://save.bak", "user://save.tmp"]:
		if not FileAccess.file_exists(p): continue
		var d = JSON.parse_string(FileAccess.get_file_as_string(p))
		if d is Dictionary:
			for k in save.keys():
				if not d.has(k): continue
				var num = typeof(d[k]) in [TYPE_INT, TYPE_FLOAT] and typeof(save[k]) in [TYPE_INT, TYPE_FLOAT]
				if num or typeof(d[k]) == typeof(save[k]): save[k] = d[k]
			save.best = maxi(0, int(save.best)); save.credits = maxi(0, int(save.credits))
			if p != "user://save.json": push_warning("save.json unreadable, restored from " + p)
			return

func _write_save() -> void:
	var f = FileAccess.open("user://save.tmp", FileAccess.WRITE)
	if f == null: return
	f.store_string(JSON.stringify(save)); f.close()
	var d = DirAccess.open("user://")
	if d == null: return
	if d.file_exists("save.json"):
		d.remove("save.bak"); d.rename("save.json", "save.bak")
	d.rename("save.tmp", "save.json")


# ================================================================= online
# Two transports, one message format:
#  * "relay": WebSocket to server/relay.js (matchmaking, room codes, works over the internet)
#  * "lan":   direct ENet host/join on the same Wi-Fi (no server needed)
# Every game message is a Dictionary {"t": "g_...", ...}. Remote cars are real players only;
# CPU cars are always labelled CPU.
const NET_PORT := 7777
const NET_MAX := 5
const GRID := 5
var net_on := false
var net_kind := ""
var is_host := false
var my_id := 1
var host_id := 1
var remotes := {}             # id -> {name, car, node, p, y, score, done, prog, ft}
var lobby_t := -1.0
var join_t := -1.0
var net_send_t := 0.0
var net_panel: Control
var n_lbl := {}
var ws: WebSocketPeer
var ws_open := false
var ws_pending := {}
var room_code := ""
var room_left := -1

func _net_init() -> void:
	multiplayer.peer_connected.connect(_on_peer_conn)
	multiplayer.peer_disconnected.connect(func(id): _drop_remote(id, 1))
	multiplayer.connected_to_server.connect(func(): join_t = -1.0; my_id = multiplayer.get_unique_id(); _net_status("Connected. Waiting for the host to start…"))
	multiplayer.connection_failed.connect(func(): _net_leave(); _net_status("Could not reach that room. Same Wi-Fi? Code typed right?"))
	multiplayer.server_disconnected.connect(_on_host_gone)

# ---- sending / receiving
func _net_send(d: Dictionary, reliable := true) -> void:
	if net_kind == "lan":
		if reliable: rpc("_enet_rel", d)
		else: rpc("_enet_unrel", d)
	elif net_kind == "relay" and ws and ws.get_ready_state() == WebSocketPeer.STATE_OPEN:
		ws.send_text(JSON.stringify(d))

@rpc("any_peer", "reliable")
func _enet_rel(d: Dictionary) -> void:
	_on_game_msg(multiplayer.get_remote_sender_id(), d)

@rpc("any_peer", "unreliable_ordered")
func _enet_unrel(d: Dictionary) -> void:
	_on_game_msg(multiplayer.get_remote_sender_id(), d)

func _new_remote(nm: String, c: int) -> Dictionary:
	return {"name": nm.left(16), "car": clampi(c, 0, CARS.size() - 1), "node": null, "p": Vector2.ZERO, "y": 0.0, "score": 0.0, "done": false, "prog": 0.0, "ft": -1.0}

func _on_game_msg(from: int, d: Dictionary) -> void:
	var t = String(d.get("t", ""))
	if t == "g_hello":
		remotes[from] = _new_remote(String(d.get("name", "Driver")), int(d.get("car", 0))); _net_lobby_text()
	elif t == "g_begin":
		if from == host_id: _net_begin(d)
	elif t == "g_state":
		if not remotes.has(from): return
		var r = remotes[from]; var p = d.get("p", [0, 0])
		if p is Array and p.size() == 2: r.p = Vector2(float(p[0]), float(p[1]))
		r.y = float(d.get("y", 0.0)); r.prog = float(d.get("pr", 0.0)); r.dm = int(d.get("dm", 0))
		if r.dm > 45 and is_instance_valid(r.node) and not r.node.has_meta("smk"):
			var sm = _make_smoke(); sm.amount = 12; sm.position = Vector3(0, 0.8, 1.5); sm.emitting = true; r.node.add_child(sm); r.node.set_meta("smk", true)
		if not r.done: r.score = float(d.get("sc", 0.0))
		var bs = d.get("bs", [])
		if from == host_id and not is_host and bs is Array:
			for k in mini(bs.size(), bots.size()):
				var e = bs[k]
				if e is Array and e.size() >= 7:
					var b = bots[k]
					b.tx = Vector2(float(e[0]), float(e[1])); b.th = float(e[2]); b.v = float(e[3])
					b.score = float(e[4]); b.mis = float(e[5]); b.prog = float(e[6]); b.chain = 0.0
	elif t == "g_final":
		if remotes.has(from):
			var r = remotes[from]; r.score = float(d.get("sc", 0.0)); r.ft = float(d.get("ft", -1.0)); r.prog = float(d.get("pr", r.prog)); r.done = true
		if state == S.RESULT: _show_results()

# ---- relay (internet) ----------------------------------------------------
func _relay_connect(action: Dictionary) -> void:
	_net_leave()
	var url = String(save.relay).strip_edges()
	if url == "": _net_status("Set the server address first (see README → Online)."); return
	ws = WebSocketPeer.new()
	var err = ws.connect_to_url(url)
	if err != OK: ws = null; _net_status("Could not open %s (error %d)." % [url, err]); return
	net_on = true; net_kind = "relay"; is_host = false; ws_open = false; ws_pending = action; join_t = 0.0
	_net_status("Connecting to the server… (a sleeping free server can take up to a minute to wake)")
	_net_buttons()

func _relay_msg(m: Dictionary) -> void:
	var t = String(m.get("t", ""))
	if t == "welcome":
		join_t = -1.0; my_id = int(m.id)
		ws.send_text(JSON.stringify({"t": "hello", "name": String(save.name), "car": car_idx}))
		if not ws_pending.is_empty(): ws.send_text(JSON.stringify(ws_pending))
	elif t == "lobby":
		mode = maxi(0, MODES.find(String(m.get("mode", ""))))
		room_code = String(m.code); host_id = int(m.host); is_host = host_id == my_id; room_left = int(m.get("left", -1))
		var seen = {}
		for pl in m.players:
			var id = int(pl.id); seen[id] = true
			if id != my_id and not remotes.has(id): remotes[id] = _new_remote(String(pl.name), int(pl.car))
		for id in remotes.keys():
			if not seen.has(id): _drop_remote(id, host_id)
		_net_lobby_text()
		if state == S.RESULT: _show_results()
	elif t == "peer_left":
		_drop_remote(int(m.id), int(m.host))
	elif t == "go":
		if is_host and state != S.RACE: _net_start_host()
	elif t == "err":
		_net_status(String(m.get("msg", "Server error")))
	elif t.begins_with("g_"):
		_on_game_msg(int(m.get("from", 0)), m)

func _drop_remote(id: int, new_host: int) -> void:
	if remotes.has(id):
		_toast("%s left the room" % remotes[id].name, Color("#ffb347"))
		if is_instance_valid(remotes[id].node): remotes[id].node.queue_free()
		remotes.erase(id)
	if net_kind == "relay":
		var was = is_host
		host_id = new_host; is_host = host_id == my_id
		if is_host and not was: _toast("You are now the room host", Color("#eb168b"))
	_net_lobby_text()
	if state == S.RESULT: _show_results()

# ---- LAN (ENet) -------------------------------------------------------------
func _lan_ip() -> String:
	for a in IP.get_local_addresses():
		if a.count(".") == 3 and not a.begins_with("127.") and not a.begins_with("169.254."): return a
	return "127.0.0.1"

func _ip_to_code(ip: String) -> String:
	var n = 0
	for part in ip.split("."): n = n * 256 + int(part)
	var abc = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"; var out = ""
	while n > 0:
		out = abc[n % 36] + out; n /= 36
	return out

func _code_to_ip(code: String) -> String:
	code = code.strip_edges().to_upper().replace("-", "").replace(" ", "")
	if code.count(".") == 3: return code
	if code.length() < 6 or code.length() > 7: return ""
	var abc = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"; var n = 0
	for ch in code:
		var v = abc.find(ch)
		if v < 0: return ""
		n = n * 36 + v
	if n > 0xFFFFFFFF: return ""
	return "%d.%d.%d.%d" % [(n >> 24) & 255, (n >> 16) & 255, (n >> 8) & 255, n & 255]

func _lan_host() -> void:
	_net_leave()
	var p = ClassDB.instantiate("ENetMultiplayerPeer") if ClassDB.class_exists("ENetMultiplayerPeer") else null
	if p == null: _net_status("Same-Wi-Fi hosting isn't available in the browser. Use Quick match online."); return
	var err = p.create_server(NET_PORT, NET_MAX)
	if err != OK: _net_status("Could not open a room (port %d in use?). Error %d" % [NET_PORT, err]); return
	multiplayer.multiplayer_peer = p; net_on = true; net_kind = "lan"; is_host = true; my_id = 1; host_id = 1; lobby_t = 0.0
	room_code = _ip_to_code(_lan_ip())
	_net_lobby_text()

func _lan_join(ip: String) -> void:
	_net_leave()
	var p = ClassDB.instantiate("ENetMultiplayerPeer") if ClassDB.class_exists("ENetMultiplayerPeer") else null
	if p == null: _net_status("Same-Wi-Fi hosting isn't available in the browser. Use Quick match online."); return
	var err = p.create_client(ip, NET_PORT)
	if err != OK: _net_status("Could not start connecting (error %d)." % err); return
	multiplayer.multiplayer_peer = p; net_on = true; net_kind = "lan"; is_host = false; host_id = 1; join_t = 0.0
	_net_buttons(); _net_status("Connecting to %s…" % ip)

func _on_peer_conn(id: int) -> void:
	rpc_id(id, "_enet_rel", {"t": "g_hello", "name": String(save.name), "car": car_idx})

func _on_host_gone() -> void:
	var racing = state == S.RACE
	_net_leave()
	_toast("Host left · continuing offline" if racing else "Host closed the room", Color("#ffb347"))
	if state == S.RESULT: _show_results()

func _join_any(txt: String) -> void:
	var c = txt.strip_edges().to_upper()
	if c.length() == 4: _relay_connect({"t": "join", "code": c}); return
	var ip = _code_to_ip(c)
	if ip == "": _net_status("Room codes are 4 letters (online) or 6–7 characters (same Wi-Fi)."); return
	_lan_join(ip)

func _net_leave() -> void:
	if ws:
		if ws.get_ready_state() == WebSocketPeer.STATE_OPEN: ws.send_text(JSON.stringify({"t": "leave"}))
		ws.close(); ws = null
	ws_open = false
	if multiplayer.multiplayer_peer and not (multiplayer.multiplayer_peer is OfflineMultiplayerPeer):
		multiplayer.multiplayer_peer.close()
	multiplayer.multiplayer_peer = OfflineMultiplayerPeer.new()
	net_on = false; net_kind = ""; is_host = false; lobby_t = -1.0; join_t = -1.0; room_code = ""; room_left = -1
	for id in remotes:
		if is_instance_valid(remotes[id].node): remotes[id].node.queue_free()
	remotes.clear()
	_net_lobby_text()

# ---- panel ------------------------------------------------------------------
func _open_net() -> void:
	if net_panel == null: _build_net_panel()
	net_panel.visible = true; _net_lobby_text()

func _build_net_panel() -> void:
	net_panel = PanelContainer.new(); net_panel.add_theme_stylebox_override("panel", _sb(Color(0.08, 0.07, 0.11, 0.96), 22, Color(1, 1, 1, 0.1)))
	net_panel.set_anchors_preset(Control.PRESET_CENTER); net_panel.custom_minimum_size = Vector2(720, 0); net_panel.position = Vector2(-360, -330)
	hud.add_child(net_panel)
	var v = VBoxContainer.new(); v.add_theme_constant_override("separation", 10); net_panel.add_child(v)
	var t = Label.new(); t.text = "ONLINE"; t.add_theme_font_size_override("font_size", 34); t.add_theme_color_override("font_color", Color("#eb168b")); v.add_child(t)
	var st = Label.new(); st.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; st.add_theme_font_size_override("font_size", 22); st.custom_minimum_size = Vector2(660, 110); v.add_child(st); n_lbl.status = st
	var np = _make_preview(Vector2(660, 72)); v.add_child(np); n_lbl.prev = np
	var qb = _btn("Quick match online", true); qb.pressed.connect(func(): _relay_connect({"t": "quick", "mode": MODES[mode]})); v.add_child(qb); n_lbl.quick = qb
	var cb = _btn("Create private room"); cb.pressed.connect(func(): _relay_connect({"t": "create", "mode": MODES[mode]})); v.add_child(cb); n_lbl.create = cb
	var jh = HBoxContainer.new(); jh.add_theme_constant_override("separation", 10); v.add_child(jh)
	var le = LineEdit.new(); le.placeholder_text = "Room code"; le.add_theme_font_size_override("font_size", 26); le.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	le.custom_minimum_size = Vector2(0, 64); jh.add_child(le); n_lbl.code = le
	var jb = _btn("Join"); jb.custom_minimum_size = Vector2(150, 64); jb.pressed.connect(func(): _join_any(n_lbl.code.text)); jh.add_child(jb); n_lbl.join = jb
	var lb = _btn("Host on this Wi-Fi (no server)"); lb.pressed.connect(_lan_host); v.add_child(lb); n_lbl.lan = lb
	if OS.has_feature("web"): lb.visible = false      # browsers can't open UDP ports: web players use the online server (cross-play with the APK)
	if OS.has_feature("web"): lb.visible = false
	var sb = _btn("Start now"); sb.pressed.connect(_net_start_host); v.add_child(sb); n_lbl.start = sb
	var xb = _btn("Leave / close"); xb.pressed.connect(func(): _net_leave(); net_panel.visible = false; _menu_text()); v.add_child(xb)
	var sh = HBoxContainer.new(); v.add_child(sh)
	var sl = Label.new(); sl.text = "Server "; sl.add_theme_font_size_override("font_size", 18); sl.add_theme_color_override("font_color", Color("#a79fb8")); sh.add_child(sl)
	var se = LineEdit.new(); se.text = String(save.relay); se.add_theme_font_size_override("font_size", 18); se.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	se.text_submitted.connect(func(x): save.relay = x.strip_edges(); _write_save(); _toast("Server saved"))
	se.focus_exited.connect(func(): save.relay = se.text.strip_edges(); _write_save())
	sh.add_child(se)

func _net_buttons() -> void:
	if net_panel == null: return
	for k in ["quick", "create", "join", "lan"]: n_lbl[k].disabled = net_on
	n_lbl.start.visible = net_on and is_host

func _net_status(t: String) -> void:
	if net_panel == null: _build_net_panel()
	n_lbl.status.text = t

func _ladder_text() -> String:
	var t = ("\n\nYOU: %s · %d" % [_rank_name(int(profile.get("rating", 1000))), int(profile.get("rating", 1000))]) if sb_uid != "" else ""
	if not ladder.is_empty():
		t += "\nLADDER: "
		for k in mini(5, ladder.size()): t += "%d. %s %d  " % [k + 1, ladder[k].name, int(ladder[k].rating)]
	return t

func _net_lobby_text() -> void:
	if net_panel == null: return
	n_lbl.prev.set_route(_route_data(map_idx, variant, mode))
	_net_buttons()
	if not net_on:
		_net_status("Mode: %s.  Quick match finds other players on the server; CPU cars fill the grid if nobody else is around.\nPrivate room: share the 4-letter code.  Same Wi-Fi: host without a server." % MODES[mode] + _ladder_text())
		return
	if net_kind == "relay" and room_code == "": return
	var names = [String(save.name) + " (you)"]
	for id in remotes: names.append(remotes[id].name)
	var head = "Room %s · %s" % [room_code, MODES[mode]]
	if net_kind == "lan": head += "   (%s : %d)" % [_lan_ip(), NET_PORT]
	var tail = ""
	if net_kind == "lan" and is_host: tail = "Starting in %d s · CPU cars fill the grid" % int(ceil(maxf(0.0, 8.0 - lobby_t)))
	elif room_left >= 0: tail = "Starting in %d s · CPU cars fill the grid" % room_left
	elif is_host: tail = "You're the host: press Start now when everyone is in."
	else: tail = "Waiting for the host…"
	_net_status("%s\nDrivers (%d): %s\n%s%s" % [head, names.size(), ", ".join(names), tail, _ladder_text()])

# ---- race sync ----------------------------------------------------------------
func _net_start_host() -> void:
	if not (net_on and is_host): return
	lobby_t = -1.0
	var nb = clampi(GRID - 1 - remotes.size(), 0, BOT_NAMES.size())
	if mode == 1: nb = 1 if remotes.size() == 0 else 0
	if mode == 2 and MAPS[map_idx].has("arena"): map_idx = 3
	var d = {"t": "g_begin", "map": map_idx, "var": variant, "nb": nb, "mode": mode}
	_net_send(d); _net_begin(d)

func _net_begin(d: Dictionary) -> void:
	map_idx = clampi(int(d.get("map", 0)), 0, MAPS.size() - 1); variant = clampi(int(d.get("var", 0)), 0, VARIANTS.size() - 1)
	bot_count = clampi(int(d.get("nb", 0)), 0, BOT_NAMES.size()); mode = clampi(int(d.get("mode", 0)), 0, MODES.size() - 1)
	for id in remotes:
		var r = remotes[id]; r.score = 0.0; r.done = false; r.prog = 0.0; r.ft = -1.0
	free_mode = false; mission = {}
	_load_map(); _start_race()

func _spawn_remotes() -> void:
	for id in remotes:
		var r = remotes[id]
		if is_instance_valid(r.node): continue
		var n: Node3D = (load("res://cars/%s.glb" % CARS[r.car][2]) as PackedScene).instantiate()
		var sh = n.find_child("Sombra", true, false); if sh: sh.visible = false
		_cast_shadows(n); _car_dress(n); _contact_shadow(n); add_child(n)
		var tag = Label3D.new(); tag.text = r.name; tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED; tag.position = Vector3(0, 2.6, 0)
		tag.pixel_size = 0.01; tag.font_size = 44; tag.outline_size = 10; tag.modulate = Color("#ff7ac2"); tag.no_depth_test = true; n.add_child(tag)
		n.position = Vector3(r.p.x, 0, r.p.y); r.node = n

func _net_final() -> void:
	_net_send({"t": "g_final", "sc": score, "ft": finish_t, "pr": prog})
	if net_kind == "relay" and is_host and ws: ws.send_text(JSON.stringify({"t": "open"}))

func _net_process(dt: float) -> void:
	if ws:
		ws.poll()
		var st = ws.get_ready_state()
		if st == WebSocketPeer.STATE_OPEN:
			ws_open = true
			while ws and ws.get_available_packet_count() > 0:
				var m = JSON.parse_string(ws.get_packet().get_string_from_utf8())
				if m is Dictionary: _relay_msg(m)
		elif st == WebSocketPeer.STATE_CLOSED:
			var was_open = ws_open; var racing = state == S.RACE
			_net_leave()
			_net_status("Lost the connection to the server." if was_open else "Could not reach the server. Check the address below, or play on the same Wi-Fi.")
			if racing: _toast("Connection lost · continuing offline", Color("#ffb347"))
			if state == S.RESULT: _show_results()
	if join_t >= 0.0:
		join_t += dt
		if join_t > (60.0 if net_kind == "relay" else 8.0): _net_leave(); _net_status("No answer (timed out).")
	if not net_on: return
	if net_kind == "lan" and is_host and lobby_t >= 0.0 and state == S.MENU:
		lobby_t += dt; _net_lobby_text()
		if lobby_t >= 8.0: _net_start_host()
	for id in remotes:
		var r = remotes[id]
		if is_instance_valid(r.node):
			r.node.position = r.node.position.lerp(Vector3(r.p.x, 0, r.p.y), clampf(dt * 10.0, 0, 1))
			r.node.rotation.y = lerp_angle(r.node.rotation.y, r.y, clampf(dt * 10.0, 0, 1))
	if state != S.RACE: return
	if net_kind == "lan" and multiplayer.multiplayer_peer.get_connection_status() != MultiplayerPeer.CONNECTION_CONNECTED: return
	net_send_t += dt
	if net_send_t < 0.05: return
	net_send_t = 0.0
	var bs = []
	if is_host:
		for b in bots: bs.append([snappedf(b.p.x, 0.01), snappedf(b.p.y, 0.01), snappedf(b.h + b.drift, 0.001), snappedf(b.v, 0.1), int(_bot_total(b)), snappedf(b.mis, 0.1), snappedf(b.prog, 0.1)])
	_net_send({"t": "g_state", "p": [snappedf(pos.x, 0.01), snappedf(pos.y, 0.01)], "y": snappedf(yaw, 0.001), "sc": int(score + chain * mult), "pr": snappedf(prog, 0.1), "dm": int(damage * 100.0), "bs": bs}, false)

# ================================================================= modes
const MODES := ["Score Attack", "Tandem", "Touge Battle"]
var mode = 0
var laps = 2
var prog = 0.0                # player progress along the course, in path samples
var last_i = 0
var finish_t = -1.0
var tandem_k = 1.0
var best_chain = 0.0
var mission := {}
var surf_k = 1.0              # surface grip factor (wet variant)

func _cycle_mode() -> void:
	mode = (mode + 1) % MODES.size(); save.mode = mode; _write_save(); _menu_text()

func _track_progress() -> void:
	var m = center.size()
	if m < 4: return
	var ci = near_i
	var d = ci - last_i
	if d > m / 2: d -= m
	elif d < -m / 2: d += m
	if absi(d) < m / 6: prog += d
	last_i = ci

func _tandem_factor() -> float:
	var dmin = INF
	for b in bots:
		if is_instance_valid(b.node): dmin = minf(dmin, pos.distance_to(Vector2(b.node.position.x, b.node.position.z)))
	for id in remotes: dmin = minf(dmin, pos.distance_to(remotes[id].p))
	if dmin < 6.0: return 2.0
	if dmin < 12.0: return 1.5
	return 1.0

# ================================================================= weather (wet variant)
var rain: GPUParticles3D
func _build_rain() -> void:
	rain = GPUParticles3D.new(); rain.amount = 900; rain.lifetime = 0.9; rain.emitting = false
	rain.visibility_aabb = AABB(Vector3(-40, -30, -40), Vector3(80, 60, 80))
	var pm = ParticleProcessMaterial.new(); pm.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	pm.emission_box_extents = Vector3(34, 1, 34); pm.direction = Vector3(0.15, -1, 0); pm.spread = 3.0
	pm.initial_velocity_min = 38.0; pm.initial_velocity_max = 46.0; pm.gravity = Vector3(0, -20, 0)
	rain.process_material = pm
	var q = QuadMesh.new(); q.size = Vector2(0.04, 0.9)
	var mat = StandardMaterial3D.new(); mat.albedo_color = Color(0.75, 0.82, 1.0, 0.35); mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mat.billboard_mode = BaseMaterial3D.BILLBOARD_FIXED_Y
	q.material = mat; rain.draw_pass_1 = q; add_child(rain)

# ================================================================= upgrades (diminishing returns)
# Each level gives 30% of what is left to the cap: +30%, +51%, +66%, +76%, +83% of max.
const UPG := [["Engine", 0.16], ["Tyres", 0.10], ["Steering", 0.08]]
const UPG_MAX := 5
func _upg_levels(id: String) -> Array:
	var u = save.up.get(id, [0, 0, 0])
	if not (u is Array) or u.size() != 3: u = [0, 0, 0]
	return [clampi(int(u[0]), 0, UPG_MAX), clampi(int(u[1]), 0, UPG_MAX), clampi(int(u[2]), 0, UPG_MAX)]
func _upg_gain(k: int, lvl: int) -> float:
	return float(UPG[k][1]) * (1.0 - pow(0.7, lvl))
func _upg_cost(lvl: int) -> int:
	return 300 * (lvl + 1) + 150 * lvl * lvl
func _apply_upgrades() -> void:
	spec = (CARS[car_idx] as Array).duplicate()
	var L = _upg_levels(String(spec[0]))
	spec[3] = float(spec[3]) * (1.0 + _upg_gain(0, L[0]))
	spec[4] = float(spec[4]) * (1.0 + _upg_gain(0, L[0]) * 0.5)
	spec[5] = float(spec[5]) * (1.0 + _upg_gain(1, L[1]))
	spec[6] = float(spec[6]) * (1.0 + _upg_gain(2, L[2]))
	var H = _handling(CARS[car_idx])
	hresp = float(H.resp) * (1.0 + _upg_gain(2, L[2]) * 0.6); hslide = float(H.slide) * (1.0 + _upg_gain(1, L[1]) * 0.5); hbrake = float(H.brake)
func _buy_upgrade(k: int) -> void:
	var id = String(CARS[car_idx][0]); var L = _upg_levels(id)
	if L[k] >= UPG_MAX: _toast("Already maxed"); return
	var c = _upg_cost(L[k])
	if int(save.credits) < c: _toast("Need %d credits" % c, Color("#ffb347")); return
	save.credits = int(save.credits) - c; L[k] += 1
	var up: Dictionary = save.up; up[id] = L; save.up = up
	_write_save(); _apply_upgrades(); _garage_text(); _menu_text()
	_toast("%s upgraded to Lv %d" % [UPG[k][0], L[k]], Color("#eb168b"))

# ================================================================= showcase garage
var garage: Control
var g_lbl := {}
var garage_open := false
var g_lights: Array = []
func _open_garage() -> void:
	if garage == null: _build_garage()
	garage_open = true; garage.visible = true; menu.visible = false; _garage_text(); _music_event("garage")
	if g_set == null: _build_garage_set()
	g_set.global_position = Vector3(car_root.global_position.x, 0, car_root.global_position.z); g_set.visible = true
func _close_garage() -> void:
	garage_open = false
	_ensure_owned_car()
	if garage: garage.visible = false
	if g_set: g_set.visible = false
	if menu: menu.visible = true
	_menu_text()
# ================================================================= daily rotating event
func _daily() -> Dictionary:
	var d = Time.get_date_dict_from_system()
	var r = RandomNumberGenerator.new(); r.seed = int(d.year) * 1000 + int(d.month) * 40 + int(d.day)
	var md = r.randi() % MODES.size()
	var mp = (3 + r.randi() % 4) if md == 2 else r.randi() % MAPS.size()
	return {"map": mp, "variant": r.randi() % VARIANTS.size(), "mode": md, "key": "%04d-%02d-%02d" % [d.year, d.month, d.day]}
func _play_daily() -> void:
	var e = _daily(); map_idx = e["map"]; variant = e.variant; mode = e.mode; free_mode = false; mission = {}
	_load_map(); _start_race()

# ================================================================= campaign (data in scripts/campaign_data.gd)
const CAMP = preload("res://scripts/campaign_data.gd")
var career: Control
var c_lbl := {}
var c_ch = 0
var loaner_prev = -1
func _done(id: String) -> bool:
	return save.camp.has(id)
func _mission_unlocked(ch: int, idx: int) -> bool:
	if idx > 0: return _done(CAMP.DATA.chapters[ch].missions[idx - 1].id)
	if ch > 0: return _done(CAMP.DATA.chapters[ch - 1].missions[-1].id)
	return true
func _next_mission() -> Array:
	for ch in CAMP.DATA.chapters.size():
		for k in CAMP.DATA.chapters[ch].missions.size():
			if not _done(CAMP.DATA.chapters[ch].missions[k].id): return [ch, k]
	return []
func _continue_story() -> void:
	var nx = _next_mission()
	if nx.is_empty(): _open_career(); return
	_run_mission(nx[0], nx[1])

func _open_career() -> void:
	if career == null: _build_career()
	var nx = _next_mission()
	if not nx.is_empty(): c_ch = nx[0]
	career.visible = true; if menu: menu.visible = false
	_music_event("career")
	_career_text()
func _close_career() -> void:
	if career: career.visible = false
	if menu: menu.visible = true

func _build_career() -> void:
	career = PanelContainer.new(); var cs = StyleBoxFlat.new(); cs.bg_color = Color(INK, 0.97)
	cs.content_margin_left = 24; cs.content_margin_right = 24; cs.content_margin_top = 18; cs.content_margin_bottom = 18
	career.add_theme_stylebox_override("panel", cs); career.set_anchors_preset(Control.PRESET_FULL_RECT); hud.add_child(career)
	var cl = SpeedLinesBG.new(); cl.set_anchors_preset(Control.PRESET_FULL_RECT); cl.mouse_filter = Control.MOUSE_FILTER_IGNORE; career.add_child(cl)
	var hb = HBoxContainer.new(); hb.add_theme_constant_override("separation", 22); career.add_child(hb)
	var left = VBoxContainer.new(); left.custom_minimum_size = Vector2(330, 0); left.add_theme_constant_override("separation", 2); hb.add_child(left)
	left.add_child(_head("STORY MODE", 34, RED))
	var tg = Label.new(); tg.text = String(CAMP.DATA.tagline); tg.add_theme_font_size_override("font_size", 15); tg.add_theme_color_override("font_color", MUTED); left.add_child(tg)
	c_lbl.chs = []
	for i in CAMP.DATA.chapters.size():
		var b = _menu_item("ch"); b.add_theme_font_size_override("font_size", 17); b.custom_minimum_size = Vector2(0, 40)
		var ii = i; b.pressed.connect(func(): c_ch = ii; _career_text()); left.add_child(b); c_lbl.chs.append(b)
	var sp = Control.new(); sp.size_flags_vertical = Control.SIZE_EXPAND_FILL; left.add_child(sp)
	var cont = _menu_item("CONTINUE", true); cont.pressed.connect(_continue_story); left.add_child(cont); c_lbl.cont = cont
	var bk = _menu_item("BACK"); bk.pressed.connect(_close_career); left.add_child(bk)
	var right = VBoxContainer.new(); right.size_flags_horizontal = Control.SIZE_EXPAND_FILL; right.add_theme_constant_override("separation", 8); hb.add_child(right)
	var top = HBoxContainer.new(); top.add_theme_constant_override("separation", 14); right.add_child(top)
	var art = TextureRect.new(); art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.custom_minimum_size = Vector2(520, 200); top.add_child(art); c_lbl.art = art
	var frame = ReferenceRect.new(); frame.border_color = PAPER; frame.border_width = 3.0; frame.editor_only = false; frame.set_anchors_preset(Control.PRESET_FULL_RECT); frame.mouse_filter = Control.MOUSE_FILTER_IGNORE; art.add_child(frame)
	var cp = _make_preview(Vector2(300, 200)); top.add_child(cp); c_lbl.prev = cp
	var t = _head("", 28); right.add_child(t); c_lbl.title = t
	var st = Label.new(); st.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; st.add_theme_font_size_override("font_size", 17); right.add_child(st); c_lbl.story = st
	var g = GridContainer.new(); g.columns = 2; g.add_theme_constant_override("h_separation", 10); g.add_theme_constant_override("v_separation", 4); right.add_child(g)
	c_lbl.ms = []
	for k in 6:
		var b = _menu_item("m"); b.add_theme_font_size_override("font_size", 16); b.custom_minimum_size = Vector2(0, 40); b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var kk = k; b.pressed.connect(func(): _run_mission(c_ch, kk, true)); b.mouse_entered.connect(func(): _career_hover(kk)); g.add_child(b); c_lbl.ms.append(b)
	var info = Label.new(); info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; info.add_theme_font_size_override("font_size", 15); info.add_theme_color_override("font_color", MUTED); right.add_child(info); c_lbl.info = info

func _career_hover(k: int) -> void:
	var ms: Array = CAMP.DATA.chapters[c_ch].missions
	if k >= ms.size(): return
	var m: Dictionary = ms[k]
	c_lbl.prev.set_route(_route_data(int(m.map), int(m.variant), int(m.mode)))
	var st = _station(String(m.station))
	c_lbl.info.text = "%s  ·  %s  ·  %s %s  ·  %s %s FM  ·  reward %d CR%s" % [m.title, String(m.ctx), MODES[int(m.mode)], ("vs " + String(m.rival)) if String(m.rival) != "" else "",
		st.name, st.freq, int(m.reward), ("  + " + String(CARS[_car_index(String(m.gift))][1])) if String(m.gift) != "" else ""]

func _career_text() -> void:
	var chs: Array = CAMP.DATA.chapters
	for i in chs.size():
		var open = _mission_unlocked(i, 0); var all_done = true
		for m in chs[i].missions: all_done = all_done and _done(m.id)
		c_lbl.chs[i].text = "%s%s" % [chs[i].title.split(" · ")[0] + "  " + chs[i].title.split(" · ")[-1], "  [done]" if all_done else ("" if open else "  (locked)")]
		c_lbl.chs[i].disabled = not open
	var nx = _next_mission()
	c_lbl.cont.visible = not nx.is_empty()
	if not nx.is_empty(): c_lbl.cont.text = "CONTINUE  ·  " + String(chs[nx[0]].missions[nx[1]].title).to_upper()
	var c: Dictionary = chs[c_ch]
	c_lbl.art.texture = _chapter_panel(c_ch, int(c.art))
	c_lbl.title.text = String(c.title).to_upper()
	var st = _station(String(c.station))
	c_lbl.story.text = "%s\n%s  ·  mood: %s  ·  %s %s FM" % [c.story, c.location, c.mood, st.name, st.freq]
	for k in 6:
		var b: Button = c_lbl.ms[k]
		if k >= c.missions.size(): b.visible = false; continue
		b.visible = true
		var m: Dictionary = c.missions[k]; var un = _mission_unlocked(c_ch, k)
		b.text = "%s  %s · %s" % ["[done]" if _done(m.id) else (">" if un else "locked"), m.title, _goal_text(m)]
		b.disabled = not un
	_career_hover(0)

func _goal_text(m: Dictionary) -> String:
	var t = int(m.target)
	match String(m.goal):
		"place": return "win" if t == 1 else "top %d" % t
		"chain": return "chain %d" % t
		"clean": return "%d clean" % t
		"time": return "under %d:%02d" % [t / 60, t % 60]
	return "story" if t >= 99999 else "score %d" % t

func _mission_cfg(ch: int, idx: int) -> Dictionary:
	var m: Dictionary = (CAMP.DATA.chapters[ch].missions[idx] as Dictionary).duplicate(true)
	m.ch = ch; m.idx = idx
	return m

func _run_mission(ch: int, idx: int, show_story := false) -> void:
	if not _mission_unlocked(ch, idx): return
	mission = _mission_cfg(ch, idx)
	if career: career.visible = false
	if menu: menu.visible = false
	var seen = save.seen.has(String(mission.id))
	var lines: Array = _beats_merge(mission.pre, _beats_for(String(mission.id), "pre"))
	if String(mission.id) == "c8_1" and not save.seen.has("homecoming"):     # checkpoint not reached in free roam
		lines = _homecoming_lines() + lines; var hs: Array = save.seen; hs.append("homecoming"); save.seen = hs
	var C: Dictionary = CAMP.DATA.chapters[ch]
	var kicker = "%s  ·  %s" % [String(C.title).to_upper(), String(mission.title).to_upper()]
	if show_story or not seen:
		if idx == 0: lines.push_front(["narrator", String(C.story)])
		_music_event("story")
		_story_play(lines, int(C.art), kicker, String(C.title) if idx == 0 else String(mission.title), _launch_mission)
	else:
		_launch_mission()

func _launch_mission() -> void:
	if mission.is_empty(): return
	if not save.seen.has(String(mission.id)):
		var a: Array = save.seen; a.append(String(mission.id)); save.seen = a; _write_save()
	map_idx = int(mission["map"]); variant = int(mission.variant); mode = int(mission.mode); free_mode = false
	if String(mission.car) != "":
		if loaner_prev < 0: loaner_prev = car_idx
		car_idx = _car_index(String(mission.car)); _spawn_car()
	_load_map(); _start_race()

func _end_loaner() -> void:
	if loaner_prev >= 0:
		car_idx = loaner_prev; loaner_prev = -1; _spawn_car(); _reset_car()

var last_story: Array = []
func _check_mission(place: int) -> String:
	last_story = []
	if mission.is_empty(): return ""
	var t = float(mission.target); var ok = false
	var my = _team_score() if mode == 1 else score
	match String(mission.goal):
		"place": ok = finish_t >= 0.0 and place <= int(t)
		"chain": ok = best_chain >= t
		"clean": ok = crash_n == 0 and my >= t
		"time": ok = finish_t >= 0.0 and finish_t <= t
		_: ok = t >= 99999.0 or my >= t
	last_story = mission.win if ok else mission.lose
	if not ok: return "Mission failed · goal: %s" % _goal_text(mission)
	var bonus = ""
	var B: Dictionary = mission.bonus
	if not B.is_empty():
		var bok = false
		match String(B.type):
			"nocrash": bok = crash_n == 0
			"chain": bok = best_chain >= float(B.get("target", 0))
			"score": bok = score >= float(B.get("target", 0))
		var bid = String(mission.id) + "_b"
		if bok and not save.camp.has(bid):
			var a: Array = save.camp; a.append(bid); save.camp = a
			last_earned += int(int(mission.reward) * 0.4); bonus = "  ·  BONUS +%d" % int(int(mission.reward) * 0.4)
		elif not bok: bonus = "  ·  bonus missed (%s)" % String(B.type)
	if _done(String(mission.id)): return "Mission complete (already cleared)" + bonus
	var arr: Array = save.camp; arr.append(String(mission.id)); save.camp = arr
	last_earned += int(mission.reward); win_scene = String(mission.id)
	var s = "MISSION COMPLETE · +%d credits%s" % [int(mission.reward), bonus]
	var gift = String(mission.gift)
	if gift != "" and not _owned(gift):
		var o: Array = save.owned; o.append(gift); save.owned = o
		s += "\nNEW CAR: %s" % CARS[_car_index(gift)][1]; _toast("NEW CAR · " + String(CARS[_car_index(gift)][1]), RED)
	return s

# ================================================================= story scenes (manga panels)
# Chapter art as a slowly drifting background panel, speech bubble with the speaker's name plate,
# speed lines when a rival speaks. Tap / Enter to advance, Skip to jump straight to the race.
class SpeedLines extends Control:
	var col := Color(1, 1, 1, 0.12)
	var seed_v := 0
	func _draw() -> void:
		var rng = RandomNumberGenerator.new(); rng.seed = seed_v
		var c = size * Vector2(0.62, 0.45)
		for k in 70:
			var a = rng.randf() * TAU; var r0 = rng.randf_range(0.22, 0.4) * size.length(); var r1 = r0 + rng.randf_range(80, 260)
			draw_line(c + Vector2(cos(a), sin(a)) * r0, c + Vector2(cos(a), sin(a)) * r1, col, rng.randf_range(1.0, 3.0))

var story_ui: Control
var s_lbl := {}
var s_lines: Array = []
var s_i = 0
var s_cb: Callable
var s_tw: Tween
func _build_story() -> void:
	story_ui = Control.new(); story_ui.set_anchors_preset(Control.PRESET_FULL_RECT); story_ui.mouse_filter = Control.MOUSE_FILTER_STOP; hud.add_child(story_ui)
	var bg = ColorRect.new(); bg.color = Color(0.04, 0.04, 0.06); bg.set_anchors_preset(Control.PRESET_FULL_RECT); bg.mouse_filter = Control.MOUSE_FILTER_IGNORE; story_ui.add_child(bg); s_lbl.bg = bg
	var art = TextureRect.new(); art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.set_anchors_preset(Control.PRESET_FULL_RECT); art.offset_left = -60; art.offset_right = 60; art.modulate = Color(0.78, 0.78, 0.82); art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	story_ui.add_child(art); s_lbl.art = art
	var sl = SpeedLines.new(); sl.set_anchors_preset(Control.PRESET_FULL_RECT); sl.mouse_filter = Control.MOUSE_FILTER_IGNORE; story_ui.add_child(sl); s_lbl.lines = sl
	var shade = ColorRect.new(); shade.set_anchors_preset(Control.PRESET_BOTTOM_WIDE); shade.offset_top = -250; shade.color = Color(0, 0, 0, 0.55); shade.mouse_filter = Control.MOUSE_FILTER_IGNORE; story_ui.add_child(shade)
	var kick = Label.new(); kick.position = Vector2(40, 28); kick.add_theme_font_size_override("font_size", 15); kick.add_theme_color_override("font_color", MUTED); story_ui.add_child(kick); s_lbl.kick = kick
	var title = _head("", 46); title.position = Vector2(36, 48); title.add_theme_color_override("font_outline_color", INK); title.add_theme_constant_override("outline_size", 8); story_ui.add_child(title); s_lbl.title = title
	# speech bubble
	var bub = PanelContainer.new(); var bs = StyleBoxFlat.new(); bs.bg_color = PAPER; bs.set_corner_radius_all(4); bs.border_width_left = 6; bs.border_color = RED
	bs.content_margin_left = 22; bs.content_margin_right = 22; bs.content_margin_top = 14; bs.content_margin_bottom = 16
	bub.add_theme_stylebox_override("panel", bs); bub.set_anchors_preset(Control.PRESET_BOTTOM_WIDE); bub.offset_left = 60; bub.offset_right = -60; bub.offset_top = -200; bub.offset_bottom = -44
	bub.mouse_filter = Control.MOUSE_FILTER_IGNORE; story_ui.add_child(bub); s_lbl.bub = bub; s_lbl.bstyle = bs
	var bv = VBoxContainer.new(); bv.mouse_filter = Control.MOUSE_FILTER_IGNORE; bub.add_child(bv)
	var who = _head("", 22, RED); bv.add_child(who); s_lbl.who = who
	var txt = Label.new(); txt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; txt.add_theme_font_size_override("font_size", 26); txt.add_theme_color_override("font_color", INK); bv.add_child(txt); s_lbl.txt = txt
	var hint = Label.new(); hint.text = "tap · Enter to continue"; hint.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT); hint.position = Vector2(-250, -36)
	hint.add_theme_font_size_override("font_size", 14); hint.add_theme_color_override("font_color", MUTED); story_ui.add_child(hint)
	var skip = _menu_item("SKIP  ▸▸"); skip.set_anchors_preset(Control.PRESET_TOP_RIGHT); skip.position = Vector2(-180, 24); skip.custom_minimum_size = Vector2(150, 44)
	skip.pressed.connect(_story_end); story_ui.add_child(skip)
	story_ui.gui_input.connect(func(e):
		if (e is InputEventMouseButton or e is InputEventScreenTouch) and e.pressed: _story_next()
	)
	story_ui.visible = false

func _art_tex(i: int) -> Texture2D:
	var p = "res://campaign/art/key_art.jpg" if i <= 0 else "res://campaign/art/chapter_%02d_strip.jpg" % clampi(i, 1, 5)
	return load(p) if ResourceLoader.exists(p) else null

func _story_play(lines: Array, art: int, kicker: String, title: String, cb: Callable) -> void:
	if story_ui == null: _build_story()
	s_lines = lines; s_i = -1; s_cb = cb
	s_lbl.art.texture = _art_tex(art); s_lbl.kick.text = kicker; s_lbl.title.text = title
	story_ui.visible = true
	_director_reset(lines)
	if s_tw: s_tw.kill()
	s_lbl.art.position.x = 0
	s_tw = create_tween().set_loops()
	s_tw.tween_property(s_lbl.art, "position:x", -50.0, 9.0).set_trans(Tween.TRANS_SINE)
	s_tw.tween_property(s_lbl.art, "position:x", 0.0, 9.0).set_trans(Tween.TRANS_SINE)
	_music_duck(-8.0, 1.0)
	_story_next()

func _story_next() -> void:
	s_i += 1
	if s_i >= s_lines.size(): _story_end(); return
	var ln: Array = s_lines[s_i]
	var C: Dictionary = CAMP.DATA.chars.get(String(ln[0]), {"name": String(ln[0]), "color": "#ece7df"})
	s_lbl.who.text = String(C.name).to_upper(); s_lbl.who.add_theme_color_override("font_color", Color(C.color).darkened(0.25))
	s_lbl.bstyle.border_color = Color(C.color)
	s_lbl.txt.text = String(ln[1])
	_story_extras(ln)
	_story_director(ln)
	var rival = not mission.is_empty() and String(mission.get("rival", "")) == String(C.name)
	s_lbl.lines.visible = rival or String(ln[0]) == "king"
	s_lbl.lines.col = Color(Color(C.color), 0.16); s_lbl.lines.seed_v = s_i; s_lbl.lines.queue_redraw()
	s_lbl.bub.scale = Vector2(0.96, 0.96); s_lbl.bub.pivot_offset = s_lbl.bub.size * 0.5
	create_tween().tween_property(s_lbl.bub, "scale", Vector2.ONE, 0.12)

func _story_end() -> void:
	if story_ui == null or not story_ui.visible: return
	story_ui.visible = false
	if s_tw: s_tw.kill()
	_music_duck(0.0, 1.2)
	if s_cb.is_valid(): s_cb.call()

func _story_active() -> bool:
	return story_ui != null and story_ui.visible

# ================================================================= procedural track previews
# One renderer for loading screens, the menu, career, lobby and event cards. It reads the
# real route (the same spline the track is built from), so new maps/variants get a preview for free.
class TrackPreview extends Control:
	var data := {}
	var dots := []
	func set_route(d: Dictionary) -> void:
		data = d; queue_redraw()
	func _draw() -> void:
		var sz = size
		var compact = data.get("compact", false)
		draw_rect(Rect2(Vector2.ZERO, sz), Color(0.08, 0.08, 0.1, 0.55 if compact else 0.92))
		if not compact:
			for gx in range(1, 8): draw_line(Vector2(sz.x * gx / 8.0, 0), Vector2(sz.x * gx / 8.0, sz.y), Color(1, 1, 1, 0.035), 1.0)
			for gy in range(1, 5): draw_line(Vector2(0, sz.y * gy / 5.0), Vector2(sz.x, sz.y * gy / 5.0), Color(1, 1, 1, 0.035), 1.0)
		var pts: PackedVector2Array = data.get("pts", PackedVector2Array())
		var font = ThemeDB.fallback_font
		if pts.size() < 3:
			draw_string(font, Vector2(12, sz.y * 0.5), "No route data", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(1, 1, 1, 0.5)); return
		# fit: screen right = world -x, screen up = world +z (matches the race camera)
		var mn = Vector2(INF, INF); var mx = Vector2(-INF, -INF)
		var all = Array(pts)
		var bnd: Rect2 = data.get("bounds", Rect2())
		if bnd.size != Vector2.ZERO: all.append(bnd.position); all.append(bnd.end)
		for p in all:
			var q = Vector2(-p.x, -p.y); mn = mn.min(q); mx = mx.max(q)
		var pad = 18.0
		var s = minf((sz.x - pad * 2.0) / maxf(mx.x - mn.x, 1.0), (sz.y - pad * 2.0) / maxf(mx.y - mn.y, 1.0))
		var off = (sz - (mx - mn) * s) * 0.5
		var map = func(p: Vector2) -> Vector2: return (Vector2(-p.x, -p.y) - mn) * s + off
		if bnd.size != Vector2.ZERO:
			var a = map.call(bnd.position); var b = map.call(bnd.end)
			draw_rect(Rect2(a.min(b), (b - a).abs()), Color(1, 1, 1, 0.12), false, 2.0)
		var sp = PackedVector2Array()
		for p in pts: sp.append(map.call(p))
		if data.get("closed", true): sp.append(sp[0])
		var w = float(data.get("w", 1.0))
		draw_polyline(sp, Color(0.3, 0.31, 0.34), 13.0 * w, true)
		draw_polyline(sp, Color(0.93, 0.9, 0.84), 4.5 * w, true)
		for o in data.get("obs", []):
			var c = map.call(o[0]); var r = maxf(3.0, float(o[1]) * s)
			draw_rect(Rect2(c - Vector2(r, r) * 0.5, Vector2(r, r)), Color("#e0a050"))
		# direction chevrons
		var step = maxi(6, sp.size() / 7)
		for k in range(step / 2, sp.size() - 2, step):
			var d = (sp[k + 1] - sp[k]).normalized()
			if d == Vector2.ZERO: continue
			var nn = Vector2(-d.y, d.x); var tip = sp[k] + d * 6.0
			draw_polyline(PackedVector2Array([tip - d * 9.0 + nn * 6.0, tip, tip - d * 9.0 - nn * 6.0]), Color("#e8493f"), 3.0, true)
		# start / finish
		draw_circle(sp[0], 7.5, Color(0.08, 0.08, 0.09)); draw_circle(sp[0], 5.5, Color("#5fb37c"))
		if data.get("closed", true):
			var d0 = (sp[1] - sp[0]).normalized(); var n0 = Vector2(-d0.y, d0.x) * 9.0
			draw_line(sp[0] - n0 - d0 * 8.0, sp[0] + n0 - d0 * 8.0, Color("#e8493f"), 3.0)
		else:
			draw_circle(sp[-1], 7.5, Color(0.08, 0.08, 0.09)); draw_circle(sp[-1], 5.5, Color("#e8493f"))
		var cap = String(data.get("caption", ""))
		if cap != "": draw_string(font, Vector2(10, sz.y - 10), cap, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(1, 1, 1, 0.6))
		for dt in dots:
			var dp = map.call(dt[0])
			draw_circle(dp, float(dt[2]) + 1.5, Color(0, 0, 0, 0.7)); draw_circle(dp, float(dt[2]), dt[1])

var route_cache := {}
func _route_data(mi: int, vi: int, md := -1) -> Dictionary:
	var key = "%d:%d:%d" % [mi, vi, md]
	if route_cache.has(key): return route_cache[key]
	var M: Dictionary = MAPS[clampi(mi, 0, MAPS.size() - 1)]
	var vn: String = VARIANTS[clampi(vi, 0, VARIANTS.size() - 1)]
	var pts = PackedVector2Array(); var d = {"closed": true, "w": 1.0, "obs": [], "bounds": Rect2()}
	if M.has("pts") and M.pts is Array and M.pts.size() >= 4:
		var raw: Array = []
		for p in M.pts: raw.append(Vector2(p[0], p[1]) * float(M.scale))
		var n = raw.size()
		for i in n:
			for k in 6: pts.append(_cr(raw[(i - 1 + n) % n], raw[i], raw[(i + 1) % n], raw[(i + 2) % n], k / 6.0))
	elif M.has("arena"):
		var A = float(M.arena); var R0 = A * 0.3
		for k in 96:
			var a = k / 96.0 * TAU; pts.append(Vector2(sin(a) * R0 * 1.15, sin(a) * cos(a) * R0 * 1.3))
		for o in M.get("obs", []): d.obs.append([Vector2(o[0], o[1]), float(o[2]) * 2.0])
		d.bounds = Rect2(-A * 0.5, -A * 0.5, A, A)
	if vn == "Reverse": pts.reverse()
	if vn == "Technical": d.w = 0.75
	elif vn == "High Speed": d.w = 1.3
	d.pts = pts
	d.caption = "%s · %s" % [vn, "2 laps" if md == 2 else ("60 s" if vn == "Sprint" else "90 s")]
	route_cache[key] = d
	return d

func _make_preview(sz: Vector2) -> TrackPreview:
	var tp = TrackPreview.new(); tp.custom_minimum_size = sz; tp.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return tp

# ================================================================= shared UI language
# Dark panels, square-ish corners, slanted bold headings, one red accent.
const RED := Color("#d8253c")
const INK := Color("#141417")
const PAPER := Color("#ece7df")
const MUTED := Color("#9c96a3")
var f_head: FontVariation
var f_body: FontVariation
func _build_theme() -> void:
	f_head = FontVariation.new(); f_head.base_font = ThemeDB.fallback_font; f_head.variation_embolden = 1.1; f_head.spacing_glyph = 3
	f_body = FontVariation.new(); f_body.base_font = ThemeDB.fallback_font; f_body.variation_embolden = 0.25
	var th = Theme.new(); th.default_font = f_body; th.default_font_size = 22
	th.set_color("font_color", "Label", PAPER); th.set_color("font_color", "Button", PAPER)
	get_window().theme = th

func _head(t: String, sz := 30, col := PAPER) -> Label:
	var l = Label.new(); l.text = t; l.add_theme_font_override("font", f_head); l.add_theme_font_size_override("font_size", sz); l.add_theme_color_override("font_color", col)
	return l

func _menu_item(t: String, primary := false) -> Button:
	var b = Button.new(); b.text = t; b.focus_mode = Control.FOCUS_NONE; b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.add_theme_font_override("font", f_head); b.add_theme_font_size_override("font_size", 30 if primary else 25)
	b.custom_minimum_size = Vector2(0, 62 if primary else 46)
	var n = StyleBoxFlat.new(); n.bg_color = RED if primary else Color(0, 0, 0, 0)
	n.content_margin_left = 22; n.content_margin_right = 40
	if primary: n.skew = Vector2(0.28, 0)
	var h = n.duplicate(); h.bg_color = RED.lightened(0.1) if primary else Color(1, 1, 1, 0.06)
	if not primary: h.border_width_left = 4; h.border_color = RED
	var p = n.duplicate(); p.bg_color = RED.darkened(0.2) if primary else Color(1, 1, 1, 0.1)
	b.add_theme_stylebox_override("normal", n); b.add_theme_stylebox_override("hover", h); b.add_theme_stylebox_override("pressed", p); b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	b.add_theme_color_override("font_color", PAPER if primary else Color("#d6d0c7")); b.add_theme_color_override("font_hover_color", Color.WHITE)
	b.add_theme_color_override("font_outline_color", INK); b.add_theme_constant_override("outline_size", 6)
	return b

# ================================================================= main menu
func _build_menu() -> void:
	menu = Control.new(); menu.set_anchors_preset(Control.PRESET_FULL_RECT); menu.mouse_filter = Control.MOUSE_FILTER_IGNORE; hud.add_child(menu)
	# left rail
	var rail = PanelContainer.new(); var rs = StyleBoxFlat.new(); rs.bg_color = Color(INK, 0.93); rs.border_width_right = 3; rs.border_color = Color(RED, 0.85)
	rs.content_margin_left = 26; rs.content_margin_right = 0; rs.content_margin_top = 18; rs.content_margin_bottom = 18
	rail.add_theme_stylebox_override("panel", rs); rail.set_anchors_preset(Control.PRESET_LEFT_WIDE); rail.offset_right = 400; menu.add_child(rail)
	var col = VBoxContainer.new(); col.add_theme_constant_override("separation", 4); rail.add_child(col)
	var logo = TextureRect.new(); logo.texture = load("res://ui/logo.png"); logo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT; logo.custom_minimum_size = Vector2(340, 118); logo.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN; col.add_child(logo)
	var gap = Control.new(); gap.custom_minimum_size = Vector2(0, 14); col.add_child(gap)
	var qr = _menu_item("QUICK RACE", true); qr.pressed.connect(func(): free_mode = false; mission = {}; _start_race()); col.add_child(qr)
	var qs = Label.new(); qs.add_theme_font_size_override("font_size", 17); qs.add_theme_color_override("font_color", MUTED); col.add_child(qs); m_lbl["qm"] = qs
	var gap2 = Control.new(); gap2.custom_minimum_size = Vector2(0, 8); col.add_child(gap2)
	var items = [["STORY MODE", _open_career], ["ONLINE", _open_net], ["GARAGE", _open_garage], ["FREE ROAM", _free_roam], ["FREE DRIFT", _free_drift], ["SETTINGS", _toggle_settings], ["CONTINUE", _continue_story]]
	for it in items:
		var b = _menu_item(it[0]); b.pressed.connect(it[1]); col.add_child(b); m_lbl["mi_" + it[0]] = b
	var sp = Control.new(); sp.size_flags_vertical = Control.SIZE_EXPAND_FILL; col.add_child(sp)
	var ev = Button.new(); ev.flat = true; ev.focus_mode = Control.FOCUS_NONE; ev.alignment = HORIZONTAL_ALIGNMENT_LEFT; ev.add_theme_font_size_override("font_size", 16)
	ev.add_theme_color_override("font_color", MUTED); ev.add_theme_color_override("font_hover_color", PAPER); ev.pressed.connect(_play_daily); col.add_child(ev); m_lbl["ev"] = ev
	_dress_menu()
	# top-right: driver level, xp, credits
	var top = HBoxContainer.new(); top.set_anchors_preset(Control.PRESET_TOP_RIGHT); top.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	top.position = Vector2(-30, 22); top.add_theme_constant_override("separation", 26); menu.add_child(top)
	var lv = VBoxContainer.new(); top.add_child(lv)
	var lvl = _head("DRIVER LV 1", 20); lv.add_child(lvl); m_lbl["lvl"] = lvl
	var xp = ProgressBar.new(); xp.show_percentage = false; xp.custom_minimum_size = Vector2(190, 6)
	var xb = StyleBoxFlat.new(); xb.bg_color = Color(1, 1, 1, 0.15); var xf = StyleBoxFlat.new(); xf.bg_color = RED
	xp.add_theme_stylebox_override("background", xb); xp.add_theme_stylebox_override("fill", xf); lv.add_child(xp); m_lbl["xp"] = xp
	var cr = _head("0 CR", 24); top.add_child(cr); m_lbl["cred"] = cr
	# race setup card (track preview + map / variant / mode)
	var card = PanelContainer.new(); var cs = StyleBoxFlat.new(); cs.bg_color = Color(INK, 0.86); cs.border_width_top = 3; cs.border_color = RED
	cs.content_margin_left = 12; cs.content_margin_right = 12; cs.content_margin_top = 10; cs.content_margin_bottom = 10
	card.add_theme_stylebox_override("panel", _comic(cs)); card.set_anchors_preset(Control.PRESET_TOP_RIGHT); card.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	card.position = Vector2(-30, 82); card.custom_minimum_size = Vector2(330, 0); menu.add_child(card)
	var cv = VBoxContainer.new(); cv.add_theme_constant_override("separation", 6); card.add_child(cv)
	var mh = HBoxContainer.new(); cv.add_child(mh)
	var pb = _menu_item("◀"); pb.custom_minimum_size = Vector2(40, 36); pb.pressed.connect(func(): _map(-1)); mh.add_child(pb)
	var ml = _head("", 20); ml.size_flags_horizontal = Control.SIZE_EXPAND_FILL; ml.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; mh.add_child(ml); m_lbl["map"] = ml
	var nb = _menu_item("▶"); nb.custom_minimum_size = Vector2(40, 36); nb.pressed.connect(func(): _map(1)); mh.add_child(nb)
	var pv = _make_preview(Vector2(306, 150)); cv.add_child(pv); m_lbl["prev"] = pv
	var ch = HBoxContainer.new(); ch.add_theme_constant_override("separation", 6); cv.add_child(ch)
	var vb = _menu_item("Variant"); vb.add_theme_font_size_override("font_size", 17); vb.custom_minimum_size = Vector2(0, 34); vb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	vb.pressed.connect(_cycle_variant); ch.add_child(vb); m_lbl["var"] = vb
	var mb = _menu_item("Mode"); mb.add_theme_font_size_override("font_size", 17); mb.custom_minimum_size = Vector2(0, 34); mb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	mb.pressed.connect(_cycle_mode); ch.add_child(mb); m_lbl["mode"] = mb
	# settings popup
	var spp = PanelContainer.new(); var ss = StyleBoxFlat.new(); ss.bg_color = Color(INK, 0.96); ss.border_width_left = 3; ss.border_color = RED
	ss.content_margin_left = 16; ss.content_margin_right = 16; ss.content_margin_top = 14; ss.content_margin_bottom = 14
	spp.add_theme_stylebox_override("panel", _comic(ss)); spp.position = Vector2(420, 150); spp.custom_minimum_size = Vector2(520, 0); spp.visible = false; menu.add_child(spp); m_lbl["setp"] = spp
	var sv0 = VBoxContainer.new(); spp.add_child(sv0)
	sv0.add_child(_head("SETTINGS", 24, RED))
	var sv = GridContainer.new(); sv.columns = 2; sv.add_theme_constant_override("h_separation", 6); sv.add_theme_constant_override("v_separation", 2); sv0.add_child(sv)
	for it in [["music", "Music", _toggle_music], ["vol", "Volume", _cycle_volume], ["mmode", "Mode", _cycle_music_mode], ["stn", "Station", func(): _radio_station(1)],
			["skip", "Skip track  »", func(): _radio_skip()], ["prevt", "Previous track  «", func(): _radio_skip(true)], ["cine", "Cinematic", _toggle_cine], ["rmo", "Story motion", _toggle_rmotion], ["assist", "Drift assist", _toggle_assist], ["tgas", "Touch gas", _toggle_tgas], ["tst", "Touch steering", _toggle_tsteer],
			["evol", "Engines", func(): _cycle_bus("evol")], ["fvol", "Effects", func(): _cycle_bus("fvol")], ["q", "Graphics", _toggle_q],
			["credits", "Credits", _toggle_credits], ["acct", "Account & ranked", _open_account], ["dmgm", "Damage", _cycle_dmg_mode], ["reset", "New career…", _reset_career]]:
		var b = _menu_item(it[1]); b.add_theme_font_size_override("font_size", 18); b.custom_minimum_size = Vector2(250, 40); b.pressed.connect(it[2]); sv.add_child(b); m_lbl[it[0]] = b
	# car presentation, bottom right
	var cb = VBoxContainer.new(); cb.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT); cb.grow_horizontal = Control.GROW_DIRECTION_BEGIN; cb.grow_vertical = Control.GROW_DIRECTION_BEGIN
	cb.position = Vector2(-34, -28); cb.alignment = BoxContainer.ALIGNMENT_END; menu.add_child(cb)
	var cn = _head("", 44); cn.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	cn.add_theme_color_override("font_outline_color", INK); cn.add_theme_constant_override("outline_size", 6); cb.add_child(cn); m_lbl["car"] = cn
	var cl = Label.new(); cl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT; cl.add_theme_font_size_override("font_size", 18); cl.add_theme_color_override("font_color", Color("#d6d0c7"))
	cl.add_theme_color_override("font_outline_color", INK); cl.add_theme_constant_override("outline_size", 5); cb.add_child(cl); m_lbl["carline"] = cl
	var ln = ColorRect.new(); ln.color = Color(1, 1, 1, 0.25); ln.custom_minimum_size = Vector2(380, 1); ln.size_flags_horizontal = Control.SIZE_SHRINK_END; cb.add_child(ln)
	var nu = Label.new(); nu.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT; nu.add_theme_font_size_override("font_size", 15); nu.add_theme_color_override("font_color", MUTED)
	nu.add_theme_color_override("font_outline_color", INK); nu.add_theme_constant_override("outline_size", 4); cb.add_child(nu); m_lbl["next"] = nu

func _free_drift() -> void:
	free_mode = true; mode = 0; mission = {}; _start_race()

func _toggle_settings() -> void:
	m_lbl.setp.visible = not m_lbl.setp.visible; reset_armed = false; _menu_text()

func _toggle_cine() -> void:
	save.cine = not bool(save.cine); _write_save(); _menu_text()

func _cycle_bus(key: String) -> void:
	var v = float(save[key]); v = 1.0 if v <= 0.25 else v - 0.2
	save[key] = snappedf(v, 0.1); _write_save(); _mix_levels(); _menu_text()

func _cycle_volume() -> void:
	var v = float(save.mvol); v = 1.0 if v <= 0.25 else v - 0.2
	save.mvol = snappedf(v, 0.1); _write_save(); _music_volume(); _menu_text()

var reset_armed := false
func _reset_career() -> void:
	if not reset_armed: reset_armed = true; _menu_text(); return
	reset_armed = false
	for k in ["best", "credits", "xp", "online_races"]: save[k] = 0
	save.up = {}; save.camp = []; save.owned = STARTERS.duplicate(); save.event_day = ""
	car_idx = _car_index("roadstar"); save.car = car_idx; _write_save(); _spawn_car(); _reset_car(); _menu_text()
	_toast("New career started", RED)

func _menu_text() -> void:
	var c: Array = CARS[car_idx]
	lbl.center.text = ""
	if menu == null: return
	m_lbl.car.text = String(c[1]).to_upper()
	m_lbl.carline.text = "%s CLASS  ·  %s  ·  %d HP  ·  %d KM/H" % [TIERS[_tier(String(c[0]))].to_upper(), "FR" if c[7] == "RWD" else "AWD", int(float(spec[3]) * 9.0), int(float(spec[4]) * 3.6)]
	m_lbl.next.text = _next_unlock_text()
	var mn = String(MAPS[map_idx].name).split(" · ")
	m_lbl.map.text = mn[0].to_upper()
	m_lbl.prev.set_route(_route_data(map_idx, variant, mode))
	var L = _level(); var xp_now = int(save.xp) - _xp_for(L); var xp_need = _xp_for(L + 1) - _xp_for(L)
	m_lbl.lvl.text = "DRIVER LV %d" % L; m_lbl.xp.max_value = xp_need; m_lbl.xp.value = xp_now
	m_lbl.cred.text = "%s CR" % _fmt_num(int(save.credits))
	m_lbl.music.text = "Music: " + ("on" if music_on else "off")
	m_lbl.vol.text = "Music volume %d%%" % int(float(save.mvol) * 100.0)
	m_lbl.mmode.text = "Music: " + MUSIC_MODES[int(save.mmode)]
	m_lbl.stn.text = "Station: " + String(MUS.STATIONS[clampi(int(save.mstation), 0, 4)].name)
	m_lbl.cine.text = "Story overrides radio: " + ("on" if bool(save.cine) else "off")
	m_lbl.rmo.text = "Story motion: " + ("reduced" if bool(save.rmotion) else "full")
	m_lbl.assist.text = "Drift assist: " + ("ON (½ XP, offline only)" if bool(save.assist) else "off")
	m_lbl.tgas.text = "Touch gas: " + ("automatic" if bool(save.tgas) else "pedal")
	m_lbl.tst.text = "Touch steering: " + ("tilt" if int(save.tsteer) == 1 else "tap / slide")
	m_lbl.evol.text = "Engines %d%%" % int(float(save.evol) * 100.0)
	m_lbl.fvol.text = "Effects %d%%" % int(float(save.fvol) * 100.0)
	var nx = _next_mission()
	m_lbl["mi_CONTINUE"].visible = false
	if not nx.is_empty(): m_lbl["mi_CONTINUE"].text = "CONTINUE  ·  " + String(CAMP.DATA.chapters[nx[0]].missions[nx[1]].title).to_upper()
	m_lbl.q.text = "Graphics: " + GFX_NAMES[gfx]
	if m_lbl.has("dmgm"): m_lbl.dmgm.text = "Damage: " + ["full (handling + looks)", "cosmetic only", "off"][int(save.dmg_mode)]
	m_lbl.reset.text = "Tap again to wipe progress" if reset_armed else "New career…"
	m_lbl["var"].text = VARIANTS[variant] + "  ▸"
	m_lbl["mode"].text = MODES[mode] + "  ▸"
	var opp = [3, 1, 3][mode]
	m_lbl.qm.text = "%s  ·  %s  ·  %s" % [MODES[mode], mn[0], ["vs %d CPU · %d s" % [opp, 60 if VARIANTS[variant] == "Sprint" else 90], "co-op with a CPU lead", "2 laps vs %d CPU" % opp][mode]]
	var done = 0
	for ch in CAMP.DATA.chapters:
		for ms in ch.missions: done += 1 if _done(ms.id) else 0
	var total = 0
	for ch in CAMP.DATA.chapters: total += ch.missions.size()
	m_lbl["mi_STORY MODE"].text = "STORY MODE   %d/%d" % [done, total] if done > 0 else "STORY MODE"
	var e = _daily()
	m_lbl.ev.text = "DAILY  ·  %s · %s · %s  ·  2× CR%s  ▸" % [String(MAPS[e["map"]].name).split(" · ")[0], VARIANTS[e.variant], MODES[e.mode], "  (done)" if String(save.event_day) == e.key else ""]

func _fmt_num(n: int) -> String:
	var s = str(n); var out = ""
	while s.length() > 3: out = "," + s.right(3) + out; s = s.left(s.length() - 3)
	return s + out

# ================================================================= event intro (replaces a loading screen)
# Shown during the countdown, after the map is built: no artificial delay.
var intro: Control
var i_lbl := {}
const TIPS := ["Feather the throttle mid-drift: full power spins RWD cars.", "Light contact keeps your chain. Hard hits halve it, crashes end it.",
	"Tap the e-brake to start a slide, then steer into the corner.", "In Tandem, staying within 6 m of your partner doubles points.",
	"Brake before the corner, not in it. The touge rewards patience.", "Scraping along a wall scores nothing. Keep it clean.",
	"Upgrades help, but each level adds less than the last.", "Wet roads: less grip, earlier lift, smoother hands."]
func _build_intro() -> void:
	intro = PanelContainer.new(); var st = StyleBoxFlat.new(); st.bg_color = Color(INK, 0.9); st.border_width_left = 4; st.border_color = RED
	st.content_margin_left = 26; st.content_margin_right = 26; st.content_margin_top = 18; st.content_margin_bottom = 18
	intro.add_theme_stylebox_override("panel", _comic(st)); intro.set_anchors_preset(Control.PRESET_CENTER_LEFT); intro.position = Vector2(40, -250); intro.custom_minimum_size = Vector2(560, 0)
	intro.mouse_filter = Control.MOUSE_FILTER_IGNORE; hud.add_child(intro)
	var v = VBoxContainer.new(); v.add_theme_constant_override("separation", 6); intro.add_child(v)
	var k = Label.new(); k.add_theme_font_size_override("font_size", 14); k.add_theme_color_override("font_color", MUTED); v.add_child(k); i_lbl.kick = k
	var t = _head("", 38); v.add_child(t); i_lbl.title = t
	var s = _head("", 18, RED); v.add_child(s); i_lbl.sub = s
	var pv = _make_preview(Vector2(508, 220)); v.add_child(pv); i_lbl.prev = pv
	var g = GridContainer.new(); g.columns = 4; g.add_theme_constant_override("h_separation", 18); v.add_child(g)
	for key in ["MODE", "LENGTH", "DIFFICULTY", "RIVALS"]:
		var bx = VBoxContainer.new(); g.add_child(bx)
		var a = Label.new(); a.text = key; a.add_theme_font_size_override("font_size", 12); a.add_theme_color_override("font_color", MUTED); bx.add_child(a)
		var b = Label.new(); b.add_theme_font_size_override("font_size", 18); bx.add_child(b); i_lbl[key] = b
	var car = Label.new(); car.add_theme_font_size_override("font_size", 16); car.add_theme_color_override("font_color", Color("#d6d0c7")); v.add_child(car); i_lbl.car = car
	var tip = Label.new(); tip.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; tip.add_theme_font_size_override("font_size", 16); tip.add_theme_color_override("font_color", MUTED); v.add_child(tip); i_lbl.tip = tip
	var bar = ProgressBar.new(); bar.show_percentage = false; bar.custom_minimum_size = Vector2(0, 5)
	var bb = StyleBoxFlat.new(); bb.bg_color = Color(1, 1, 1, 0.12); var bf = StyleBoxFlat.new(); bf.bg_color = RED
	bar.add_theme_stylebox_override("background", bb); bar.add_theme_stylebox_override("fill", bf); bar.max_value = 3.0; v.add_child(bar); i_lbl.bar = bar

func _show_intro() -> void:
	if intro == null: _build_intro()
	var mn = String(MAPS[map_idx].name).split(" · ")
	var vn: String = VARIANTS[variant]
	i_lbl.kick.text = ("REDLINE RONIN  /  " + (String(mission.get("title", "")).to_upper() if not mission.is_empty() else ("ONLINE ROOM " + room_code if net_on else "EVENT")))
	i_lbl.title.text = mn[0].to_upper()
	i_lbl.sub.text = "%s  ·  %s  ·  %s" % [MODES[mode].to_upper(), vn.to_upper(), mn[1].to_upper() if mn.size() > 1 else ""]
	i_lbl.prev.set_route(_route_data(map_idx, variant, mode))
	var length_m = 0.0
	for i in center.size(): length_m += center[i].distance_to(center[(i + 1) % center.size()])
	i_lbl.MODE.text = MODES[mode]
	i_lbl.LENGTH.text = ("%.1f km · ~%d:%02d" % [length_m * laps / 1000.0, int(length_m * laps / 24.0) / 60, int(length_m * laps / 24.0) % 60]) if mode == 2 else ("free" if free_mode else "%d s" % int(race_len))
	var diff = 1 + (int(mission.ch) if not mission.is_empty() else (1 if vn in ["Wet", "Technical", "Night"] else 0) + (1 if mode == 2 else 0))
	i_lbl.DIFFICULTY.text = "●".repeat(clampi(diff, 1, 5)) + "○".repeat(5 - clampi(diff, 1, 5))
	i_lbl.RIVALS.text = "%d CPU%s" % [bot_count, (" + %d online" % remotes.size()) if remotes.size() > 0 else ""]
	i_lbl.car.text = "Your car:  %s" % CARS[car_idx][1]
	i_lbl.tip.text = "TIP  " + TIPS[randi() % TIPS.size()]
	intro.visible = true

# ================================================================= progression
const TIERS := ["Starter", "Street", "Touge", "Pro", "Legend"]
const STARTERS := ["roadstar", "alpo", "haijin", "yamabiko", "kurogane", "momo"]
const CAR_TIER := {"yamabiko": 0, "kurogane": 0, "roadstar": 0, "alpo": 0, "haijin": 0, "momo": 0,
	"kitsune": 1, "oni": 1, "kumo": 1, "hibana": 1, "hilift": 1, "kazer": 1, "andon": 1,
	"raijin": 2, "tsubame": 2, "saru": 2, "stern": 2, "kazers": 2,
	"kaiju": 3, "ryu": 3, "basalt": 3, "shogun": 3, "inazuma": 3,
	"kasai": 4, "hayabusa": 4, "arashi": 4}
# a tier opens at a driver level and either a story rival OR online races (so offline and
# online players both get there); then each car is bought with credits.
const TIER_REQ := [
	{"lvl": 1, "price": 0},
	{"lvl": 3, "price": 1500},
	{"lvl": 6, "price": 4000, "mission": "c2_6", "online": 3},
	{"lvl": 10, "price": 8000, "mission": "c4_6", "online": 8},
	{"lvl": 14, "price": 15000, "mission": "c7_6", "online": 15, "best": 15000},
]
func _tier(id: String) -> int:
	return int(CAR_TIER.get(id, 1))
func _car_index(id: String) -> int:
	for i in CARS.size():
		if CARS[i][0] == id: return i
	return 0
func _owned(id: String) -> bool:
	return save.owned.has(id)
func _xp_for(L: int) -> int:
	return 150 * L * (L - 1)
func _level() -> int:
	return int(floor((1.0 + sqrt(1.0 + 4.0 * float(save.xp) / 150.0)) * 0.5))
func _req_lines(id: String) -> Array:
	# [[text, met], ...]
	var R: Dictionary = TIER_REQ[_tier(id)]
	var out = [["Driver level %d  (%d)" % [R.lvl, _level()], _level() >= int(R.lvl)]]
	if R.has("mission"):
		var mdone = _done(String(R.mission)); var od = int(save.online_races) >= int(R.online)
		var ch = int(String(R.mission).get_slice("_", 0).substr(1))
		out.append(["Beat chapter %d rival  OR  %d online races (%d)" % [ch, int(R.online), int(save.online_races)], mdone or od])
	if R.has("best"): out.append(["Best score %d  (%d)" % [int(R.best), int(save.best)], int(save.best) >= int(R.best)])
	out.append(["Price %s CR  (%s)" % [_fmt_num(int(R.price)), _fmt_num(int(save.credits))], int(save.credits) >= int(R.price)])
	return out
func _can_buy(id: String) -> bool:
	for l in _req_lines(id):
		if not l[1]: return false
	return true
func _buy_car() -> void:
	var id = String(CARS[car_idx][0])
	if _owned(id) or not _can_buy(id): return
	save.credits = int(save.credits) - int(TIER_REQ[_tier(id)].price)
	var o: Array = save.owned; o.append(id); save.owned = o
	_write_save(); _garage_text(); _menu_text()
	_toast("UNLOCKED  ·  %s" % CARS[car_idx][1], RED); crash_flash = 0.15
func _next_unlock_text() -> String:
	for t in range(1, TIERS.size()):
		for c in CARS:
			if _tier(String(c[0])) == t and not _owned(String(c[0])):
				var R: Dictionary = TIER_REQ[t]
				return "NEXT UNLOCK: %s  ·  %s class, driver level %d" % [String(c[1]).to_upper(), TIERS[t].to_upper(), int(R.lvl)]
	return "ALL CARS OWNED"
func _ensure_owned_car() -> void:
	if not mission.is_empty() and String(mission.get("car", "")) != "": return
	if not _owned(String(CARS[car_idx][0])):
		car_idx = _car_index(String(save.get("last_owned", "roadstar"))); save.car = car_idx; _spawn_car(); _reset_car()
	else: save.last_owned = String(CARS[car_idx][0])

# XP for finishing, winning, driving clean, long drifts and records. Returns a summary line.
func _award_xp(place: int) -> String:
	var lv0 = _level(); var parts = []; var xp = 100
	parts.append("finish +100")
	if net_on: xp += 50; parts.append("online +50"); save.online_races = int(save.online_races) + 1
	var won = place == 1 if mode == 2 else (mode != 1 and place == 1)
	if won: xp += 100; parts.append("win +100")
	if crash_n == 0 and not free_mode: xp += 40; parts.append("clean +40")
	if best_chain >= 1500.0: xp += 40; parts.append("long drift +40")
	if last_newbest: xp += 60; parts.append("record +60")
	if race_assisted and not net_on: xp = int(xp * 0.5); parts.append("assist ×0.5")
	save.xp = int(save.xp) + xp
	var lv1 = _level()
	var s = "+%d XP  (%s)" % [xp, ", ".join(parts)]
	if lv1 > lv0: s += "\nDRIVER LEVEL %d!" % lv1; _toast("DRIVER LEVEL %d" % lv1, RED)
	for c in CARS:
		var id = String(c[0])
		if not _owned(id) and _tier(id) > 0 and _can_buy(id): s += "\nNew car available in the Garage: %s" % c[1]; break
	return s

# ================================================================= rooftop set dressing
# The roof sits on top of a tower in a city block. Everything here is decoration only;
# collisions still come from the map's "obs" circles and the arena edge.
var ground_node: MeshInstance3D
var win_mat: ShaderMaterial
func _window_mat() -> ShaderMaterial:
	if win_mat: return win_mat
	var sh = Shader.new()
	sh.code = """shader_type spatial;
uniform vec3 base : source_color = vec3(0.10, 0.11, 0.14);
uniform vec3 lit : source_color = vec3(1.0, 0.76, 0.46);
uniform float density = 0.33;
varying vec3 wp;
varying vec3 wn;
float h(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }
void vertex() {
	wp = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	wn = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
}
void fragment() {
	ALBEDO = base; ROUGHNESS = 0.85;
	if (abs(wn.y) < 0.5) {
		vec2 uv = vec2(abs(wn.x) > 0.5 ? wp.z : wp.x, wp.y) / vec2(2.4, 3.2);
		vec2 cell = floor(uv); vec2 f = fract(uv);
		float win = step(0.16, f.x) * step(f.x, 0.84) * step(0.22, f.y) * step(f.y, 0.82);
		float on = step(1.0 - density, h(cell + floor(wp.xz * 0.02) * 7.0));
		float cool = step(0.8, h(cell * 3.1));
		ALBEDO = mix(base, vec3(0.04, 0.05, 0.07), win);
		ROUGHNESS = mix(0.85, 0.12, win);
		EMISSION = mix(lit, vec3(0.62, 0.78, 1.0), cool) * win * on * (0.5 + 0.9 * h(cell * 1.7)) * 1.5;
	}
}
"""
	win_mat = ShaderMaterial.new(); win_mat.shader = sh
	return win_mat

func _box(parent: Node3D, sz: Vector3, p: Vector3, col: Color, rough := 0.85, emit := Color(0, 0, 0)) -> MeshInstance3D:
	var mi = MeshInstance3D.new(); var bm = BoxMesh.new(); bm.size = sz; mi.mesh = bm
	var m = StandardMaterial3D.new(); m.albedo_color = col; m.roughness = rough
	if emit != Color(0, 0, 0): m.emission_enabled = true; m.emission = emit; m.emission_energy_multiplier = 2.2
	mi.material_override = m; mi.position = p; parent.add_child(mi)
	return mi

func _decorate_rooftop(M: Dictionary, vname: String) -> void:
	var A = arena; var hA = A * 0.5
	var rng = RandomNumberGenerator.new(); rng.seed = 7331 + variant * 17
	var root = Node3D.new(); track_root.add_child(root)
	# our tower: the roof is its top, its sides show lit windows
	var tower = MeshInstance3D.new(); var tb = BoxMesh.new(); tb.size = Vector3(A + 6.0, 60.0, A + 6.0); tower.mesh = tb
	tower.material_override = _window_mat(); tower.position = Vector3(0, -30.05, 0); root.add_child(tower)
	# parapet wall with a steel cap, plus a gap for the roof access door
	var conc = Color("#5a5c62")
	for side in 4:
		var horiz = side < 2; var sgn = -1.0 if side % 2 == 0 else 1.0
		var sz = Vector3(A + 2.0, 1.1, 0.6) if horiz else Vector3(0.6, 1.1, A + 2.0)
		var pp = Vector3(0, 0.55, sgn * (hA + 0.3)) if horiz else Vector3(sgn * (hA + 0.3), 0.55, 0)
		_box(root, sz, pp, conc, 0.9)
		_box(root, sz + Vector3(0.1, -1.02, 0.1), pp + Vector3(0, 0.56, 0), Color("#8a8f96"), 0.35)
	# painted markings: helipad ring + H in the middle, hatched run-off at the corners
	var paint = Color("#d8d4c8")
	var ring = MeshInstance3D.new(); var tm = TorusMesh.new(); tm.inner_radius = 8.4; tm.outer_radius = 9.0; ring.mesh = tm
	var rm = StandardMaterial3D.new(); rm.albedo_color = paint; rm.roughness = 0.7; ring.material_override = rm
	ring.scale = Vector3(1, 0.02, 1); ring.position.y = 0.03; root.add_child(ring)
	_box(root, Vector3(0.7, 0.02, 6.0), Vector3(-1.8, 0.035, 0), paint, 0.7)
	_box(root, Vector3(0.7, 0.02, 6.0), Vector3(1.8, 0.035, 0), paint, 0.7)
	_box(root, Vector3(3.6, 0.02, 0.7), Vector3(0, 0.035, 0), paint, 0.7)
	for cx in [-1, 1]:
		for cz in [-1, 1]:
			for k in 5:
				var st = _box(root, Vector3(0.45, 0.02, 4.5), Vector3(cx * (hA - 4.0 - k * 1.1), 0.035, cz * (hA - 4.0)), Color("#d9a43a"), 0.7)
				st.rotation.y = PI * 0.25 * cx * cz
	# rooftop structures replace the tyre-stack obstacles (same collision circles)
	for o in M.obs:
		var c = Vector2(o[0], o[1]); var r: float = o[2]
		if r >= 2.5:
			# stair housing / plant room with a door light and an AC unit on top
			var hs = r * 1.5
			_box(root, Vector3(hs, 3.2, hs), Vector3(c.x, 1.6, c.y), Color("#6c6e74"), 0.9)
			_box(root, Vector3(hs * 0.7, 0.9, hs * 0.5), Vector3(c.x, 3.65, c.y), Color("#8b9099"), 0.5)
			_box(root, Vector3(0.9, 1.9, 0.05), Vector3(c.x, 0.95, c.y + hs * 0.5 + 0.03), Color("#33363c"), 0.6)
			_box(root, Vector3(0.3, 0.12, 0.12), Vector3(c.x, 2.15, c.y + hs * 0.5 + 0.08), Color.WHITE, 0.3, Color("#ffd9a0"))
			var dl = OmniLight3D.new(); dl.light_color = Color("#ffd9a0"); dl.light_energy = 1.6; dl.omni_range = 7.0
			dl.position = Vector3(c.x, 2.3, c.y + hs * 0.5 + 0.8); root.add_child(dl)
		else:
			# water tank on a steel frame
			var tk = MeshInstance3D.new(); var cy = CylinderMesh.new(); cy.top_radius = r * 0.85; cy.bottom_radius = r * 0.85; cy.height = 2.6; tk.mesh = cy
			var tkm = StandardMaterial3D.new(); tkm.albedo_color = Color("#9aa3ad"); tkm.metallic = 0.5; tkm.roughness = 0.4; tk.material_override = tkm
			tk.position = Vector3(c.x, 2.4, c.y); root.add_child(tk)
			for lx in [-1, 1]:
				for lz in [-1, 1]: _box(root, Vector3(0.15, 1.1, 0.15), Vector3(c.x + lx * r * 0.55, 0.55, c.y + lz * r * 0.55), Color("#3a3d42"), 0.6)
	# edge clutter outside the driving area: vents, an antenna mast, a billboard frame
	for k in 10:
		var a = rng.randf() * TAU; var e = Vector2(cos(a), sin(a)); var p = e * (hA - 0.9) / maxf(absf(e.x), absf(e.y))
		_box(root, Vector3(0.9, 0.7 + rng.randf() * 0.6, 0.9), Vector3(p.x, 0.45, p.y), Color("#7d8188"), 0.6)
	_box(root, Vector3(0.25, 14.0, 0.25), Vector3(-hA + 1.0, 7.0, hA - 1.0), Color("#3c3f45"), 0.5)
	_box(root, Vector3(0.3, 0.3, 0.3), Vector3(-hA + 1.0, 14.1, hA - 1.0), Color.WHITE, 0.3, Color("#ff2a2a"))
	var bb = _box(root, Vector3(16.0, 6.0, 0.4), Vector3(0, 9.0, hA + 1.6), Color("#1c1d22"), 0.6)
	_box(root, Vector3(15.0, 5.0, 0.1), Vector3(0, 9.0, hA + 1.35), Color("#f0e6d2"), 0.5, Color("#c8b89a") * 0.45)
	for lx in [-6, 6]: _box(root, Vector3(0.3, 6.0, 0.3), Vector3(lx, 3.0, hA + 1.6), Color("#3c3f45"), 0.5)
	# floodlights on two corners light the lot like an event
	for q in [Vector2(-1, -1), Vector2(1, 1)]:
		var fp = q * (hA - 1.0)
		_box(root, Vector3(0.3, 10.0, 0.3), Vector3(fp.x, 5.0, fp.y), Color("#3c3f45"), 0.5)
		var fl = SpotLight3D.new(); fl.light_color = Color("#ffe2b8"); fl.light_energy = 7.0; fl.spot_range = 70.0; fl.spot_angle = 42.0
		fl.shadow_enabled = gfx >= 1; fl.light_volumetric_fog_energy = 0.8
		root.add_child(fl); fl.look_at_from_position(Vector3(fp.x, 10.0, fp.y), Vector3(-fp.x * 0.3, 0, -fp.y * 0.3))
	# the city: one MultiMesh of window-lit blocks, tops mostly below the roof so the view stays open
	var mm = MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D
	var bmesh = BoxMesh.new(); bmesh.size = Vector3.ONE; mm.mesh = bmesh
	var xf: Array = []
	for k in 150:
		var ang = rng.randf() * TAU; var dist = rng.randf_range(A * 0.85, A * 3.2)
		var bp = Vector2(cos(ang), sin(ang)) * dist
		var w = rng.randf_range(10.0, 26.0); var d = rng.randf_range(10.0, 26.0)
		var near = clampf((dist - A * 0.85) / (A * 1.2), 0.0, 1.0)
		var top = rng.randf_range(-28.0, -4.0) if near < 0.35 else rng.randf_range(-20.0, 10.0 + near * 45.0)
		var hgt = top + 60.0
		xf.append(Transform3D(Basis(Vector3.UP, rng.randf() * 0.3).scaled(Vector3(w, hgt, d)), Vector3(bp.x, top - hgt * 0.5, bp.y)))
	mm.instance_count = xf.size()
	for k in xf.size(): mm.set_instance_transform(k, xf[k])
	var city = MultiMeshInstance3D.new(); city.multimesh = mm; city.material_override = _window_mat(); root.add_child(city)
	# a few warm and cool signs on the nearer towers (restrained, not a neon wall)
	for k in 5:
		var ang = TAU * (k + rng.randf() * 0.5) / 5.0; var sp = Vector2(cos(ang), sin(ang)) * (A * 0.95)
		var col = [Color("#ff4b3e"), Color("#ffb347"), Color("#8fd3ff")][k % 3]
		var sg = _box(root, Vector3(1.2, 7.0, 0.3), Vector3(sp.x, -6.0 + rng.randf() * 6.0, sp.y), Color("#111"), 0.5, col)
		sg.rotation.y = -ang + PI * 0.5
		var sl = OmniLight3D.new(); sl.light_color = col; sl.light_energy = 2.0; sl.omni_range = 12.0; sl.position = sg.position + Vector3(0, 0, 0); root.add_child(sl)
	# street far below
	if ground_node:
		ground_node.position.y = -60.0
		(ground_node.material_override as StandardMaterial3D).albedo_color = Color("#15161a")
	# wet variant: puddles that mirror the floodlights
	if vname == "Wet":
		for k in 12:
			var pd = MeshInstance3D.new(); var pc = CylinderMesh.new(); pc.top_radius = rng.randf_range(1.5, 4.0); pc.bottom_radius = pc.top_radius; pc.height = 0.01; pd.mesh = pc
			var pm = StandardMaterial3D.new(); pm.albedo_color = Color(0.06, 0.06, 0.08); pm.roughness = 0.03; pm.metallic_specular = 1.0; pd.material_override = pm
			pd.scale = Vector3(1.0, 1.0, rng.randf_range(0.5, 1.0)); pd.position = Vector3(rng.randf_range(-hA + 5, hA - 5), 0.025, rng.randf_range(-hA + 5, hA - 5)); root.add_child(pd)

# ================================================================= tyre marks, smoke, surfaces
# Marks are segments laid from each wheel's previous position to its current one, so
# they follow the real direction of travel (sideways in a drift). Darker when the tyre slips harder.
var skid_last := {}
func _build_skids() -> void:
	skid_mm = MultiMeshInstance3D.new()
	var mm = MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.use_colors = true
	var q = PlaneMesh.new(); q.size = Vector2(0.26, 1.0)
	var g = Gradient.new(); g.offsets = PackedFloat32Array([0.0, 0.22, 0.5, 0.78, 1.0])
	g.colors = PackedColorArray([Color(1, 1, 1, 0), Color(1, 1, 1, 0.9), Color(1, 1, 1, 0.75), Color(1, 1, 1, 0.9), Color(1, 1, 1, 0)])
	var tex = GradientTexture2D.new(); tex.gradient = g; tex.width = 32; tex.height = 4; tex.fill_from = Vector2(0, 0.5); tex.fill_to = Vector2(1, 0.5)
	var mat = StandardMaterial3D.new(); mat.albedo_texture = tex; mat.albedo_color = Color(0.045, 0.045, 0.05)
	mat.vertex_color_use_as_albedo = true; mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mat.roughness = 0.55
	q.material = mat; mm.mesh = q; mm.instance_count = 6000; mm.visible_instance_count = 0
	skid_mm.multimesh = mm; skid_mm.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(skid_mm)

func _skid_at(key: String, p: Vector3, strength: float) -> void:
	if strength <= 0.05: skid_last.erase(key); return
	if not skid_last.has(key): skid_last[key] = p; return
	var last: Vector3 = skid_last[key]; skid_last[key] = p
	var d = Vector2(p.x - last.x, p.z - last.z); var ln = d.length()
	if ln < 0.08 or ln > 4.0: return
	var mm = skid_mm.multimesh
	var b = Basis(Vector3.UP, atan2(d.x, d.y)) * Basis.from_scale(Vector3(1, 1, ln + 0.06))
	mm.set_instance_transform(skid_i, Transform3D(b, Vector3((p.x + last.x) * 0.5, 0.045 + float(skid_i % 9) * 0.0004, (p.z + last.z) * 0.5)))
	mm.set_instance_color(skid_i, Color(1, 1, 1, clampf(strength, 0.15, 0.85)))
	skid_i = (skid_i + 1) % mm.instance_count
	mm.visible_instance_count = maxi(mm.visible_instance_count, skid_i)

func _skid(p: Vector3) -> void:
	pass   # old per-frame stamp, replaced by _skid_at

func _make_smoke() -> GPUParticles3D:
	var p = GPUParticles3D.new()
	p.amount = 110; p.lifetime = 2.8; p.emitting = false; p.local_coords = false
	p.visibility_aabb = AABB(Vector3(-12, -2, -12), Vector3(24, 10, 24))
	var mat = ParticleProcessMaterial.new()
	mat.direction = Vector3(0, 0.6, 0); mat.spread = 60.0
	mat.initial_velocity_min = 0.8; mat.initial_velocity_max = 2.4
	mat.gravity = Vector3(0, 0.35, 0); mat.damping_min = 1.2; mat.damping_max = 2.0
	mat.scale_min = 1.4; mat.scale_max = 2.6
	mat.angle_min = -180.0; mat.angle_max = 180.0; mat.angular_velocity_min = -20.0; mat.angular_velocity_max = 20.0
	if gfx >= 1: mat.turbulence_enabled = true; mat.turbulence_noise_strength = 0.8; mat.turbulence_noise_scale = 4.0
	var curve = Curve.new(); curve.add_point(Vector2(0, 0.35)); curve.add_point(Vector2(0.4, 1.6)); curve.add_point(Vector2(1, 3.2))
	var ct = CurveTexture.new(); ct.curve = curve; mat.scale_curve = ct
	var grad = Gradient.new(); grad.offsets = PackedFloat32Array([0.0, 0.12, 1.0])
	grad.colors = PackedColorArray([Color(0.92, 0.9, 0.87, 0.0), Color(0.9, 0.89, 0.86, 0.68), Color(0.85, 0.85, 0.86, 0.0)])
	var gt = GradientTexture1D.new(); gt.gradient = grad; mat.color_ramp = gt
	p.process_material = mat
	var q = QuadMesh.new(); q.size = Vector2(1.6, 1.6)
	var qm = StandardMaterial3D.new(); qm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	qm.shading_mode = BaseMaterial3D.SHADING_MODE_PER_PIXEL; qm.diffuse_mode = BaseMaterial3D.DIFFUSE_LAMBERT_WRAP; qm.backlight_enabled = true; qm.backlight = Color(0.6, 0.6, 0.6); qm.vertex_color_use_as_albedo = true   # lit: dark at night, glows in headlights
	qm.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES; qm.billboard_keep_scale = true
	qm.proximity_fade_enabled = true; qm.proximity_fade_distance = 0.6
	var tex = GradientTexture2D.new(); var g2 = Gradient.new(); g2.offsets = PackedFloat32Array([0.0, 0.45, 1.0])
	g2.colors = PackedColorArray([Color(1, 1, 1, 1), Color(1, 1, 1, 0.55), Color(1, 1, 1, 0)])
	tex.gradient = g2; tex.fill = GradientTexture2D.FILL_RADIAL; tex.fill_from = Vector2(0.5, 0.5); tex.fill_to = Vector2(1, 0.5)
	qm.albedo_texture = load("res://fx/smoke_07.png") if ResourceLoader.exists("res://fx/smoke_07.png") else tex
	q.material = qm
	p.draw_pass_1 = q
	return p

# procedural surface detail: one asphalt grain + normal map and one ground variation map,
# projected in world space so every road and lot picks them up without UVs
var asphalt_tex: NoiseTexture2D
var asphalt_nrm: NoiseTexture2D
var ground_tex: NoiseTexture2D
func _surface_textures() -> void:
	if asphalt_tex: return
	var n = FastNoiseLite.new(); n.frequency = 0.06; n.fractal_octaves = 5
	var ramp = Gradient.new(); ramp.set_color(0, Color(0.7, 0.7, 0.72)); ramp.set_color(1, Color(1, 1, 1))
	asphalt_tex = NoiseTexture2D.new(); asphalt_tex.width = 512; asphalt_tex.height = 512; asphalt_tex.seamless = true; asphalt_tex.noise = n; asphalt_tex.color_ramp = ramp
	var n2 = FastNoiseLite.new(); n2.frequency = 0.35; n2.fractal_octaves = 2
	asphalt_nrm = NoiseTexture2D.new(); asphalt_nrm.width = 512; asphalt_nrm.height = 512; asphalt_nrm.seamless = true; asphalt_nrm.noise = n2
	asphalt_nrm.as_normal_map = true; asphalt_nrm.bump_strength = 3.0
	var n3 = FastNoiseLite.new(); n3.frequency = 0.012; n3.fractal_octaves = 4
	var r3 = Gradient.new(); r3.set_color(0, Color(0.68, 0.7, 0.66)); r3.set_color(1, Color(1, 1, 1))
	ground_tex = NoiseTexture2D.new(); ground_tex.width = 512; ground_tex.height = 512; ground_tex.seamless = true; ground_tex.noise = n3; ground_tex.color_ramp = r3

func _surface_detail() -> void:
	_surface_textures()
	for m in [road_mat]:
		if m == null: continue
		m.albedo_texture = asphalt_tex; m.normal_enabled = true; m.normal_texture = asphalt_nrm; m.normal_scale = 0.6
		m.uv1_triplanar = true; m.uv1_world_triplanar = true; m.uv1_scale = Vector3(0.11, 0.11, 0.11)
		m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
	ground_mat.albedo_texture = ground_tex; ground_mat.uv1_triplanar = true; ground_mat.uv1_world_triplanar = true; ground_mat.uv1_scale = Vector3(0.015, 0.015, 0.015)

# ================================================================= body deformation (damage)
# Heavy crashes push the body's vertices in around the impact point (the panels crumple),
# on top of the handling effects. Wheels are left alone. Repaired at the start of each race.
var dent_orig := {}
func _body_meshes(n: Node, out: Array) -> Array:
	if n is Node3D and (String(n.name).begins_with("Roda_") or String(n.name).begins_with("wheel_")): return out
	if n is MeshInstance3D and n.mesh is ArrayMesh: out.append(n)
	for c in n.get_children(): _body_meshes(c, out)
	return out

func _dent(nrm: Vector2, severity: float, record := true) -> void:
	if car_model == null or nrm == Vector2.ZERO: return
	var dir_w = Vector3(-nrm.x, 0, -nrm.y)                       # from car centre towards what it hit
	var dl = car_model.global_transform.basis.inverse() * dir_w; dl.y = 0.0
	if dl.length() < 0.01: return
	dl = dl.normalized()
	_dent_local(dl, severity)
	if record and int(save.dmg_mode) != 2:                       # persistent: replayed when the car is loaded again
		var all: Dictionary = save.dents; var mine: Array = all.get(String(CARS[car_idx][0]), [])
		mine.append([snappedf(dl.x, 0.01), snappedf(dl.z, 0.01), snappedf(severity, 0.1)])
		while mine.size() > 14: mine.pop_front()
		all[String(CARS[car_idx][0])] = mine; save.dents = all

# Impact point on the car's own bounding box (works for every model size), vertices inside the radius
# are pushed inward with a crumple pattern and their normals are bent so the creases catch the light.
func _dent_local(dl: Vector3, severity: float) -> void:
	var bb = _body_aabb(car_model)
	if bb.size == Vector3.ZERO: return
	var c = bb.get_center(); var hx = bb.size.x * 0.5; var hz = bb.size.z * 0.5
	var k = minf(hx / maxf(absf(dl.x), 0.01), hz / maxf(absf(dl.z), 0.01))
	var hit_l = Vector3(c.x + dl.x * k, bb.position.y + bb.size.y * 0.42, c.z + dl.z * k)
	var depth = clampf(0.07 + severity * 0.02, 0.07, 0.26); var R = 0.55 + depth * 3.2
	var targets: Array = _body_meshes(car_model, [])
	for nm in parts_live:
		if is_instance_valid(parts_live[nm]) and parts_live[nm] is MeshInstance3D and not targets.has(parts_live[nm]): targets.append(parts_live[nm])
	for mi in targets:
		if not mi.visible or not (mi.mesh is ArrayMesh): continue
		var src: ArrayMesh = mi.mesh
		if not dent_orig.has(mi): dent_orig[mi] = src
		var rel = car_model.global_transform.affine_inverse() * mi.global_transform
		var hit_m = rel.affine_inverse() * hit_l
		var push = (rel.basis.inverse() * -dl).normalized()
		if not (src.get_aabb().grow(R).has_point(hit_m)): continue
		var am = ArrayMesh.new(); var changed = false
		for si in src.get_surface_count():
			var arr = src.surface_get_arrays(si)
			var vs: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
			var ns = arr[Mesh.ARRAY_NORMAL]
			var has_n = ns != null and (ns as PackedVector3Array).size() == vs.size()
			var nv: PackedVector3Array = ns if has_n else PackedVector3Array()
			for vi in vs.size():
				var v = vs[vi]; var dd = v.distance_to(hit_m)
				if dd < R:
					var w = 1.0 - dd / R; w *= w
					var cr = Vector3(sin(v.x * 23.0 + v.y * 11.0), sin(v.y * 29.0 + v.z * 7.0), sin(v.z * 31.0 + v.x * 5.0))
					vs[vi] = v + push * depth * w * (0.8 + 0.35 * cr.x) + cr * depth * 0.28 * w
					if has_n: nv[vi] = (nv[vi] + cr * 0.9 * w + push * 0.4 * w).normalized()
					changed = true
			arr[Mesh.ARRAY_VERTEX] = vs
			if has_n: arr[Mesh.ARRAY_NORMAL] = nv
			arr[Mesh.ARRAY_TANGENT] = null
			am.add_surface_from_arrays(src.surface_get_primitive_type(si), arr)
			am.surface_set_material(si, src.surface_get_material(si))
		if changed: mi.mesh = am

func _undent() -> void:
	for mi in dent_orig:
		if is_instance_valid(mi): mi.mesh = dent_orig[mi]
	dent_orig.clear()

# ================================================================= minimap
var minimap: Control
func _minimap_start() -> void:
	if minimap == null:
		minimap = _make_preview(Vector2(210, 140)); minimap.set_anchors_preset(Control.PRESET_TOP_RIGHT)
		minimap.position = Vector2(-230, 84); minimap.modulate = Color(1, 1, 1, 0.9); hud.add_child(minimap)
	var d = _route_data(map_idx, variant, mode).duplicate(); d.caption = ""; d.compact = true
	minimap.set_route(d); minimap.visible = true
var mini_t = 0.0
func _minimap_tick(dt: float) -> void:
	if minimap == null or not minimap.visible: return
	mini_t += dt
	if mini_t < 0.05: return
	mini_t = 0.0
	var dots = []
	for b in bots: dots.append([b.p, Color("#b9b3c2"), 3.5])
	for id in remotes: dots.append([remotes[id].p, Color("#ff7ac2"), 4.0])
	dots.append([pos, Color("#f20b36"), 5.0])
	minimap.dots = dots; minimap.queue_redraw()

# ================================================================= scenery scatter (KayKit, CC0)
# Each prop is a single-mesh glTF, so dense scenery is drawn with one MultiMesh per prop:
# hundreds of trees and grass tufts for a handful of draw calls (important on Android).
var _mesh_cache := {}
func _prop_mesh(path: String) -> Array:
	if _mesh_cache.has(path): return _mesh_cache[path]
	var out = [null, 1.0]
	if ResourceLoader.exists(path):
		var inst = (load(path) as PackedScene).instantiate()
		var mi = inst
		if not (inst is MeshInstance3D):
			var found = inst.find_children("*", "MeshInstance3D", true, false)
			mi = found[0] if found.size() > 0 else null
		if mi and mi.mesh: out = [mi.mesh, maxf(mi.mesh.get_aabb().size.y, 0.05)]
		inst.free()
	_mesh_cache[path] = out
	return out

func _scatter(path: String, items: Array, height: float, tint := false) -> void:
	# items: [[Vector2 pos, rot, size_mul], ...]; height = target height in metres
	var pm = _prop_mesh(path)
	if pm[0] == null or items.is_empty(): return
	var mm = MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.mesh = pm[0]; mm.instance_count = items.size()
	var base = height / float(pm[1])
	for k in items.size():
		var it = items[k]; var s = base * float(it[2])
		var sy = s * (1.0 + (sin(float(k) * 12.9898) * 0.5 + 0.5) * 0.25)   # a little taller/shorter, never identical
		mm.set_instance_transform(k, Transform3D(Basis(Vector3.UP, float(it[1])).scaled(Vector3(s, sy, s)), Vector3(it[0].x, 0, it[0].y)))
	var mi = MultiMeshInstance3D.new(); mi.multimesh = mm
	if tint and pm[0].get_surface_count() > 0 and pm[0].surface_get_material(0) is BaseMaterial3D:
		# per-tree colour variation: some yellower, some darker, like a real hillside
		var mt: BaseMaterial3D = (pm[0].surface_get_material(0) as BaseMaterial3D).duplicate()
		mt.vertex_color_use_as_albedo = true; mt.roughness = 0.9; mi.material_override = mt
		mm.use_colors = true
		for k in items.size():
			var r = fmod(abs(sin(float(k) * 78.233) * 43758.5453), 1.0)
			mm.set_instance_color(k, Color(1.0, 1.0, 1.0).lerp(Color(1.12, 1.08, 0.82), r * 0.6).darkened(fmod(r * 7.0, 1.0) * 0.18))
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON if height > 1.5 else GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.visibility_range_end = 260.0 if height > 1.5 else 120.0
	track_root.add_child(mi)

const KK := "res://props/kaykit/"
func _dress_track(M: Dictionary) -> void:
	var snow = String(M.name).to_lower().contains("snow")
	var world = M.get("theme", "") == "world"
	var rng = RandomNumberGenerator.new(); rng.seed = 99 + map_idx
	var trees = ["Tree_Bare_1_A", "Tree_Bare_2_A", "Tree_4_A", "Tree_4_B"] if snow else ["Tree_1_A", "Tree_1_B", "Tree_2_A", "Tree_2_C", "Tree_3_A", "Tree_3_B", "Tree_4_A", "Tree_4_B"]
	var tree_sets = {}; var grass = {}; var bush = {}; var rock = {}
	for t in trees: tree_sets[t] = []
	var m = center.size()
	for i in range(0, m, 2):
		var t = tang[i]; var nrm = Vector2(-t.y, t.x)
		if world and _section(i) != 2: continue
		if i % 6 == 0:
			# clumps of 3–8 trees of one or two species read as natural woodland, not random dots
			var side = 1.0 if rng.randf() < 0.5 else -1.0
			var cc: Vector2 = center[i] + nrm * side * rng.randf_range(ROAD_W * 0.5 + 11.0, ROAD_W * 0.5 + 60.0)
			var sp1 = trees[rng.randi() % trees.size()]; var sp2 = trees[rng.randi() % trees.size()]
			for k in rng.randi_range(3, 8):
				var p: Vector2 = cc + Vector2(rng.randf_range(-9, 9), rng.randf_range(-9, 9))
				if _track_dist(p) > ROAD_W * 0.5 + 8.0: tree_sets[sp1 if rng.randf() < 0.7 else sp2].append([p, rng.randf() * TAU, rng.randf_range(0.75, 1.6)])
		if rng.randf() < 0.35:
			var side2 = 1.0 if rng.randf() < 0.5 else -1.0
			var lone: Vector2 = center[i] + nrm * side2 * rng.randf_range(ROAD_W * 0.5 + 8.0, ROAD_W * 0.5 + 20.0)
			if _track_dist(lone) > ROAD_W * 0.5 + 7.5: tree_sets[trees[rng.randi() % trees.size()]].append([lone, rng.randf() * TAU, rng.randf_range(0.8, 1.2)])
		if not snow:
			for k in 4:   # grass tufts and bushes on the verge, never on the road
				var side2 = 1.0 if rng.randf() < 0.5 else -1.0
				var q: Vector2 = center[i] + t * rng.randf_range(-2, 2) + nrm * side2 * rng.randf_range(ROAD_W * 0.5 + 4.6, ROAD_W * 0.5 + 16.0)
				if _track_dist(q) > ROAD_W * 0.5 + 4.2:
					var key = "Grass_1_A" if k < 3 else ("Bush_2_A" if rng.randf() < 0.5 else "Bush_4_A")
					var dict = grass if k < 3 else bush
					if not dict.has(key): dict[key] = []
					dict[key].append([q, rng.randf() * TAU, rng.randf_range(0.7, 1.4)])
		if i % 10 == 0:
			var rk = ["Rock_1_E", "Rock_3_A", "Rock_1_A"][rng.randi() % 3]
			if not rock.has(rk): rock[rk] = []
			var r: Vector2 = center[i] + nrm * (1.0 if rng.randf() < 0.5 else -1.0) * rng.randf_range(ROAD_W * 0.5 + 7.0, ROAD_W * 0.5 + 30.0)
			if _track_dist(r) > ROAD_W * 0.5 + 6.0: rock[rk].append([r, rng.randf() * TAU, rng.randf_range(0.6, 2.2)])
	for t in tree_sets: _scatter(KK + t + "_Color1.gltf", tree_sets[t], 7.5, true)
	_verge_grass(snow)
	for g in grass: _scatter(KK + g + "_Color1.gltf", grass[g], 0.7)
	for b in bush: _scatter(KK + b + "_Color1.gltf", bush[b], 1.3)
	for r in rock: _scatter(KK + r + "_Color1.gltf", rock[r], 1.8)

func _dress_lot(A: float) -> void:
	# working-yard clutter outside the tyre wall: barrels, pallets, log and parts piles
	var rng = RandomNumberGenerator.new(); rng.seed = 404 + map_idx
	var kinds = ["Fuel_A_Barrels", "Pallet_Wood_Covered_A", "Pallet_Wood", "Wood_Log_Stack", "Parts_Pile_Large", "Fuel_B_Barrel", "Textiles_Stack_Large_Colored"]
	var hs = [1.2, 1.3, 0.3, 1.4, 1.1, 1.1, 1.3]
	var sets = {}
	for k in 46:
		var e = rng.randi() % 4; var u = rng.randf_range(-0.5, 0.5) * A
		var d = A * 0.5 + rng.randf_range(2.5, 9.0)
		var p = [Vector2(u, -d), Vector2(u, d), Vector2(-d, u), Vector2(d, u)][e]
		var ki = rng.randi() % kinds.size()
		if not sets.has(ki): sets[ki] = []
		sets[ki].append([p, rng.randf() * TAU, rng.randf_range(0.8, 1.3)])
	for ki in sets: _scatter(KK + kinds[ki] + ".gltf", sets[ki], hs[ki] * 1.6)
	var trees = {}
	for k in 60:
		var a = rng.randf() * TAU; var r = A * 0.5 + rng.randf_range(14.0, 80.0)
		var t = ["Tree_1_A", "Tree_2_A", "Tree_3_B", "Tree_4_A"][rng.randi() % 4]
		if not trees.has(t): trees[t] = []
		trees[t].append([Vector2(cos(a), sin(a)) * r, rng.randf() * TAU, rng.randf_range(0.8, 1.4)])
	for t in trees: _scatter(KK + t + "_Color1.gltf", trees[t], 7.0)

# ================================================================= car-to-car contact
# Each car is two circles (front and rear axle), which follows the body far better than one
# big circle: no more noses sliding into doors during side-by-side drifts.
const CAR_R := 1.0
const CAR_HALF := 1.2
func _resolve_cars(ap: Vector2, ah: float, bp: Vector2, bh: float) -> Vector2:
	# returns how far to move car A (car B moves the opposite way)
	var fa = Vector2(sin(ah), cos(ah)) * CAR_HALF; var fb = Vector2(sin(bh), cos(bh)) * CAR_HALF
	var best = Vector2.ZERO; var depth = 0.0
	for ca in [ap + fa, ap - fa, ap]:
		for cb in [bp + fb, bp - fb, bp]:
			var d = ca - cb; var l = d.length()
			if l < CAR_R * 2.0 and CAR_R * 2.0 - l > depth:
				depth = CAR_R * 2.0 - l; best = (d / l if l > 0.001 else Vector2(1, 0)) * depth
	return best


# ================================================================= rendering
# All lighting / post / material decisions live here. Presets: 0 Low, 1 Medium, 2 High.
# Forward+ (desktop) gets SSAO, SSR and volumetric fog on Medium/High. The Mobile renderer
# (Android) has none of those, so it relies on what works everywhere: graded lighting,
# soft contact shadows, clear-coat materials, sky reflections and cheap fog.
const GFX_NAMES := ["Low", "Medium", "High"]
var gfx = 2
var road_mat: StandardMaterial3D
var headlights: Array = []
var look := {}
var vignette: ColorRect
var shadow_tex: GradientTexture2D

const LOOKS := {
	# sun colour/energy/elevation/yaw, ambient energy+tint, depth fog, aerial haze, exposure,
	# saturation, contrast, volumetric density (High only), sky energy, headlight energy
	"sunset": {"sun": "#ffc590", "e": 2.0, "el": -17.0, "yaw": -35.0, "amb": 0.55, "ambc": "#7f86b8", "fogd": 0.0030, "hz": 0.35, "exp": 1.0, "sat": 1.04, "con": 1.06, "vol": 0.0025, "skye": 1.0, "head": 1.5},
	"dusk": {"sun": "#ffa9b9", "e": 1.3, "el": -10.0, "yaw": -60.0, "amb": 0.5, "ambc": "#6f6aa8", "fogd": 0.0035, "hz": 0.4, "exp": 1.08, "sat": 1.0, "con": 1.05, "vol": 0.003, "skye": 0.9, "head": 3.0},
	"noon": {"sun": "#fff2dc", "e": 2.6, "el": -58.0, "yaw": -25.0, "amb": 0.7, "ambc": "#9ab4d8", "fogd": 0.0015, "hz": 0.25, "exp": 0.92, "sat": 1.0, "con": 1.04, "vol": 0.0015, "skye": 1.0, "head": 0.0},
	"night": {"sun": "#9fb2ff", "e": 0.3, "el": -45.0, "yaw": 30.0, "amb": 0.22, "ambc": "#2a3a6a", "fogd": 0.0045, "hz": 0.2, "exp": 1.3, "sat": 0.95, "con": 1.08, "vol": 0.005, "skye": 0.6, "head": 7.0},
}

func _apply_look(M: Dictionary, vname: String) -> void:
	var nm = String(M.name).to_lower()
	var tod = "sunset"
	if M.get("night", false): tod = "night"
	elif nm.contains("noon"): tod = "noon"
	elif nm.contains("dusk"): tod = "dusk"
	var wet = vname == "Wet"
	look = LOOKS[tod]
	var L = look
	sun.light_color = Color(L.sun); sun.light_energy = float(L.e) * (0.55 if wet else 1.0)
	sun.rotation_degrees = Vector3(float(L.el), float(L.yaw), 0)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	env.ambient_light_color = Color(L.ambc); env.ambient_light_sky_contribution = 0.6; env.ambient_light_energy = float(L.amb)
	env.reflected_light_source = Environment.REFLECTION_SOURCE_SKY
	env.fog_enabled = true; env.fog_light_color = Color(M.fog); env.fog_sky_affect = 0.25
	env.fog_density = float(L.fogd) * (1.6 if wet else 1.0); env.fog_aerial_perspective = float(L.hz)
	env.tonemap_mode = Environment.TONE_MAPPER_ACES; env.tonemap_exposure = float(L.exp); env.tonemap_white = 6.0
	env.adjustment_enabled = true; env.adjustment_brightness = 1.0
	env.adjustment_saturation = float(L.sat) * (0.9 if wet else 1.0); env.adjustment_contrast = float(L.con) * (1.04 if wet else 1.0)
	env.volumetric_fog_density = float(L.vol) * (1.5 if wet else 1.0); env.volumetric_fog_albedo = Color(M.fog).lightened(0.35)
	env.volumetric_fog_anisotropy = 0.6; env.volumetric_fog_length = 48.0; env.volumetric_fog_sky_affect = 0.0
	env.glow_hdr_threshold = 0.9 if tod == "night" else 1.15
	var sm: ProceduralSkyMaterial = env.sky.sky_material
	sm.sky_energy_multiplier = float(L.skye) * (0.7 if wet else 1.0); sm.sun_angle_max = 25.0; sm.sun_curve = 0.12
	_surface_detail()
	if road_sh: road_sh.set_shader_parameter("wet", 1.0 if wet else 0.0)
	if post_tip_mat: post_tip_mat.emission_energy_multiplier = 2.6 if tod == "night" else (1.2 if tod == "dusk" or wet else 0.3)
	if road_mat:
		road_mat.roughness = 0.12 if wet else 0.85
		road_mat.metallic_specular = 0.65 if wet else 0.4
		road_mat.albedo_color = Color(0.72, 0.72, 0.78) if wet else Color.WHITE
	for h in headlights:
		if is_instance_valid(h): h.light_energy = float(L.head) + (2.0 if wet else 0.0); h.visible = h.light_energy > 0.05
	_apply_quality()

func _apply_quality() -> void:
	var vp = get_viewport()
	# post: restrained glow, ACES set per look
	env.glow_enabled = gfx >= 1; env.glow_intensity = 0.32; env.glow_strength = 0.9; env.glow_bloom = 0.0
	for i in 7: env.set_glow_level(i, i >= 2 and i <= 4)
	# ambient occlusion: subtle, half-res on Medium (Forward+ only)
	env.ssao_enabled = gfx >= 1
	env.ssao_radius = 1.1; env.ssao_intensity = 1.0 if gfx == 2 else 0.8; env.ssao_power = 1.6; env.ssao_detail = 0.35; env.ssao_light_affect = 0.0
	RenderingServer.environment_set_ssao_quality(RenderingServer.ENV_SSAO_QUALITY_MEDIUM if gfx == 2 else RenderingServer.ENV_SSAO_QUALITY_LOW, gfx < 2, 0.5, 2, 50.0, 300.0)
	# reflections: SSR on High, sky/environment reflections everywhere else
	env.ssr_enabled = gfx == 2; env.ssr_max_steps = 40; env.ssr_fade_in = 0.15; env.ssr_fade_out = 2.0; env.ssr_depth_tolerance = 0.3
	RenderingServer.environment_set_ssr_roughness_quality(RenderingServer.ENV_SSR_ROUGHNESS_QUALITY_LOW)
	# volumetric scattering: High only, low-res froxels
	env.volumetric_fog_enabled = gfx >= 1
	env.sdfgi_enabled = gfx == 2; env.sdfgi_cascades = 4; env.sdfgi_min_cell_size = 0.4; env.sdfgi_use_occlusion = true; env.sdfgi_energy = 0.9
	env.ssil_enabled = gfx == 1; env.ssil_radius = 4.0; env.ssil_intensity = 0.8
	RenderingServer.environment_set_volumetric_fog_volume_size(64, 48)
	RenderingServer.environment_set_volumetric_fog_filter_active(true)
	# shadows: distance-based quality, cascades on Medium/High, bias tuned against acne
	sun.shadow_enabled = true; sun.shadow_bias = 0.04; sun.shadow_normal_bias = 1.2; sun.shadow_blur = 1.0 + gfx * 0.5
	sun.directional_shadow_mode = [DirectionalLight3D.SHADOW_ORTHOGONAL, DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS, DirectionalLight3D.SHADOW_PARALLEL_4_SPLITS][gfx]
	sun.directional_shadow_max_distance = [60.0, 90.0, 120.0][gfx]; sun.directional_shadow_blend_splits = gfx == 2
	sun.directional_shadow_fade_start = 0.8
	RenderingServer.directional_shadow_atlas_set_size(2048 if gfx == 0 else 4096, true)
	RenderingServer.directional_soft_shadow_filter_set_quality([RenderingServer.SHADOW_QUALITY_HARD, RenderingServer.SHADOW_QUALITY_SOFT_LOW, RenderingServer.SHADOW_QUALITY_SOFT_MEDIUM][gfx])
	RenderingServer.positional_soft_shadow_filter_set_quality([RenderingServer.SHADOW_QUALITY_HARD, RenderingServer.SHADOW_QUALITY_SOFT_LOW, RenderingServer.SHADOW_QUALITY_SOFT_LOW][gfx])
	# anti-aliasing + resolution
	vp.msaa_3d = Viewport.MSAA_DISABLED if gfx == 0 else Viewport.MSAA_2X
	vp.screen_space_aa = Viewport.SCREEN_SPACE_AA_FXAA if gfx == 0 else Viewport.SCREEN_SPACE_AA_DISABLED
	vp.scaling_3d_scale = [0.8, 0.9 if OS.has_feature("mobile") else 1.0, 1.0][gfx]
	Engine.max_fps = 60
	if vignette: vignette.visible = gfx >= 1
	_rt_look()
	_mobile_quality()
	hq = gfx >= 1

func _build_vignette() -> void:
	vignette = ColorRect.new(); vignette.set_anchors_preset(Control.PRESET_FULL_RECT); vignette.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sh = Shader.new()
	sh.code = "shader_type canvas_item;\nuniform float strength = 0.28;\nvoid fragment() {\n\tvec2 uv = UV - 0.5;\n\tfloat v = smoothstep(0.42, 0.9, length(uv * vec2(1.15, 1.0)) * 1.2);\n\tCOLOR = vec4(0.02, 0.02, 0.05, v * strength);\n}\n"
	var m = ShaderMaterial.new(); m.shader = sh; vignette.material = m
	hud.add_child(vignette); hud.move_child(vignette, 0)

# soft contact shadow: one shared radial texture projected by a Decal under each car
func _contact_shadow(n: Node3D, w := 2.3, l := 4.6) -> void:
	if shadow_tex == null:
		var g = Gradient.new(); g.set_color(0, Color(0, 0, 0, 0.78)); g.set_color(1, Color(0, 0, 0, 0)); g.add_point(0.55, Color(0, 0, 0, 0.5))
		shadow_tex = GradientTexture2D.new(); shadow_tex.gradient = g; shadow_tex.fill = GradientTexture2D.FILL_RADIAL
		shadow_tex.fill_from = Vector2(0.5, 0.5); shadow_tex.fill_to = Vector2(1.0, 0.5); shadow_tex.width = 128; shadow_tex.height = 128
	var d = Decal.new(); d.texture_albedo = shadow_tex; d.size = Vector3(w, 1.2, l); d.position = Vector3(0, 0.45, 0)
	d.upper_fade = 0.2; d.lower_fade = 0.4; d.cull_mask = 1; n.add_child(d)

# car materials: clear-coat paint, rubber tyres, metallic rims, glass, emissive lamps
func _car_dress(n: Node) -> void:
	if n is MeshInstance3D: n.layers = 2      # keeps contact-shadow decals (cull mask 1) off car bodies
	if n is MeshInstance3D and n.mesh:
		for si in n.mesh.get_surface_count():
			var m = n.get_active_material(si)
			if not (m is BaseMaterial3D): continue
			var nm = String(m.resource_name).to_lower()
			var mm: BaseMaterial3D = m.duplicate()
			if nm.begins_with("carroceria") or nm.begins_with("pintura") or nm == "paint" or nm == "accent":
				mm.roughness = 0.42; mm.metallic = 0.18; mm.metallic_specular = 0.55
				mm.clearcoat_enabled = true; mm.clearcoat = 0.7; mm.clearcoat_roughness = 0.12
				if flake_tex: mm.normal_enabled = true; mm.normal_texture = flake_tex; mm.normal_scale = 0.06
			elif nm.begins_with("roda") or nm == "rim":
				mm.metallic = 0.75; mm.roughness = 0.32
			elif nm == "tire":
				mm.metallic = 0.0; mm.roughness = 0.92; mm.metallic_specular = 0.25
			elif nm == "glass":
				mm.roughness = 0.05; mm.metallic = 0.1; mm.metallic_specular = 0.9
			elif nm == "trim":
				mm.roughness = 0.6; mm.metallic = 0.2
			else:
				continue
			n.set_surface_override_material(si, mm)
	for c in n.get_children(): _car_dress(c)

# ---- garage showcase: warm workshop key, cool daylight through the door, glossy floor, dust in a light shaft
var g_set: Node3D
func _build_garage_set() -> void:
	g_set = Node3D.new(); add_child(g_set)
	var fl = MeshInstance3D.new(); var fm = CylinderMesh.new(); fm.top_radius = 7.5; fm.bottom_radius = 7.5; fm.height = 0.03; fm.radial_segments = 48; fl.mesh = fm
	var flm = StandardMaterial3D.new(); flm.albedo_color = Color("#3b3a3d"); flm.roughness = 0.22; flm.metallic_specular = 0.6
	flm.clearcoat_enabled = true; flm.clearcoat = 0.5; flm.clearcoat_roughness = 0.2; fl.material_override = flm; fl.position.y = 0.015; g_set.add_child(fl)
	var key = SpotLight3D.new(); key.light_color = Color("#ffd8a6"); key.light_energy = 9.0; key.spot_range = 14.0; key.spot_angle = 38.0
	key.shadow_enabled = true; key.shadow_bias = 0.05; key.position = Vector3(1.0, 7.0, 1.5); key.rotation_degrees = Vector3(-80, 15, 0); g_set.add_child(key)
	var day = SpotLight3D.new(); day.light_color = Color("#b9d2ff"); day.light_energy = 5.0; day.spot_range = 18.0; day.spot_angle = 30.0
	g_set.add_child(day); day.look_at_from_position(Vector3(-9.0, 5.0, 3.0), g_set.global_position + Vector3(0, 0.6, 0))
	var fill = OmniLight3D.new(); fill.light_color = Color("#ffb87a"); fill.light_energy = 1.2; fill.omni_range = 7.0; fill.position = Vector3(3.0, 1.2, -3.5); g_set.add_child(fill)
	# fake light shaft (cheap additive cone) from the door light
	var shaft = MeshInstance3D.new(); var cm = CylinderMesh.new(); cm.top_radius = 0.5; cm.bottom_radius = 2.4; cm.height = 10.0; cm.cap_top = false; cm.cap_bottom = false; shaft.mesh = cm
	var smat = StandardMaterial3D.new(); smat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; smat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	smat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD; smat.cull_mode = BaseMaterial3D.CULL_DISABLED; smat.albedo_color = Color(0.55, 0.65, 0.85, 0.05)
	smat.proximity_fade_enabled = true; smat.proximity_fade_distance = 1.5
	shaft.material_override = smat; shaft.position = Vector3(-4.6, 3.0, 1.5); shaft.rotation_degrees = Vector3(0, 0, -62); g_set.add_child(shaft)
	# dust motes drifting through the light
	var dust = GPUParticles3D.new(); dust.amount = 140; dust.lifetime = 9.0; dust.preprocess = 9.0
	var pm = ParticleProcessMaterial.new(); pm.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX; pm.emission_box_extents = Vector3(4, 2, 4)
	pm.gravity = Vector3(0, -0.02, 0); pm.initial_velocity_min = 0.02; pm.initial_velocity_max = 0.08; pm.spread = 180.0
	pm.turbulence_enabled = true; pm.turbulence_noise_strength = 0.3; pm.turbulence_noise_speed_random = 0.2
	dust.process_material = pm; dust.position = Vector3(0, 2.4, 0)
	var q = QuadMesh.new(); q.size = Vector2(0.025, 0.025)
	var dm = StandardMaterial3D.new(); dm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; dm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	dm.blend_mode = BaseMaterial3D.BLEND_MODE_ADD; dm.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED; dm.albedo_color = Color(1.0, 0.9, 0.75, 0.35)
	q.material = dm; dust.draw_pass_1 = q; g_set.add_child(dust)

# ================================================================= damage (hard crashes only)
# Light and moderate hits never damage the car. Each heavy crash adds damage (0–1). Effects stay small:
# up to -7% top speed, a slight steering pull and toe-out on the struck side, a lean, and steam from the
# engine bay above 45%. The car is repaired at the start of every race.
var damage = 0.0
var dmg_side = 0.0
var dmg_wheel = ""
var dmg_toe = 0.0
var dmg_smoke: GPUParticles3D
func _take_damage(into: float, nrm: Vector2) -> void:
	if int(save.dmg_mode) == 2: return
	crash_n += 1
	var dd: Dictionary = save.dmg; dd[String(CARS[car_idx][0])] = damage + 0.0; save.dmg = dd
	_dent(nrm, into - HIT_HEAVY + 4.0)
	_break_parts(nrm, into - HIT_HEAVY + 4.0)
	damage = minf(1.0, damage + 0.08 + (into - HIT_HEAVY) * 0.035)
	var right = Vector2(cos(yaw), -sin(yaw)); var fwd = Vector2(sin(yaw), cos(yaw))
	if nrm != Vector2.ZERO:
		var side = -nrm.dot(right); var front = -nrm.dot(fwd)
		dmg_side = clampf(dmg_side + signf(side) * 0.5, -1.0, 1.0)
		dmg_wheel = ("Roda_D" if front >= 0.0 else "Roda_T") + ("E" if side >= 0.0 else "D")
		dmg_toe = signf(side) * damage * 0.09
	_toast("HEAVY CRASH · damage %d%%" % int(damage * 100.0), Color("#f20b36"))
func _repair() -> void:
	_undent(); skid_last.clear()
	var dn: Dictionary = save.dents; dn.erase(String(CARS[car_idx][0])); save.dents = dn
	damage = 0.0; dmg_side = 0.0; dmg_wheel = ""; dmg_toe = 0.0
	if dmg_smoke: dmg_smoke.emitting = false


# ================================================================= anime / manga UI kit
# Same language as the logo: black ink, paper white, one hot red, slanted bold type,
# screen-tone dots, speed lines and hard offset "panel" shadows like a manga page.
const TIER_COL := ["#9c96a3", "#5fb37c", "#8f8cff", "#e8493f", "#d9b45a"]
const TIER_JP := ["スターター", "ストリート", "峠", "プロ", "伝説"]
var tone_mat: ShaderMaterial
func _tone_material() -> ShaderMaterial:
	if tone_mat: return tone_mat
	var sh = Shader.new()
	sh.code = """shader_type canvas_item;
uniform vec4 ink : source_color = vec4(0.85, 0.15, 0.24, 1.0);
uniform float cell = 9.0;
uniform float fade_dir = 1.0;
void fragment() {
	vec2 px = FRAGCOORD.xy;
	vec2 rot = mat2(vec2(0.7071, -0.7071), vec2(0.7071, 0.7071)) * px;
	vec2 g = fract(rot / cell) - 0.5;
	float t = clamp(fade_dir > 0.0 ? UV.x : 1.0 - UV.x, 0.0, 1.0);
	float r = mix(0.05, 0.42, t * t);
	float d = smoothstep(r, r - 0.08, length(g));
	COLOR = vec4(ink.rgb, ink.a * d);
}
"""
	tone_mat = ShaderMaterial.new(); tone_mat.shader = sh
	return tone_mat

func _tone(parent: Control, col: Color, rect_preset: int, alpha := 0.18, right_heavy := true) -> ColorRect:
	var r = ColorRect.new(); r.set_anchors_preset(rect_preset); r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var m: ShaderMaterial = _tone_material().duplicate(); m.set_shader_parameter("ink", Color(col, alpha)); m.set_shader_parameter("fade_dir", 1.0 if right_heavy else -1.0)
	r.material = m; parent.add_child(r); parent.move_child(r, 0)
	return r

# manga panel: dark fill, thin paper keyline, hard red offset shadow
func _comic(sb: StyleBoxFlat, accent := RED) -> StyleBoxFlat:
	sb.border_color = Color(PAPER, 0.85) if sb.border_width_left + sb.border_width_top + sb.border_width_right + sb.border_width_bottom == 0 else sb.border_color
	if sb.border_width_left + sb.border_width_top + sb.border_width_right + sb.border_width_bottom == 0: sb.set_border_width_all(2)
	sb.shadow_color = Color(accent, 0.9); sb.shadow_size = 1; sb.shadow_offset = Vector2(7, 7)
	sb.set_corner_radius_all(0)
	return sb

class SpeedLinesBG extends Control:
	var col := Color(1, 1, 1, 0.05)
	func _draw() -> void:
		var rng = RandomNumberGenerator.new(); rng.seed = 11
		for k in 46:
			var y = rng.randf() * size.y; var x0 = rng.randf() * size.x * 0.4; var ln = rng.randf_range(120, 520)
			draw_line(Vector2(x0, y), Vector2(x0 + ln, y - ln * 0.12), col, rng.randf_range(1.0, 2.5))

class StatBar extends Control:
	var value := 0.5
	var bonus := 0.0
	var col := Color("#d8253c")
	func _draw() -> void:
		var n = 12; var w = (size.x - (n - 1) * 3.0) / n
		for k in n:
			var f = float(k + 1) / n
			var c = Color(1, 1, 1, 0.1)
			if f <= value: c = Color("#ece7df")
			elif f <= value + bonus: c = col
			var x = k * (w + 3.0)
			draw_colored_polygon(PackedVector2Array([Vector2(x + 4, 0), Vector2(x + w + 4, 0), Vector2(x + w, size.y), Vector2(x, size.y)]), c)

# ---- menu dressing: red slash, tone dots, vertical katakana, numbered items
func _dress_menu() -> void:
	var slash = Polygon2D.new(); slash.color = Color(RED, 0.9)
	slash.polygon = PackedVector2Array([Vector2(392, 0), Vector2(430, 0), Vector2(360, 2000), Vector2(322, 2000)])
	menu.add_child(slash); menu.move_child(slash, 0)
	var lines = SpeedLinesBG.new(); lines.set_anchors_preset(Control.PRESET_FULL_RECT); lines.mouse_filter = Control.MOUSE_FILTER_IGNORE; menu.add_child(lines); menu.move_child(lines, 0)
	_tone(menu, RED, Control.PRESET_FULL_RECT, 0.10, false)
	var jp = Label.new(); jp.text = "レ\nッ\nド\nラ\nイ\nン\n・\n浪\n人"; jp.add_theme_font_size_override("font_size", 26)
	jp.add_theme_color_override("font_color", Color(PAPER, 0.16)); jp.position = Vector2(352, 150); jp.mouse_filter = Control.MOUSE_FILTER_IGNORE; jp.visible = false; menu.add_child(jp)
	var k = 1
	for key in m_lbl.keys():
		if String(key).begins_with("mi_"):
			var b: Button = m_lbl[key]
			b.set_meta("num", "%02d" % k); k += 1

func _menu_numbers() -> void:
	return
	for key in m_lbl.keys():
		if String(key).begins_with("mi_"):
			var b: Button = m_lbl[key]
			if b.has_meta("num") and not b.text.begins_with(String(b.get_meta("num"))): b.text = "%s  %s" % [b.get_meta("num"), b.text]

# ---- garage: a manga spec sheet
func _build_garage() -> void:
	garage = Control.new(); garage.set_anchors_preset(Control.PRESET_FULL_RECT); garage.mouse_filter = Control.MOUSE_FILTER_IGNORE; hud.add_child(garage)
	var lines = SpeedLinesBG.new(); lines.set_anchors_preset(Control.PRESET_FULL_RECT); lines.mouse_filter = Control.MOUSE_FILTER_IGNORE; lines.col = Color(1, 1, 1, 0.07); garage.add_child(lines)
	_tone(garage, RED, Control.PRESET_FULL_RECT, 0.12, true)
	var panel = PanelContainer.new(); var ps = StyleBoxFlat.new(); ps.bg_color = Color(INK, 0.93)
	ps.content_margin_left = 22; ps.content_margin_right = 22; ps.content_margin_top = 16; ps.content_margin_bottom = 16
	panel.add_theme_stylebox_override("panel", _comic(ps)); panel.position = Vector2(28, 24); panel.custom_minimum_size = Vector2(470, 0); garage.add_child(panel)
	var v = VBoxContainer.new(); v.add_theme_constant_override("separation", 6); panel.add_child(v)
	var hdr = HBoxContainer.new(); v.add_child(hdr)
	hdr.add_child(_head("GARAGE", 30, RED))
	var jp = Label.new(); jp.text = "  ガレージ"; jp.add_theme_font_size_override("font_size", 18); jp.add_theme_color_override("font_color", MUTED); hdr.add_child(jp)
	var sp = Control.new(); sp.size_flags_horizontal = Control.SIZE_EXPAND_FILL; hdr.add_child(sp)
	var cr = _head("", 20); hdr.add_child(cr); g_lbl.cred = cr
	var h = HBoxContainer.new(); h.add_theme_constant_override("separation", 6); v.add_child(h)
	var pb = _menu_item("◀"); pb.custom_minimum_size = Vector2(44, 64); pb.pressed.connect(func(): _cycle(-1); _garage_text()); h.add_child(pb)
	var nv = VBoxContainer.new(); nv.size_flags_horizontal = Control.SIZE_EXPAND_FILL; nv.add_theme_constant_override("separation", -4); h.add_child(nv)
	var nm = _head("", 30); nm.clip_text = true; nv.add_child(nm); g_lbl.name = nm
	var sub = Label.new(); sub.add_theme_font_size_override("font_size", 15); sub.add_theme_color_override("font_color", MUTED); nv.add_child(sub); g_lbl.sub = sub
	var nb = _menu_item("▶"); nb.custom_minimum_size = Vector2(44, 64); nb.pressed.connect(func(): _cycle(1); _garage_text()); h.add_child(nb)
	# class stamp
	var stamp = PanelContainer.new(); var ss = StyleBoxFlat.new(); ss.bg_color = Color(0, 0, 0, 0); ss.set_border_width_all(3)
	ss.content_margin_left = 10; ss.content_margin_right = 10; ss.content_margin_top = 2; ss.content_margin_bottom = 2
	stamp.add_theme_stylebox_override("panel", ss); stamp.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN; stamp.rotation_degrees = -4.0; v.add_child(stamp); g_lbl.stamp = stamp; g_lbl.sstyle = ss
	var stl = _head("", 18); stamp.add_child(stl); g_lbl.stamp_t = stl
	# stat bars: white = base, red = what your upgrades add
	for row in [["POWER", "pw"], ["TOP SPEED", "ts"], ["GRIP", "gr"], ["STEERING", "st"]]:
		var r = HBoxContainer.new(); v.add_child(r)
		var l = Label.new(); l.text = row[0]; l.custom_minimum_size = Vector2(110, 0); l.add_theme_font_size_override("font_size", 14); l.add_theme_color_override("font_color", MUTED); r.add_child(l)
		var bar = StatBar.new(); bar.custom_minimum_size = Vector2(250, 14); bar.size_flags_vertical = Control.SIZE_SHRINK_CENTER; r.add_child(bar); g_lbl["bar_" + row[1]] = bar
		var val = Label.new(); val.add_theme_font_size_override("font_size", 14); val.custom_minimum_size = Vector2(60, 0); val.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT; r.add_child(val); g_lbl["val_" + row[1]] = val
	var feel = Label.new(); feel.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; feel.add_theme_font_size_override("font_size", 15); feel.add_theme_color_override("font_color", Color("#d6d0c7")); v.add_child(feel); g_lbl.feel = feel
	v.add_child(_head("TUNING", 18, RED))
	for k in UPG.size():
		var b = _menu_item(UPG[k][0]); b.add_theme_font_size_override("font_size", 18); b.custom_minimum_size = Vector2(0, 40)
		var kk = k; b.pressed.connect(func(): _buy_upgrade(kk)); v.add_child(b); g_lbl["u%d" % k] = b
	v.add_child(_head("STYLE", 18, RED))
	var sh = HBoxContainer.new(); sh.add_theme_constant_override("separation", 6); v.add_child(sh)
	for it in [["stance", "Stance"], ["glow", "Underglow"], ["tint", "Tint"]]:
		var key = String(it[0])
		var sb2 = _menu_item(it[1]); sb2.add_theme_font_size_override("font_size", 15); sb2.custom_minimum_size = Vector2(0, 38); sb2.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		sb2.pressed.connect(func(): _set_style(key, (int(_style().get(key, 0)) + 1) % [3, GLOWS.size(), 3][["stance", "glow", "tint"].find(key)]); _garage_text()); sh.add_child(sb2); g_lbl["sty_" + key] = sb2
	var rq = Label.new(); rq.add_theme_font_size_override("font_size", 15); rq.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; v.add_child(rq); g_lbl.req = rq
	var hb2 = HBoxContainer.new(); hb2.add_theme_constant_override("separation", 8); v.add_child(hb2)
	var buy = _menu_item("BUY", true); buy.size_flags_horizontal = Control.SIZE_EXPAND_FILL; buy.pressed.connect(_buy_car); hb2.add_child(buy); g_lbl.buy = buy
	var bk = _menu_item("BACK"); bk.size_flags_horizontal = Control.SIZE_EXPAND_FILL; bk.pressed.connect(_close_garage); hb2.add_child(bk)
	# big slanted car number on the right, like a magazine feature page
	var big = _head("", 120, Color(PAPER, 0.08)); big.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT); big.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	big.grow_vertical = Control.GROW_DIRECTION_BEGIN; big.position = Vector2(-40, -20); big.mouse_filter = Control.MOUSE_FILTER_IGNORE; garage.add_child(big); g_lbl.big = big

func _garage_text() -> void:
	if garage == null: return
	var c: Array = CARS[car_idx]; var id = String(c[0]); var L = _upg_levels(id); var own = _owned(id); var t = _tier(id)
	var base: Array = CARS[car_idx]
	g_lbl.cred.text = "%s CR" % _fmt_num(int(save.credits))
	g_lbl.name.text = String(c[1]).to_upper()
	g_lbl.sub.text = "%s  ·  %s  ·  %d / %d" % [TIER_JP[t], "FR" if c[7] == "RWD" else "AWD", car_idx + 1, CARS.size()]
	g_lbl.stamp_t.text = ("%s CLASS" % TIERS[t].to_upper()) + ("" if own else "  ·  LOCKED")
	g_lbl.stamp_t.add_theme_color_override("font_color", Color(TIER_COL[t])); g_lbl.sstyle.border_color = Color(TIER_COL[t])
	var rows = [["pw", float(base[3]), float(spec[3]), 23.0, "%d hp" % int(float(spec[3]) * 9.0)], ["ts", float(base[4]), float(spec[4]), 64.0, "%d km/h" % int(float(spec[4]) * 3.6)],
		["gr", float(base[5]), float(spec[5]), 13.0, "%.1f" % float(spec[5])], ["st", float(base[6]), float(spec[6]), 3.4, "%.2f" % float(spec[6])]]
	for r in rows:
		var bar: StatBar = g_lbl["bar_" + r[0]]
		bar.value = clampf(r[1] / r[3], 0.05, 1.0); bar.bonus = clampf((r[2] - r[1]) / r[3], 0.0, 1.0); bar.queue_redraw()
		g_lbl["val_" + r[0]].text = r[4]
	var H = _handling(c)
	var feel = []
	if float(H.resp) >= 1.1: feel.append("sharp turn-in")
	elif float(H.resp) <= 0.95: feel.append("heavy, stable")
	if float(H.slide) < 0.95: feel.append("loose and playful")
	elif float(H.slide) > 1.05: feel.append("grippy, hard to unstick")
	if eprof.turbo: feel.append("turbo lag, then a shove")
	if feel.is_empty(): feel.append("balanced, easy to read")
	g_lbl.feel.text = "Feel: " + ", ".join(feel) + "."
	for k in UPG.size():
		var lv = L[k]; var pips = "■".repeat(lv) + "□".repeat(UPG_MAX - lv)
		g_lbl["u%d" % k].text = "%s  %s  +%d%%   %s" % [UPG[k][0].to_upper(), pips, int(_upg_gain(k, lv) * 100.0), "MAX" if lv >= UPG_MAX else "%s CR" % _fmt_num(_upg_cost(lv))]
		g_lbl["u%d" % k].disabled = not own
	g_lbl.big.text = "%02d" % (car_idx + 1)
	var sty = _style()
	g_lbl.sty_stance.text = "Stance: " + ["stock", "low", "slammed"][int(sty.get("stance", 0))]
	g_lbl.sty_glow.text = "Glow: " + ["off", "pink", "blue", "green", "amber", "white"][int(sty.get("glow", 0))]
	g_lbl.sty_tint.text = "Tint: " + ["clear", "smoke", "limo"][int(sty.get("tint", 0))]
	g_lbl.buy.visible = not own; g_lbl.req.visible = not own
	if not own:
		var tx = ""
		for l in _req_lines(id): tx += ("✓ " if l[1] else "✗ ") + l[0] + "\n"
		g_lbl.req.text = tx.strip_edges()
		g_lbl.buy.disabled = not _can_buy(id); g_lbl.buy.text = ("BUY  ·  %s CR" % _fmt_num(int(TIER_REQ[t].price))) if _can_buy(id) else "LOCKED"

# ================================================================= road surface shader + verge grass
const ROAD_SHADER := """shader_type spatial;
uniform sampler2D grain : source_color, repeat_enable, filter_linear_mipmap_anisotropic;
uniform sampler2D grain_n : hint_normal, repeat_enable, filter_linear_mipmap_anisotropic;
uniform float wet = 0.0;
varying vec3 wp;
float h(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float vn(vec2 p) {
	vec2 i = floor(p); vec2 f = fract(p); f = f * f * (3.0 - 2.0 * f);
	return mix(mix(h(i), h(i + vec2(1, 0)), f.x), mix(h(i + vec2(0, 1)), h(i + vec2(1, 1)), f.x), f.y);
}
float fbm(vec2 p) { return vn(p) * 0.55 + vn(p * 2.1) * 0.3 + vn(p * 4.3) * 0.15; }
void vertex() { wp = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz; }
void fragment() {
	float u = UV.x; float v = UV.y;
	vec2 g = wp.xz * 0.12;
	vec3 asph = vec3(0.165, 0.17, 0.18) * (0.72 + 0.55 * texture(grain, g).r);
	asph *= mix(1.0, 0.8, smoothstep(0.6, 0.64, fbm(wp.xz * 0.03)));            // patched repairs
	asph = mix(asph, asph * vec3(1.08, 1.05, 1.0), smoothstep(0.55, 0.7, fbm(wp.xz * 0.011 + 7.0)) * 0.6);   // sun-faded areas
	float lane = exp(-pow((u - 0.5) / 0.2, 2.0));
	asph *= 1.0 - 0.28 * lane * (0.6 + 0.4 * fbm(wp.xz * 0.25));                // rubbered-in racing line
	asph *= 1.0 - 0.12 * (1.0 - smoothstep(0.0, 0.08, min(u, 1.0 - u)));          // dirt at the edges
	float edge = step(0.035, u) * step(u, 0.06) + step(0.94, u) * step(u, 0.965);
	float dash = step(abs(u - 0.5), 0.011) * step(fract(v / 9.0), 0.55);
	float paint = clamp(edge + dash, 0.0, 1.0) * (0.55 + 0.45 * smoothstep(0.25, 0.6, fbm(wp.xz * 0.9)));
	vec3 pc = mix(vec3(0.88, 0.87, 0.82), vec3(0.92, 0.74, 0.28), dash);
	vec3 col = mix(asph, pc, paint);
	float crack = smoothstep(0.018, 0.0, abs(fbm(wp.xz * 0.16) - 0.5)) * (1.0 - paint);
	col *= 1.0 - 0.45 * crack;
	float puddle = wet * smoothstep(0.56, 0.64, fbm(wp.xz * 0.045 + 3.1));
	ALBEDO = col * mix(1.0, 0.68, wet) * (1.0 - 0.2 * puddle);
	ROUGHNESS = mix(mix(0.9, 0.62, paint), mix(0.16, 0.32, paint), wet);
	ROUGHNESS = mix(ROUGHNESS, 0.02, puddle);
	SPECULAR = 0.5;
	NORMAL_MAP = texture(grain_n, g * 2.0).rgb;
	NORMAL_MAP_DEPTH = mix(0.7, 0.25, wet) * (1.0 - puddle) + crack * 0.6;
}
"""
var road_sh: ShaderMaterial
func _road_surface(m: int) -> void:
	_surface_textures()
	var st = SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var dist = 0.0
	for i in m:
		var j = (i + 1) % m
		var seg = center[i].distance_to(center[j])
		var na = Vector2(-tang[i].y, tang[i].x); var nb = Vector2(-tang[j].y, tang[j].x)
		var hw = ROAD_W * 0.5
		var q = [[center[i] - na * hw, Vector2(0, dist)], [center[j] - nb * hw, Vector2(0, dist + seg)], [center[j] + nb * hw, Vector2(1, dist + seg)],
			[center[i] - na * hw, Vector2(0, dist)], [center[j] + nb * hw, Vector2(1, dist + seg)], [center[i] + na * hw, Vector2(1, dist)]]
		for e in q:
			st.set_uv(e[1]); st.set_normal(Vector3.UP); st.add_vertex(Vector3(e[0].x, 0.025, e[0].y))
		dist += seg
	st.generate_tangents()
	var road = MeshInstance3D.new(); road.mesh = st.commit()
	if road_sh == null:
		var sh = Shader.new(); sh.code = ROAD_SHADER
		road_sh = ShaderMaterial.new(); road_sh.shader = sh
	road_sh.set_shader_parameter("grain", asphalt_tex); road_sh.set_shader_parameter("grain_n", asphalt_nrm)
	road.material_override = road_sh; track_root.add_child(road)

# grass clumps: tapered blades in one tiny mesh, swaying in the wind, drawn with chunked MultiMeshes
var grass_mesh: ArrayMesh
var grass_mat: ShaderMaterial
func _grass_assets() -> void:
	if grass_mesh: return
	var st = SurfaceTool.new(); st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var rng = RandomNumberGenerator.new(); rng.seed = 5
	for k in 7:
		var a = rng.randf() * TAU; var off = Vector3(rng.randf_range(-0.18, 0.18), 0, rng.randf_range(-0.18, 0.18))
		var w = rng.randf_range(0.05, 0.09); var hgt = rng.randf_range(0.35, 0.7); var lean = Vector3(cos(a), 0, sin(a)) * rng.randf_range(0.05, 0.18)
		var side = Vector3(-sin(a), 0, cos(a)) * w
		var p0 = off - side; var p1 = off + side; var tip = off + lean + Vector3(0, hgt, 0)
		for e in [[p0, 0.0], [p1, 0.0], [tip, 1.0]]:
			st.set_uv(Vector2(0.5, e[1])); st.set_normal(Vector3(0, 1, 0)); st.add_vertex(e[0])
	grass_mesh = st.commit()
	var sh = Shader.new()
	sh.code = """shader_type spatial;
render_mode cull_disabled;
uniform vec3 base_col : source_color = vec3(0.16, 0.26, 0.1);
uniform vec3 tip_col : source_color = vec3(0.55, 0.66, 0.28);
void vertex() {
	vec3 w = (MODEL_MATRIX * vec4(0.0, 0.0, 0.0, 1.0)).xyz;
	float s = sin(TIME * 1.7 + w.x * 0.31 + w.z * 0.23) * 0.09 * UV.y * UV.y;
	VERTEX.x += s; VERTEX.z += s * 0.6;
}
void fragment() {
	ALBEDO = mix(base_col, tip_col, UV.y) * COLOR.rgb;
	ROUGHNESS = 0.85; SPECULAR = 0.2;
	BACKLIGHT = vec3(0.25, 0.3, 0.1) * UV.y;
}
"""
	grass_mat = ShaderMaterial.new(); grass_mat.shader = sh

func _verge_grass(snow: bool) -> void:
	if snow: return
	_grass_assets()
	var m = center.size(); var rng = RandomNumberGenerator.new(); rng.seed = 31 + map_idx
	var per = [6, 11, 16][gfx]
	var chunk = 40
	for c0 in range(0, m, chunk):
		var mm = MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.use_colors = true; mm.mesh = grass_mesh
		var xf = []; var cols = []
		for i in range(c0, mini(c0 + chunk, m)):
			var t = tang[i]; var nrm = Vector2(-t.y, t.x)
			for k in per:
				var side = 1.0 if k % 2 == 0 else -1.0
				var d = ROAD_W * 0.5 + 3.1 + pow(rng.randf(), 1.6) * 13.0
				var p = center[i] + t * rng.randf_range(-1.6, 1.6) + nrm * side * d
				if _track_dist(p) < ROAD_W * 0.5 + 3.0: continue
				var s = rng.randf_range(0.7, 1.5) * (1.25 if d > ROAD_W * 0.5 + 9.0 else 1.0)
				xf.append(Transform3D(Basis(Vector3.UP, rng.randf() * TAU).scaled(Vector3(s, s * rng.randf_range(0.8, 1.3), s)), Vector3(p.x, 0, p.y)))
				var dry = rng.randf()
				cols.append(Color(1.0 + dry * 0.25, 1.0 + dry * 0.1, 0.85 + dry * 0.1).darkened(rng.randf() * 0.15))
		if xf.is_empty(): continue
		mm.instance_count = xf.size()
		for k in xf.size(): mm.set_instance_transform(k, xf[k]); mm.set_instance_color(k, cols[k])
		var mi = MultiMeshInstance3D.new(); mi.multimesh = mm; mi.material_override = grass_mat
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; mi.visibility_range_end = 110.0; mi.visibility_range_end_margin = 15.0
		mi.visibility_range_fade_mode = GeometryInstance3D.VISIBILITY_RANGE_FADE_SELF
		track_root.add_child(mi)

# ================================================================= knockable cones and tyre stacks
# Lightweight custom physics (the cars aren't rigid bodies, so this stays cheap and predictable):
# each prop has a 2D velocity, a hop, spin and a tip-over angle; resting props cost one distance check.
var props_dyn: Array = []
func _dyn_place(ps: PackedScene, p: Vector2, ry: float, s: float, r: float, mass: float, cone := false) -> void:
	if ps == null: return
	var n: Node3D = ps.instantiate(); n.position = Vector3(p.x, 0, p.y); n.rotation.y = ry; n.scale = Vector3.ONE * s
	track_root.add_child(n)
	props_dyn.append({"n": n, "o": p, "oy": ry, "p": p, "v": Vector2.ZERO, "h": 0.0, "vh": 0.0, "yaw": ry, "spin": 0.0, "tilt": 0.0, "tilt_t": 0.0,
		"tdir": 0.0, "r": r, "m": mass, "cone": cone, "rest": true})

func _reset_props() -> void:
	for pr in props_dyn:
		pr.p = pr.o; pr.v = Vector2.ZERO; pr.h = 0.0; pr.vh = 0.0; pr.yaw = pr.oy; pr.spin = 0.0; pr.tilt = 0.0; pr.tilt_t = 0.0; pr.rest = true
		if is_instance_valid(pr.n): pr.n.position = Vector3(pr.o.x, 0, pr.o.y); pr.n.rotation = Vector3(0, pr.oy, 0)

func _kick_prop(pr: Dictionary, n: Vector2, carv: Vector2) -> void:
	var sp = carv.length()
	var into = maxf(carv.dot(-n), 0.0) + 1.0
	pr.v += (n * into * 1.3 + carv * 0.45) / float(pr.m)
	pr.vh = maxf(float(pr.vh), sp * 0.16 / float(pr.m) + 0.8)
	pr.spin = randf_range(-1.0, 1.0) * sp * 0.5 / float(pr.m)
	if pr.cone and sp > 4.0: pr.tilt_t = PI * 0.5; pr.tdir = 1.0 if randf() < 0.5 else -1.0
	elif not pr.cone and sp > 14.0: pr.tilt_t = randf_range(0.3, 1.3)
	pr.rest = false

func _step_props(dt: float) -> void:
	if props_dyn.is_empty(): return
	var cars = [[pos, vel, 1.35]]
	for b in bots: cars.append([b.p, Vector2(sin(b.h), cos(b.h)) * b.v, 1.35])
	for pr in props_dyn:
		if not is_instance_valid(pr.n): continue
		for c in cars:
			var d: Vector2 = pr.p - c[0]; var rr = float(pr.r) + float(c[2])
			if d.length_squared() < rr * rr and float(pr.h) < 1.2:
				var dl = maxf(d.length(), 0.01); var n = d / dl
				pr.p = c[0] + n * rr
				if c[1].length() > 0.5:
					_kick_prop(pr, n, c[1])
					if c[0] == pos:
						vel *= 1.0 - 0.015 * float(pr.m)             # cones barely slow you, tyre stacks do
						if not pr.cone: _impact(minf(c[1].length() * 0.25, HIT_LIGHT - 0.5), -n)
		if pr.rest: continue
		pr.p += pr.v * dt
		pr.vh -= 22.0 * dt; pr.h += pr.vh * dt
		if pr.h <= 0.0:
			pr.h = 0.0
			pr.vh = -pr.vh * 0.32 if absf(pr.vh) > 2.0 else 0.0
			pr.v *= maxf(0.0, 1.0 - dt * (4.5 if pr.cone else 3.2))
			pr.spin *= maxf(0.0, 1.0 - dt * 4.0)
		pr.yaw += pr.spin * dt
		pr.tilt = lerpf(pr.tilt, pr.tilt_t, clampf(dt * 7.0, 0, 1))
		# props for one pile also push each other a little
		if arena > 0.0:
			var lim = arena * 0.5 + 6.0
			pr.p = pr.p.clamp(Vector2(-lim, -lim), Vector2(lim, lim))
		pr.n.position = Vector3(pr.p.x, pr.h + (0.12 if pr.cone and pr.tilt > 1.0 else 0.0), pr.p.y)
		pr.n.rotation = Vector3(pr.tilt * (pr.tdir if pr.cone else 1.0), pr.yaw, 0.0)
		if pr.v.length() < 0.05 and pr.h <= 0.0 and absf(pr.spin) < 0.05 and absf(pr.tilt - pr.tilt_t) < 0.02: pr.rest = true

# a wall hit shoves the nearby tyre wall a little
func _nudge_props(at: Vector2, n: Vector2, power: float) -> void:
	for pr in props_dyn:
		if pr.p.distance_to(at) < 4.0:
			_kick_prop(pr, -n, -n * power * 0.6)

# ================================================================= roadside dressing for the passes
# Reflector posts every few metres (they glow at night), log and pallet piles at the farm-side
# corners, and knockable cone sets and tyre stacks marking the tight hairpins.
var post_tip_mat: StandardMaterial3D
func _dress_roadside(M: Dictionary) -> void:
	var m = center.size(); var rng = RandomNumberGenerator.new(); rng.seed = 77 + map_idx
	# reflector posts (one MultiMesh for the posts, one for the reflective tips)
	var post = BoxMesh.new(); post.size = Vector3(0.12, 1.0, 0.12)
	var tip = BoxMesh.new(); tip.size = Vector3(0.13, 0.18, 0.13)
	var pmat = StandardMaterial3D.new(); pmat.albedo_color = Color("#e9e6df"); pmat.roughness = 0.6; post.material = pmat
	post_tip_mat = StandardMaterial3D.new(); post_tip_mat.albedo_color = Color("#ff7a2a"); post_tip_mat.emission_enabled = true
	post_tip_mat.emission = Color("#ff6a1a"); post_tip_mat.emission_energy_multiplier = 0.3; tip.material = post_tip_mat
	var xs = []
	for i in range(0, m, 5):
		var t = tang[i]; var nrm = Vector2(-t.y, t.x)
		for sd in [-1.0, 1.0]:
			var p = center[i] + nrm * sd * (ROAD_W * 0.5 + 3.3)
			xs.append(Vector3(p.x, 0.5, p.y))
	for pair in [[post, 0.0], [tip, 0.42]]:
		var mm = MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.mesh = pair[0]; mm.instance_count = xs.size()
		for k in xs.size(): mm.set_instance_transform(k, Transform3D(Basis(), xs[k] + Vector3(0, pair[1], 0)))
		var mi = MultiMeshInstance3D.new(); mi.multimesh = mm; mi.visibility_range_end = 160.0; track_root.add_child(mi)
	# hairpins: cones on the apex, tyre stacks on the outside
	var cone: PackedScene = load("res://props/cone_transito.glb"); var tyres: PackedScene = load("res://props/pneus_pilha_3.glb")
	var last = -99
	for i in range(0, m, 2):
		var turn = tang[(i - 8 + m) % m].cross(tang[(i + 8) % m])
		if absf(turn) < 0.45 or i - last < 40: continue
		last = i
		var t = tang[i]; var nrm = Vector2(-t.y, t.x); var inner = 1.0 if turn > 0 else -1.0
		for k in 4:
			var j = (i + (k - 1) * 3 + m) % m; var nj = Vector2(-tang[j].y, tang[j].x)
			_dyn_place(cone, center[j] + nj * inner * (ROAD_W * 0.5 - 0.6), rng.randf() * TAU, 1.2, 0.35, 0.6, true)
		for k in 3:
			var j2 = (i + (k - 1) * 4 + m) % m; var nj2 = Vector2(-tang[j2].y, tang[j2].x)
			_dyn_place(tyres, center[j2] + nj2 * -inner * (ROAD_W * 0.5 + 1.9), rng.randf() * TAU, 1.3, 0.85, 3.0)
	# farm-side piles: logs and pallets in a few clearings
	var piles = {}
	for i in range(0, m, 37):
		var t = tang[i]; var nrm = Vector2(-t.y, t.x); var sd = 1.0 if rng.randf() < 0.5 else -1.0
		var c = center[i] + nrm * sd * (ROAD_W * 0.5 + rng.randf_range(7.0, 12.0))
		if _track_dist(c) < ROAD_W * 0.5 + 6.0: continue
		for k in rng.randi_range(2, 4):
			var kind = ["Wood_Log_Stack", "Pallet_Wood", "Pallet_Wood_Covered_A", "Fuel_B_Barrel"][rng.randi() % 4]
			if not piles.has(kind): piles[kind] = []
			piles[kind].append([c + Vector2(rng.randf_range(-3, 3), rng.randf_range(-3, 3)), rng.randf() * TAU, rng.randf_range(0.8, 1.2)])
	for kind in piles: _scatter(KK + kind + ".gltf", piles[kind], 1.5)

# low-lying mist pockets (FogVolume, Forward+ Medium/High only; ignored on mobile/web)
func _mist(M: Dictionary, vname: String) -> void:
	var nm = String(M.name).to_lower()
	var night = M.get("night", false) or vname == "Night"
	if not (night or vname == "Wet" or nm.contains("dusk") or nm.contains("snow")): return
	var m = center.size(); var rng = RandomNumberGenerator.new(); rng.seed = 5 + map_idx
	var fm = FogMaterial.new(); fm.density = 0.06 if vname == "Wet" else 0.045; fm.albedo = Color(0.8, 0.84, 0.92); fm.height_falloff = 0.6; fm.edge_fade = 0.6
	for i in range(0, m, maxi(1, m / 14)):
		var fv = FogVolume.new(); fv.shape = RenderingServer.FOG_VOLUME_SHAPE_ELLIPSOID
		fv.size = Vector3(rng.randf_range(30, 55), 3.0, rng.randf_range(30, 55)); fv.material = fm
		var p = center[i] + Vector2(-tang[i].y, tang[i].x) * rng.randf_range(-12, 12)
		fv.position = Vector3(p.x, 0.6, p.y); track_root.add_child(fv)

# ================================================================= accounts, cloud saves, ranked ladder (Supabase)
# Guest account on first launch (anonymous sign-in), optional email to keep it across devices.
# The save syncs both ways (newest wins, owned cars/story merge as a union). Ranked rating only
# changes through the server function report_match after an online race.
const SB_URL := "https://vcxzcfqqkvulgqslkzvn.supabase.co"
const SB_KEY := "sb_publishable_IpQSIx6rLeuuUBu5yrQ6Bw_MxbBPotK"
const RANKS := [[0, "Rookie"], [1100, "Street"], [1250, "Touge"], [1400, "Pro"], [1600, "Legend"]]
var sb_token := ""
var sb_uid := ""
var profile := {}
var ladder: Array = []

func _rank_name(r: int) -> String:
	var n = RANKS[0][1]
	for k in RANKS:
		if r >= int(k[0]): n = k[1]
	return n

func _sbreq(method: int, path: String, body = null, auth := true) -> Dictionary:
	var h = HTTPRequest.new(); add_child(h); h.timeout = 12.0
	var hd = ["apikey: " + SB_KEY, "Content-Type: application/json", "Prefer: return=representation,resolution=merge-duplicates"]
	if auth and sb_token != "": hd.append("Authorization: Bearer " + sb_token)
	var err = h.request(SB_URL + path, hd, method, "" if body == null else JSON.stringify(body))
	if err != OK: h.queue_free(); return {"ok": false}
	var r = await h.request_completed
	h.queue_free()
	var parsed = JSON.parse_string((r[3] as PackedByteArray).get_string_from_utf8())
	return {"ok": int(r[1]) >= 200 and int(r[1]) < 300, "code": int(r[1]), "data": parsed}

func _cloud_start() -> void:
	var rt = String(save.get("sb_refresh", ""))
	var res = {}
	if rt != "": res = await _sbreq(HTTPClient.METHOD_POST, "/auth/v1/token?grant_type=refresh_token", {"refresh_token": rt}, false)
	if not res.get("ok", false): res = await _sbreq(HTTPClient.METHOD_POST, "/auth/v1/signup", {"data": {"name": String(save.name)}}, false)
	if not res.get("ok", false) or not (res.data is Dictionary): push_warning("cloud: offline"); return
	sb_token = String(res.data.get("access_token", "")); save.sb_refresh = String(res.data.get("refresh_token", ""))
	sb_uid = String(res.data.get("user", {}).get("id", "")); save.sb_email = String(res.data.get("user", {}).get("email", ""))
	_write_save()
	await _sbreq(HTTPClient.METHOD_POST, "/rest/v1/profiles", {"user_id": sb_uid, "name": String(save.name).left(16)})
	await _cloud_pull()
	_fetch_profile(); _fetch_ladder()

func _cloud_pull() -> void:
	var r = await _sbreq(HTTPClient.METHOD_GET, "/rest/v1/saves?user_id=eq." + sb_uid + "&select=data,version")
	if not r.ok or not (r.data is Array) or r.data.is_empty(): _cloud_push(); return
	var remote: Dictionary = r.data[0].data
	if int(r.data[0].version) > int(save.get("cloud_ver", 0)):
		for k in ["credits", "xp", "best", "online_races"]: save[k] = maxi(int(save[k]), int(remote.get(k, 0)))
		for k in ["owned", "camp", "seen"]:
			var u: Array = save[k].duplicate()
			for x in remote.get(k, []):
				if not u.has(x): u.append(x)
			save[k] = u
		var up: Dictionary = save.up
		for id in remote.get("up", {}):
			var a = up.get(id, [0, 0, 0]); var b = remote.up[id]
			up[id] = [maxi(int(a[0]), int(b[0])), maxi(int(a[1]), int(b[1])), maxi(int(a[2]), int(b[2]))]
		save.up = up; save.cloud_ver = int(r.data[0].version); _write_save(); _menu_text()
	_cloud_push()

var _push_busy := false
func _cloud_push() -> void:
	if sb_uid == "" or _push_busy: return
	_push_busy = true
	var d = {}
	for k in ["credits", "xp", "best", "online_races", "owned", "camp", "seen", "up", "car", "name"]: d[k] = save[k]
	save.cloud_ver = int(save.get("cloud_ver", 0)) + 1
	await _sbreq(HTTPClient.METHOD_POST, "/rest/v1/saves", {"user_id": sb_uid, "data": d, "version": int(save.cloud_ver), "updated_at": Time.get_datetime_string_from_system(true) + "Z"})
	_push_busy = false

func _fetch_profile() -> void:
	if sb_uid == "": return
	var r = await _sbreq(HTTPClient.METHOD_GET, "/rest/v1/profiles?user_id=eq." + sb_uid)
	if r.ok and r.data is Array and not r.data.is_empty(): profile = r.data[0]; _menu_text()

func _fetch_ladder() -> void:
	var r = await _sbreq(HTTPClient.METHOD_GET, "/rest/v1/profiles?select=name,rating,races,wins&races=gt.0&order=rating.desc&limit=50")
	if r.ok and r.data is Array: ladder = r.data; _net_lobby_text()

func _report_ranked(place: int, field: int) -> void:
	if sb_uid == "": return
	var before = int(profile.get("rating", 1000))
	var r = await _sbreq(HTTPClient.METHOD_POST, "/rest/v1/rpc/report_match", {"placement": place, "field": field, "score": int(score)})
	if r.ok and r.data is Dictionary:
		profile = r.data; var d = int(profile.rating) - before
		_toast("RANKED %s%d  ·  %d  %s" % ["+" if d >= 0 else "", d, int(profile.rating), _rank_name(int(profile.rating)).to_upper()], RED)
		_fetch_ladder()

# email upgrade: keeps the same account (and rating) on any device
func _cloud_link_email(email: String, pw: String) -> void:
	var r = await _sbreq(HTTPClient.METHOD_PUT, "/auth/v1/user", {"email": email, "password": pw})
	_toast("Check your email to confirm" if r.ok else "Could not link that email", RED)

func _cloud_login(email: String, pw: String) -> void:
	var r = await _sbreq(HTTPClient.METHOD_POST, "/auth/v1/token?grant_type=password", {"email": email, "password": pw}, false)
	if not r.ok: _toast("Sign-in failed", RED); return
	sb_token = String(r.data.access_token); save.sb_refresh = String(r.data.refresh_token); sb_uid = String(r.data.user.id); save.cloud_ver = 0
	_write_save(); await _cloud_pull(); _fetch_profile(); _toast("Signed in · progress synced", RED)

var acct_panel: PanelContainer
func _open_account() -> void:
	if acct_panel == null:
		acct_panel = PanelContainer.new(); var st = StyleBoxFlat.new(); st.bg_color = Color(INK, 0.96)
		st.content_margin_left = 20; st.content_margin_right = 20; st.content_margin_top = 14; st.content_margin_bottom = 14
		acct_panel.add_theme_stylebox_override("panel", _comic(st)); acct_panel.set_anchors_preset(Control.PRESET_CENTER)
		acct_panel.custom_minimum_size = Vector2(520, 0); acct_panel.position = Vector2(-260, -220); hud.add_child(acct_panel)
		var v = VBoxContainer.new(); v.add_theme_constant_override("separation", 6); acct_panel.add_child(v)
		v.add_child(_head("ACCOUNT", 26, RED))
		var info = Label.new(); info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; info.add_theme_font_size_override("font_size", 16); v.add_child(info); acct_panel.set_meta("info", info)
		var nm = LineEdit.new(); nm.placeholder_text = "Driver name"; nm.text = String(save.name); nm.max_length = 16; v.add_child(nm)
		var em = LineEdit.new(); em.placeholder_text = "Email (to keep progress on other devices)"; v.add_child(em)
		var pw = LineEdit.new(); pw.placeholder_text = "Password (8+ characters)"; pw.secret = true; v.add_child(pw)
		var h = HBoxContainer.new(); v.add_child(h)
		var b1 = _menu_item("SAVE NAME"); b1.pressed.connect(func(): save.name = nm.text.strip_edges().left(16); _write_save(); _sbreq(HTTPClient.METHOD_PATCH, "/rest/v1/profiles?user_id=eq." + sb_uid, {"name": String(save.name)}); _toast("Name saved")); h.add_child(b1)
		var b2 = _menu_item("LINK EMAIL"); b2.pressed.connect(func(): _cloud_link_email(em.text.strip_edges(), pw.text)); h.add_child(b2)
		var b3 = _menu_item("SIGN IN"); b3.pressed.connect(func(): _cloud_login(em.text.strip_edges(), pw.text)); h.add_child(b3)
		var bk = _menu_item("CLOSE", true); bk.pressed.connect(func(): acct_panel.visible = false); v.add_child(bk)
		acct_panel.visible = false
	acct_panel.visible = true
	var r = int(profile.get("rating", 1000))
	acct_panel.get_meta("info").text = "%s\nRank: %s · rating %d · %d races · %d wins\n%s" % [
		"Signed in as " + String(save.get("sb_email", "")) if String(save.get("sb_email", "")) != "" else "Guest account (progress is backed up online; link an email to use it on other devices)",
		_rank_name(r), r, int(profile.get("races", 0)), int(profile.get("wins", 0)), "Online" if sb_uid != "" else "Offline: will sync when connected"]


# ================================================================= working car lights + bounce light
# Lamp lenses are placed from the body's bounds (works for every model), drawn emissive so they bloom,
# and backed by real lights: low beams + DRL glow at the front, tail/brake + reverse at the back,
# amber fog lamps as the accessory set. Bounce: SDFGI on High, screen-space GI on Medium.
var lamp_mats := {}
var tail_light: OmniLight3D
func _lamp_mat(key: String, col: Color, e: float) -> StandardMaterial3D:
	var m = StandardMaterial3D.new(); m.albedo_color = col.darkened(0.3); m.emission_enabled = true; m.emission = col
	m.emission_energy_multiplier = e; m.roughness = 0.15; m.metallic_specular = 1.0; m.clearcoat_enabled = true; m.clearcoat_roughness = 0.05
	return m

func _body_aabb(n: Node3D) -> AABB:
	var box = AABB(); var first = true
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		if not mi.visible or mi.mesh == null: continue
		var nm = String(mi.name)
		if nm.begins_with("Roda_") or nm.begins_with("wheel_") or nm == "Sombra": continue
		var b = (n.global_transform.affine_inverse() * mi.global_transform) * mi.mesh.get_aabb()
		box = b if first else box.merge(b); first = false
	return box

func _car_lamps(holder: Node3D, model: Node3D, player: bool) -> Dictionary:
	# Every car model has its own lamp materials (Farol = headlight, Lanterna = tail, Luz = extra/indicator;
	# light/tail on the hand-built cars). Making those materials emissive lights the real lamp shapes.
	var out = {"head": [], "tail": [], "fog": [], "rev": []}
	for mi in model.find_children("*", "MeshInstance3D", true, false):
		if mi.mesh == null: continue
		for si in mi.mesh.get_surface_count():
			var m = mi.get_active_material(si)
			if not (m is BaseMaterial3D): continue
			var nm = String(m.resource_name).to_lower(); var key = ""
			if nm.begins_with("farol") or nm == "light": key = "head"
			elif nm.begins_with("lanterna") or nm == "tail": key = "tail"
			elif nm.begins_with("luz"): key = "fog"
			if key == "": continue
			var mm: BaseMaterial3D = m.duplicate()
			mm.emission_enabled = true
			mm.emission = {"head": Color("#fff1d6"), "tail": Color("#ff1414"), "fog": Color("#ffb347")}[key]
			if mm.albedo_texture: mm.emission_texture = mm.albedo_texture       # glow follows the painted lens detail
			mm.emission_energy_multiplier = 1.5; mm.roughness = 0.1; mm.clearcoat_enabled = true; mm.clearcoat_roughness = 0.03
			mi.set_surface_override_material(si, mm); out[key].append(mm)
	var bb = _body_aabb(model)
	if player and bb.size != Vector3.ZERO:
		var rz = bb.position.z; var fz = bb.end.z; var y = bb.position.y + bb.size.y * 0.42
		tail_light = OmniLight3D.new(); tail_light.light_color = Color("#ff2020"); tail_light.omni_range = 5.0; tail_light.light_energy = 0.6
		tail_light.position = Vector3(0, y, rz - 0.4); holder.add_child(tail_light)
		if not out.fog.is_empty():
			var fl = SpotLight3D.new(); fl.light_color = Color("#ffb347"); fl.light_energy = 1.2; fl.spot_range = 14.0; fl.spot_angle = 50.0
			fl.position = Vector3(0, bb.position.y + 0.3, fz); fl.rotation = Vector3(-0.25, PI, 0); fl.light_volumetric_fog_energy = 2.0; holder.add_child(fl); out.foglight = fl
	return out

func _set_lamps(arr: Array, e: float) -> void:
	for m in arr: m.emission_energy_multiplier = e

var my_lamps := {}
func _lamps_tick(brake: float, vf: float) -> void:
	if my_lamps.is_empty(): return
	var night = float(look.get("head", 1.5)) > 2.5; var wet = VARIANTS[variant] == "Wet"
	_set_lamps(my_lamps.head, 0.0 if broken_lamps.has("head") else (4.0 if night or wet else 1.2))
	_set_lamps(my_lamps.tail, 0.0 if broken_lamps.has("tail") else (1.8 if night else 0.9) + brake * 4.0 + (2.0 if vf < -0.5 else 0.0))   # brake + reverse
	_set_lamps(my_lamps.fog, 3.0 if night or wet else 0.5)
	if my_lamps.has("foglight"): my_lamps.foglight.visible = night or wet
	if tail_light: tail_light.light_energy = 0.4 + brake * 1.8 + (0.4 if night else 0.0)

# ================================================================= free roam: Kanagawa Bay (harbour → town → mountain)
# One loop road through three districts. Points of interest come from POIS (data, not code):
# drive into a marker, stop, and press Enter / A / tap to open its activities.
const KENNEY := "res://props/city/"
const POIS := [
	{"id": "shop", "name": "Ishikawa Motors", "jp": "石川モータース", "at": 0.36, "side": 1, "col": "#ffb347", "who": "gen",
	 "acts": [["Full repair", "repair_full", 0], ["Garage & tuning", "garage", 0], ["Talk to Gen", "talk", 0]]},
	{"id": "ramen", "name": "Taku's Ramen", "jp": "ラーメン", "at": 0.46, "side": -1, "col": "#ff6a3a", "who": "taku",
	 "acts": [["Delivery run (kei truck)", "delivery", 0], ["Talk to Taku", "talk", 0]]},
	{"id": "konbini", "name": "Konbini", "jp": "コンビニ", "at": 0.54, "side": 1, "col": "#7fd3ff", "who": "",
	 "acts": [["Hear a rumour", "rumour", 0], ["Car-park challenge", "challenge", 0]]},
	{"id": "petrol", "name": "Petrol station", "jp": "ガソリン", "at": 0.6, "side": -1, "col": "#5fb37c", "who": "",
	 "acts": [["Quick patch-up (300 CR)", "repair_quick", 300], ["Car wash", "wash", 50]]},
	{"id": "rest", "name": "Mountain rest stop", "jp": "峠の休憩所", "at": 0.8, "side": 1, "col": "#8f8cff", "who": "ren",
	 "acts": [["Time trial: Myogi", "trial", 0], ["Talk to Ren", "talk", 0]]},
	{"id": "scrap", "name": "Daichi's scrapyard", "jp": "解体屋", "at": 0.06, "side": -1, "col": "#d98b4a", "who": "daichi",
	 "acts": [["Budget repair (used panels, 500 CR)", "repair_budget", 500], ["Talk to Daichi", "talk", 0]]},
	{"id": "harbour", "name": "Harbour meet", "jp": "港の集い", "at": 0.17, "side": 1, "col": "#e8493f", "who": "mika",
	 "acts": [["Join the meet (Harbor Docks)", "meet", 0], ["Tandem with Mika", "tandem", 0], ["Talk to Mika", "talk", 0]]},
	{"id": "hq", "name": "Syndicate HQ", "jp": "シンジケート", "at": 0.27, "side": -1, "col": "#d9b45a", "who": "hana",
	 "acts": [["Crew event (Rooftop Lot)", "hq_event", 0], ["Story mode", "story", 0], ["Talk to Hana", "talk", 0]]},
]
const TALK := {
	"gen": ["Bring her back in one piece. Or at least in pieces I can find.", "The Roadstar's still the best teacher in this shop.", "Rain tonight. Good. Rain tells the truth about your hands."],
	"taku": ["New sticker! It's you, but cooler.", "If the soup spills, the delivery doesn't count. Tradition.", "I'm thinking of naming the truck. Is 'Turbo Two' too much?"],
	"ren": ["...The top hairpin is greasy tonight.", "Brake once.", "Drive the downhill again. Slower in."],
	"daichi": ["That panel came off a wagon from 1987. Treat it kindly.", "Used parts have stories. So do used drivers.", "Rushing a repair is how you get a second repair."],
	"mika": ["Crane bay's still yours. Don't get comfortable.", "The meet starts when the security guard falls asleep.", "Follow me. If you can."],
	"hana": ["Sign here, here, and here. Kidding. Mostly.", "The Syndicate's numbers are up. Thanks to you. Don't let it go to your head.", "Taku sold stickers to the sponsor. I'm still deciding how I feel."],
}
const RUMOURS := ["Someone's been seen drifting the snow pass in a kei truck. At night. Backwards.", "The harbour guard has a soft spot for Roadstars.",
	"There's a white car on Usui that only shows up when it rains.", "Daichi got a wagon in that nobody's allowed to touch.", "A guy in a black helmet buys canned coffee here at 4 a.m. Never says a word."]

func _section(i: int) -> int:
	var f = float(i) / maxf(1.0, center.size())
	return 0 if f < 0.3 else (1 if f < 0.62 else 2)

func _kenney(path: String, p: Vector2, ry: float, s: float) -> void:
	_place(load(KENNEY + path) if ResourceLoader.exists(KENNEY + path) else null, p, ry, s)

var pois_live: Array = []
func _build_world() -> void:
	var m = center.size(); var rng = RandomNumberGenerator.new(); rng.seed = 2001
	_poi_prepare()
	var shops = ["com/building-a.glb", "com/building-c.glb", "com/building-e.glb", "com/building-g.glb", "com/building-i.glb", "com/building-k.glb", "com/building-m.glb"]
	var towers = ["com/building-skyscraper-a.glb", "com/building-skyscraper-c.glb"]
	var works = ["ind/building-a.glb", "ind/building-d.glb", "ind/building-h.glb", "ind/building-l.glb"]
	var boxes = ["ind/shipping-container-a.glb", "ind/shipping-container-b.glb", "ind/shipping-container-c.glb"]
	for i in range(0, m, 7):
		var t = tang[i]; var nrm = Vector2(-t.y, t.x); var sec = _section(i); var ry = atan2(t.x, t.y)
		for sd in [-1.0, 1.0]:
			var d = ROAD_W * 0.5 + rng.randf_range(10.0, 16.0)
			var p = center[i] + nrm * sd * d
			if _track_dist(p) < ROAD_W * 0.5 + 8.0 or _poi_block(p): continue
			if sec == 0:      # harbour: warehouses, container stacks, tanks
				if rng.randf() < 0.45:
					for h in rng.randi_range(1, 3): _kenney(boxes[rng.randi() % 3], p + Vector2(0, 0), ry + PI * 0.5 * rng.randi_range(0, 1), 3.0); p += Vector2(0, 0)
				else: _kenney(works[rng.randi() % works.size()], p + nrm * sd * 6.0, ry + (PI if sd < 0 else 0.0), 9.0)
			elif sec == 1:    # town: shopfronts facing the road, taller blocks behind
				_kenney(shops[rng.randi() % shops.size()], p + nrm * sd * 4.0, ry + (PI * 0.5 if sd > 0 else -PI * 0.5), 9.0)
				if rng.randf() < 0.25: _kenney(towers[rng.randi() % 2], p + nrm * sd * 30.0, rng.randf() * TAU, 9.0)
		# power poles and wires along town and harbour roads, street lights in town
		if sec != 2 and i % 14 == 0:
			_kenney("road/electricity-pole.glb", center[i] + nrm * (ROAD_W * 0.5 + 5.0), ry, 9.0)
		if sec == 1 and i % 21 == 0:
			_kenney("road/light-square.glb", center[i] - nrm * (ROAD_W * 0.5 + 4.0), ry + PI * 0.5, 7.0)
	# harbour landmarks: water tower, chimneys, tanks
	for k in 6:
		var i = int(m * rng.randf_range(0.02, 0.28)); var nrm = Vector2(-tang[i].y, tang[i].x)
		_kenney(["ind/water-tower.glb", "ind/chimney-large.glb", "ind/detail-tank-large.glb"][k % 3], center[i] + nrm * (ROAD_W * 0.5 + rng.randf_range(35, 60)) * (1 if k % 2 else -1), 0.0, 9.0)
	# points of interest
	pois_live.clear()
	for P in _all_pois():
		var pr = _poi_pos(P); var nrm: Vector2 = pr[1]; var c: Vector2 = pr[2]
		_poi_model(P, nrm, c)
		var mk = MeshInstance3D.new(); var cy = CylinderMesh.new(); cy.top_radius = 4.5; cy.bottom_radius = 4.5; cy.height = 0.05; mk.mesh = cy
		var mm = StandardMaterial3D.new(); mm.albedo_color = Color(Color(P.col), 0.35); mm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mm.emission_enabled = true; mm.emission = Color(P.col); mm.emission_energy_multiplier = 1.6; mm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mk.material_override = mm; mk.position = Vector3(c.x, 0.06, c.y); track_root.add_child(mk)
		var lb = Label3D.new(); lb.text = "???" if _poi_locked(P) else "%s\n%s" % [P.jp, String(P.name).to_upper()]; lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		lb.font_size = 64; lb.pixel_size = 0.012; lb.outline_size = 14; lb.modulate = Color(P.col); lb.no_depth_test = true; lb.position = Vector3(c.x, 5.5, c.y); track_root.add_child(lb)
		var lt = OmniLight3D.new(); lt.light_color = Color(P.col); lt.light_energy = 2.5; lt.omni_range = 12.0; lt.position = Vector3(c.x, 3.0, c.y); track_root.add_child(lt)
		pois_live.append({"P": P, "c": c})

var poi_here := {}
var poi_panel: PanelContainer
func _poi_tick() -> void:
	if MAPS[map_idx].get("theme", "") != "world" or state != S.RACE or not free_mode: poi_here = {}; return
	var near = {}
	for pl in pois_live:
		var dd = pos.distance_to(pl.c)
		if dd < 30.0: _poi_discover(pl.P)
		if dd < 5.5 and vel.length() < 4.0: near = pl
	if near != poi_here:
		poi_here = near
		if not near.is_empty(): _toast("%s  ·  %s" % [near.P.name, {"kb": "press Enter", "pad": "press Start", "touch": "tap the screen"}[input_dev]], Color(near.P.col))

func _poi_open() -> void:
	if poi_here.is_empty(): return
	var P: Dictionary = poi_here.P
	if _poi_locked(P): _toast("Nothing here for you yet. Keep following the story.", MUTED); return
	if String(P.id) == "shop" and save.camp.has("c7_6") and not save.seen.has("homecoming"):
		var hs: Array = save.seen; hs.append("homecoming"); save.seen = hs; _write_save()
		_story_play(_homecoming_lines(), 0, "THE LAST RONIN", "Homecoming", func(): pass); return
	if not _open_now(String(P.id)):
		_toast("%s is closed · opens %02d:00" % [P.name, int(POI_HOURS[String(P.id)][0]) % 24], RED); return
	if poi_panel: poi_panel.queue_free()
	poi_panel = PanelContainer.new(); var st = StyleBoxFlat.new(); st.bg_color = Color(INK, 0.95)
	st.content_margin_left = 18; st.content_margin_right = 18; st.content_margin_top = 12; st.content_margin_bottom = 12
	poi_panel.add_theme_stylebox_override("panel", _comic(st, Color(P.col))); poi_panel.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
	poi_panel.position = Vector2(-460, -160); poi_panel.custom_minimum_size = Vector2(420, 0); hud.add_child(poi_panel)
	var v = VBoxContainer.new(); poi_panel.add_child(v)
	v.add_child(_head(String(P.name).to_upper(), 26, Color(P.col)))
	var info = Label.new(); info.add_theme_font_size_override("font_size", 15); info.add_theme_color_override("font_color", MUTED)
	info.text = "Car condition: %d%%\n%s" % [int((1.0 - damage) * 100.0), _part_list_text()]; v.add_child(info)
	for a in _weekly_acts(P) + P.acts:
		var b = _menu_item(a[0]); b.add_theme_font_size_override("font_size", 18); b.custom_minimum_size = Vector2(0, 42)
		var act = String(a[1]); var cost = int(a[2]); b.pressed.connect(func(): _poi_do(P, act, cost)); v.add_child(b)
	var x = _menu_item("LEAVE", true); x.pressed.connect(func(): poi_panel.queue_free(); poi_panel = null); v.add_child(x)
	vel = Vector2.ZERO

func _poi_do(P: Dictionary, act: String, cost: int) -> void:
	if cost > 0 and int(save.credits) < cost: _toast("Need %d CR" % cost, RED); return
	save.credits = int(save.credits) - cost
	var close = true
	match act:
		"repair_full":
			var price = int(damage * 2000.0)
			if int(save.credits) < price: _toast("Full repair costs %d CR" % price, RED); return
			save.credits = int(save.credits) - price; var np = _repair_parts(false); _repair(); _toast("Gen fixed her up · -%d CR%s" % [price, (" · %d panels refitted" % np) if np > 0 else ""], Color(P.col))
		"repair_quick": damage = maxf(0.0, damage - 0.35); _toast("Patched up. Not pretty, but it drives.", Color(P.col))
		"repair_budget":
			var keep = damage * 0.25; var np2 = _repair_parts(true); damage = keep; _toast("Used panels fitted (%d). Paint doesn't quite match. Drift missile spec." % np2, Color(P.col))
		"wash": _toast("Clean car, clean lines.", Color(P.col))
		"garage": _enter_menu(); _open_garage()
		"story": _enter_menu(); _open_career()
		"talk":
			var lines: Array = TALK.get(String(P.who), ["..."])
			_story_play([[String(P.who), lines[randi() % lines.size()], "neutral", _poi_art(P)]], 0, String(P.name).to_upper(), String(P.name), func(): pass)
		"rumour": _story_play([["narrator", RUMOURS[randi() % RUMOURS.size()], "neutral", _poi_art(P)]], 0, String(P.name).to_upper(), "Rumours", func(): pass)
		"delivery": _quick_event(2, 0, 0, "haijin")
		"challenge": _quick_event(map_idx, 5, 0, "")
		"trial": _quick_event(3, 0, 2, "")
		"meet": _quick_event(0, 0, 0, "")
		"tandem": _quick_event(0, 2, 1, "")
		"hq_event": _quick_event(1, 0, 0, "")
		_:
			if _poi_extra(P, act): return
	save.clock = clock_min
	var dd: Dictionary = save.dmg; dd[String(CARS[car_idx][0])] = damage; save.dmg = dd
	_write_save()
	if close and poi_panel: poi_panel.queue_free(); poi_panel = null

func _quick_event(mi: int, vi: int, md: int, loan: String) -> void:
	if poi_panel: poi_panel.queue_free(); poi_panel = null
	free_mode = false; mission = {}; mode = md; variant = vi; map_idx = mi
	if loan != "":
		if loaner_prev < 0: loaner_prev = car_idx
		car_idx = _car_index(loan); _spawn_car()
	_load_map(); _start_race()

func _free_roam() -> void:
	for i in MAPS.size():
		if MAPS[i].get("theme", "") == "world": map_idx = i
	free_mode = true; mode = 0; mission = {}; variant = 4 if randf() < 0.3 else 0; _was_night = true
	_load_map(); bot_count = 0; _start_race()

func _restore_damage() -> void:
	var d = float(save.dmg.get(String(CARS[car_idx][0]), 0.0))
	if d > 0.05 and int(save.dmg_mode) != 2:
		damage = d
		var old: Array = save.dents.get(String(CARS[car_idx][0]), [])
		for dt3 in old: _dent_local(Vector3(float(dt3[0]), 0.0, float(dt3[1])).normalized(), float(dt3[2]))
		if old.is_empty() and d > 0.3: _dent(Vector2(0, -1).rotated(-yaw), 6.0 * d)

func _cycle_dmg_mode() -> void:
	save.dmg_mode = (int(save.dmg_mode) + 1) % 3; _write_save(); _menu_text()

# ================================================================= Maastricht (Binnenstad + Wyck)
# Laid out from the real city plan (not to exact scale): Markt → Wilhelminabrug → Wyck quay →
# Stationsplein → Wycker Brugstraat → Sint Servaasbrug → Maasboulevard → Onze Lieve Vrouweplein →
# Helpoort → Sint Pieterstraat → Vrijthof → Grote Staat → Markt. World units = metres / 2.
const MAAS_BRICK := ["#7a3b2a", "#8a4a35", "#6e3326", "#9a5a40", "#e9e2d2", "#d8cfb8", "#cdbb8e", "#5b5f66"]
func _gable_house(root: Node3D, p: Vector2, ry: float, w: float, d: float, h: float, col: Color, rng: RandomNumberGenerator) -> void:
	var b = MeshInstance3D.new(); var bm = BoxMesh.new(); bm.size = Vector3(w, h, d); b.mesh = bm
	var m = StandardMaterial3D.new(); m.albedo_color = col; m.roughness = 0.9; b.material_override = m
	b.position = Vector3(p.x, h * 0.5, p.y); b.rotation.y = ry; root.add_child(b)
	# steep slate roof (prism) with the gable facing the street, typical of the old town
	var r = MeshInstance3D.new(); var pm = PrismMesh.new(); pm.size = Vector3(w, h * 0.45, d); r.mesh = pm
	var rm = StandardMaterial3D.new(); rm.albedo_color = Color("#3b3f48") if rng.randf() < 0.75 else Color("#7a3a2a"); rm.roughness = 0.7; r.material_override = rm
	r.position = Vector3(p.x, h + h * 0.225, p.y); r.rotation.y = ry + PI * 0.5; root.add_child(r)
	# window bands that light up at night
	var wn = MeshInstance3D.new(); var wq = QuadMesh.new(); wq.size = Vector2(w * 0.8, h * 0.7); wn.mesh = wq
	wn.material_override = _window_mat(); wn.position = Vector3(p.x, h * 0.55, p.y) + Vector3(sin(ry), 0, cos(ry)) * (d * 0.5 + 0.03); wn.rotation.y = ry; root.add_child(wn)

func _tower(root: Node3D, p: Vector2, w: float, h: float, col: Color, spire: Color, spire_h: float) -> void:
	var b = MeshInstance3D.new(); var bm = BoxMesh.new(); bm.size = Vector3(w, h, w); b.mesh = bm
	var m = StandardMaterial3D.new(); m.albedo_color = col; m.roughness = 0.85; b.material_override = m; b.position = Vector3(p.x, h * 0.5, p.y); root.add_child(b)
	var s = MeshInstance3D.new(); var cm = CylinderMesh.new(); cm.top_radius = 0.05; cm.bottom_radius = w * 0.6; cm.height = spire_h; cm.radial_segments = 8; s.mesh = cm
	var sm = StandardMaterial3D.new(); sm.albedo_color = spire; sm.roughness = 0.5; s.material_override = sm; s.position = Vector3(p.x, h + spire_h * 0.5, p.y); root.add_child(s)

func _build_maastricht() -> void:
	var root = Node3D.new(); track_root.add_child(root)
	var rng = RandomNumberGenerator.new(); rng.seed = 6211
	var S = TRACK_SCALE
	# the Maas: river band between the west and east quays, bridges are the road crossing it
	var river = MeshInstance3D.new(); var rp = PlaneMesh.new(); rp.size = Vector2(56.0 * S, 420.0 * S); river.mesh = rp
	var wm = StandardMaterial3D.new(); wm.albedo_color = Color("#2d4a52"); wm.roughness = 0.05; wm.metallic_specular = 1.0
	river.material_override = wm; river.position = Vector3(-8.0 * S, 0.01, 10.0 * S); root.add_child(river)
	# quay walls in marlstone
	for qx in [-36.0, 20.0]:
		var q = MeshInstance3D.new(); var qb = BoxMesh.new(); qb.size = Vector3(1.6, 1.4, 420.0 * S); q.mesh = qb
		var qm = StandardMaterial3D.new(); qm.albedo_color = Color("#cdbb8e"); qm.roughness = 0.95; q.material_override = qm
		q.position = Vector3(qx * S, 0.4, 10.0 * S); root.add_child(q)
	# terraced houses along every street, set back from the road, never on the river
	var m = center.size()
	for i in range(0, m, 3):
		var t = tang[i]; var nrm = Vector2(-t.y, t.x); var ry = atan2(t.x, t.y)
		for sd in [-1.0, 1.0]:
			var p = center[i] + nrm * sd * (ROAD_W * 0.5 + 6.5)
			if p.x > -38.0 * S and p.x < 22.0 * S: continue             # river and quays
			if _track_dist(p) < ROAD_W * 0.5 + 4.0: continue
			var w = rng.randf_range(5.5, 8.0); var h = rng.randf_range(9.0, 15.0)
			_gable_house(root, p, ry + (0.0 if sd > 0 else PI), w, rng.randf_range(8.0, 11.0), h, Color(MAAS_BRICK[rng.randi() % MAAS_BRICK.size()]), rng)
	# landmarks at their places in the plan
	var L = func(x: float, z: float) -> Vector2: return Vector2(x, z) * S
	# Vrijthof: Sint Servaasbasiliek (marl, grey spire) and the red Sint-Janskerk tower beside it
	var vr: Vector2 = L.call(-150.0, 0.0)
	_tower(root, vr + Vector2(-26, 8), 9.0, 34.0, Color("#cdbb8e"), Color("#4a5058"), 12.0)
	_tower(root, vr + Vector2(-26, -6), 9.0, 34.0, Color("#cdbb8e"), Color("#4a5058"), 12.0)
	_tower(root, vr + Vector2(-14, 26), 9.0, 52.0, Color("#b0322a"), Color("#3b3f48"), 18.0)
	var nave = MeshInstance3D.new(); var nb = BoxMesh.new(); nb.size = Vector3(40, 18, 16); nave.mesh = nb
	var nm = StandardMaterial3D.new(); nm.albedo_color = Color("#d3c39a"); nave.material_override = nm; nave.position = Vector3(vr.x - 46, 9, vr.y); root.add_child(nave)
	# Vrijthof square trees and terrace parasols
	var trees = []
	for k in 14: trees.append([vr + Vector2(rng.randf_range(-6, 30), rng.randf_range(-20, 20)), rng.randf() * TAU, rng.randf_range(0.8, 1.1)])
	_scatter(KK + "Tree_1_A_Color1.gltf", trees, 9.0, true)
	# Markt: Stadhuis with its tower
	var mk: Vector2 = L.call(-70.0, 75.0)
	var sh = MeshInstance3D.new(); var sb = BoxMesh.new(); sb.size = Vector3(30, 16, 22); sh.mesh = sb
	var smt = StandardMaterial3D.new(); smt.albedo_color = Color("#d8cfb8"); sh.material_override = smt; sh.position = Vector3(mk.x - 22, 8, mk.y); root.add_child(sh)
	_tower(root, mk + Vector2(-22, 0), 7.0, 26.0, Color("#d8cfb8"), Color("#3c6b55"), 9.0)
	# Helpoort: city gate with two round towers on the old wall
	var hp: Vector2 = L.call(-95.0, -190.0)
	for sx in [-6.0, 6.0]:
		var tw = MeshInstance3D.new(); var tc = CylinderMesh.new(); tc.top_radius = 4.0; tc.bottom_radius = 4.0; tc.height = 16.0; tw.mesh = tc
		var tm = StandardMaterial3D.new(); tm.albedo_color = Color("#a39a86"); tw.material_override = tm; tw.position = Vector3(hp.x + sx, 8, hp.y - 14); root.add_child(tw)
	# Onze Lieve Vrouwebasiliek: wide westwork
	_tower(root, L.call(-70.0, -120.0) + Vector2(-20, 0), 16.0, 30.0, Color("#c9b98f"), Color("#4a5058"), 6.0)
	# Wyck: station with clock tower, Bonnefanten museum's dome tower on the east bank
	_tower(root, L.call(240.0, 70.0) + Vector2(0, 18), 8.0, 28.0, Color("#8a4a35"), Color("#3b3f48"), 8.0)
	var bf: Vector2 = L.call(40.0, -110.0)
	var dome = MeshInstance3D.new(); var dc = CylinderMesh.new(); dc.top_radius = 2.0; dc.bottom_radius = 6.0; dc.height = 30.0; dome.mesh = dc
	var dmt = StandardMaterial3D.new(); dmt.albedo_color = Color("#b8bec6"); dmt.metallic = 0.6; dmt.roughness = 0.3; dome.material_override = dmt
	dome.position = Vector3(bf.x + 30, 15, bf.y); root.add_child(dome)
	# old-style street lamps on the quays and squares
	for i in range(0, m, 16):
		var nr = Vector2(-tang[i].y, tang[i].x); var lp = center[i] + nr * (ROAD_W * 0.5 + 1.2)
		var pole = MeshInstance3D.new(); var pc = CylinderMesh.new(); pc.top_radius = 0.08; pc.bottom_radius = 0.12; pc.height = 4.5; pole.mesh = pc
		var pmm = StandardMaterial3D.new(); pmm.albedo_color = Color("#1e2a24"); pole.material_override = pmm; pole.position = Vector3(lp.x, 2.25, lp.y); root.add_child(pole)
		var lamp = OmniLight3D.new(); lamp.light_color = Color("#ffcf8a"); lamp.light_energy = 1.6 if MAPS[map_idx].get("night", false) or VARIANTS[variant] == "Night" else 0.0
		lamp.omni_range = 14.0; lamp.distance_fade_enabled = true; lamp.distance_fade_begin = 90.0; lamp.position = Vector3(lp.x, 4.6, lp.y); root.add_child(lamp)

# ================================================================= detachable parts, per-part repair, mismatched panels
# Parts are found by node name on the models that have separate pieces (the hand-built cars);
# every car can break its lamps. State per part: 0 fine, 1 hanging, 2 gone. Saved per car.
const PART_KEYS := ["bumper", "splitter", "spoiler", "ducktail", "mirror", "skirt", "grille", "tailgate", "door", "fender", "hood", "bonnet"]
var parts_live := {}       # node name -> Node3D for the current car
func _find_parts() -> void:
	parts_live.clear()
	if car_model == null: return
	for n in car_model.find_children("*", "Node3D", true, false):
		var nm = String(n.name).to_lower()
		for k in PART_KEYS:
			if nm.contains(k) and not parts_live.has(String(n.name)): parts_live[String(n.name)] = n
	_split_parts()
	_apply_part_states()

func _part_states() -> Dictionary:
	var all: Dictionary = save.parts
	return all.get(String(CARS[car_idx][0]), {})

func _set_part_state(nm: String, st: int) -> void:
	var all: Dictionary = save.parts; var mine: Dictionary = all.get(String(CARS[car_idx][0]), {})
	if st <= 0: mine.erase(nm)
	else: mine[nm] = st
	all[String(CARS[car_idx][0])] = mine; save.parts = all

func _apply_part_states() -> void:
	var st = _part_states()
	for nm in parts_live:
		var n: Node3D = parts_live[nm]
		if not is_instance_valid(n): continue
		var s = int(st.get(nm, 0))
		if not n.has_meta("t0"): n.set_meta("t0", n.transform)
		n.transform = n.get_meta("t0")
		n.visible = s < 2
		if s == 1: _hang_part(String(nm), n)
	var mm: Array = save.mismatch.get(String(CARS[car_idx][0]), [])
	for nm in mm:
		if parts_live.has(nm) and is_instance_valid(parts_live[nm]): _tint_part(parts_live[nm], Color(["#c9c4b8", "#2d2f34", "#a33b2a", "#e8e3d6", "#4a6a8a"][abs(String(nm).hash()) % 5]))

func _part_box(n: Node3D) -> AABB:
	var inv = car_model.global_transform.affine_inverse()
	if n is MeshInstance3D and n.mesh: return (inv * n.global_transform) * n.mesh.get_aabb()
	return (inv * n.global_transform) * _body_aabb(n)

# doors swing open on their front hinge, bonnets pop up at the back, everything else droops at one end
func _hang_part(nm: String, n: Node3D) -> void:
	var b = _part_box(n); var c = b.get_center(); var lnm = nm.to_lower()
	var piv: Vector3; var axis: Vector3; var ang: float
	if lnm.contains("door"):
		piv = Vector3(c.x, c.y, b.end.z); axis = Vector3.UP; ang = 0.55 * (1.0 if c.x > 0.0 else -1.0)
	elif lnm.contains("hood") or lnm.contains("bonnet"):
		piv = Vector3(c.x, b.end.y, b.position.z); axis = Vector3.RIGHT; ang = -0.5
	elif lnm.contains("fender"):
		piv = Vector3(c.x, b.end.y, b.position.z); axis = Vector3.RIGHT; ang = 0.28
	else:
		piv = Vector3(b.position.x if c.x > 0.0 else b.end.x, b.end.y, c.z); axis = Vector3.FORWARD; ang = 0.22 * (1.0 if c.x >= 0.0 else -1.0)
	var to_parent = n.get_parent().global_transform.affine_inverse() * car_model.global_transform
	var pv = to_parent * piv; var ax = (to_parent.basis * axis).normalized()
	n.transform = Transform3D(Basis(ax, ang), pv) * Transform3D(Basis(), -pv) * n.transform

func _tint_part(n: Node, col: Color) -> void:
	if n is MeshInstance3D and n.mesh:
		for si in n.mesh.get_surface_count():
			var m = n.get_active_material(si)
			if m is BaseMaterial3D:
				var mm: BaseMaterial3D = m.duplicate(); mm.albedo_color = col; mm.albedo_texture = null; n.set_surface_override_material(si, mm)
	for c in n.get_children(): _tint_part(c, col)

func _break_parts(nrm: Vector2, severity: float) -> void:
	if int(save.dmg_mode) == 2 or car_model == null: return
	var fwd = Vector2(sin(yaw), cos(yaw)); var front = -nrm.dot(fwd) > 0.0
	# lamps on the struck end go dark (every car)
	if severity > 2.0 and not my_lamps.is_empty() and absf(nrm.dot(fwd)) > 0.4:
		_set_lamps(my_lamps.head if front else my_lamps.tail, 0.0)
		broken_lamps[("head" if front else "tail")] = true
	# the pieces nearest the impact point get worse: side hits take doors and skirts, corners take fenders
	var dl = car_model.global_transform.basis.inverse() * Vector3(-nrm.x, 0, -nrm.y); dl.y = 0.0
	if dl.length() < 0.01: return
	dl = dl.normalized()
	var bb = _body_aabb(car_model); var c = bb.get_center()
	var k = minf(bb.size.x * 0.5 / maxf(absf(dl.x), 0.01), bb.size.z * 0.5 / maxf(absf(dl.z), 0.01))
	var hit = Vector3(c.x + dl.x * k, c.y, c.z + dl.z * k)
	var cand: Array = []
	for nm in parts_live:
		var n: Node3D = parts_live[nm]
		if not is_instance_valid(n) or not n.visible: continue
		var pc = _part_box(n).get_center(); pc.y = c.y
		cand.append([pc.distance_to(hit), String(nm)])
	if cand.is_empty(): return
	cand.sort_custom(func(a, b): return a[0] < b[0])
	var hits = 1 if severity < 6.0 else (2 if severity < 12.0 else 3)
	var msg: Array = []
	for q in mini(hits, cand.size()):
		if q > 0 and float(cand[q][0]) > bb.size.z * 0.45: break
		var best = String(cand[q][1])
		var st = mini(int(_part_states().get(best, 0)) + (2 if (severity > 8.0 and q == 0) else 1), 2)
		_set_part_state(best, st)
		if st == 2: _drop_part(parts_live[best])
		msg.append("%s %s" % [best.replace("_", " ").to_upper(), "TORN OFF" if st == 2 else "HANGING"])
	_apply_part_states()
	_toast(" · ".join(PackedStringArray(msg)), RED)

func _drop_part(n: Node3D) -> void:
	# the real piece flies off as debris and lands on the road (uses the prop physics),
	# pivoting around its own centre rather than the car's
	var b = _part_box(n); var c = b.get_center()
	var base = car_model.global_transform * Vector3(c.x, b.position.y, c.z)
	var holder = Node3D.new(); track_root.add_child(holder); holder.global_position = base
	var copy: Node3D = n.duplicate(); holder.add_child(copy); copy.global_transform = n.global_transform; n.visible = false
	var p = Vector2(base.x, base.z)
	props_dyn.append({"n": holder, "o": p, "oy": 0.0, "p": p, "v": vel * 0.6 + Vector2(randf_range(-2, 2), randf_range(-2, 2)), "h": maxf(base.y, 0.0), "vh": 3.0, "yaw": 0.0,
		"spin": randf_range(-6, 6), "tilt": 0.0, "tilt_t": randf_range(0.5, 1.5), "tdir": 1.0, "r": 0.5, "m": 0.8, "cone": false, "rest": false})

var broken_lamps := {}
func _repair_parts(budget := false) -> int:
	var st = _part_states(); var n = st.size()
	if budget and n > 0:
		var all: Dictionary = save.mismatch; var mine: Array = all.get(String(CARS[car_idx][0]), [])
		for nm in st:
			if not mine.has(nm): mine.append(nm)
		all[String(CARS[car_idx][0])] = mine; save.mismatch = all
	var allp: Dictionary = save.parts; allp.erase(String(CARS[car_idx][0])); save.parts = allp
	broken_lamps.clear()
	var keep = damage
	_spawn_car(); damage = keep                       # rebuild the car with its pieces back on
	return n

func _part_list_text() -> String:
	var st = _part_states(); var t = ""
	for nm in st: t += "%s: %s\n" % [nm.replace("_", " "), "hanging" if int(st[nm]) == 1 else "missing"]
	for k in broken_lamps: t += "%s lamps: broken\n" % k
	return t if t != "" else "All panels in place."

# ================================================================= world clock, schedules, weather (free roam)
var clock_min = 20.0 * 60.0          # starts at 20:00, one in-game minute per real second
const POI_HOURS := {"ramen": [11, 26], "harbour": [21, 28], "scrap": [8, 18], "hq": [19, 27], "shop": [9, 23]}
func _hour() -> float:
	return fmod(clock_min / 60.0, 24.0)
func _open_now(id: String) -> bool:
	if not POI_HOURS.has(id): return true
	var h = _hour(); var a = float(POI_HOURS[id][0]); var b = float(POI_HOURS[id][1])
	return (h >= a and h < b) or (h + 24.0 >= a and h + 24.0 < b)
var _was_night := true
func _world_clock(dt: float) -> void:
	if MAPS[map_idx].get("theme", "") != "world" or not free_mode or state != S.RACE: return
	var day0 = int(clock_min / 1440.0)
	clock_min += dt
	if int(clock_min / 1440.0) != day0:
		save.clock = clock_min; _write_save()
		var dn = _weekday(); _toast("%s night%s" % [WEEKDAYS[dn], ["  ·  Thursday mountain run at the rest stop", "  ·  Friday meets at the harbour and the PA", "", "", "", "", ""][dn]], Color("#8fa7ff"))
	var h = _hour(); var night = h >= 19.5 or h < 6.0
	if night != _was_night:
		_was_night = night
		var M: Dictionary = MAPS[map_idx].duplicate(); M.night = night
		if not night: M.name = "Kanagawa Bay · noon"
		_apply_look(M, VARIANTS[variant])
	lbl.time.text = "%s %02d:%02d  %s" % [WEEKDAYS[_weekday()].substr(0, 3).to_upper(), int(h), int(fmod(clock_min, 60.0)), "RAIN" if VARIANTS[variant] == "Wet" else ""]

# ================================================================= ambience beds
var amb: AudioStreamPlayer
var amb2: AudioStreamPlayer
func _amb_play(p: AudioStreamPlayer, file: String, db: float) -> void:
	if file == "": p.stop(); return
	var path = "res://sfx/%s.ogg" % file
	if not ResourceLoader.exists(path): p.stop(); return
	if p.has_meta("f") and String(p.get_meta("f")) == file and p.playing: p.volume_db = db; return
	var st = load(path)
	if "loop" in st: st.loop = true
	p.stream = st; p.volume_db = db; p.set_meta("f", file); p.play()

func _ambience() -> void:
	if amb == null:
		amb = AudioStreamPlayer.new(); amb.bus = "FX"; add_child(amb); amb2 = AudioStreamPlayer.new(); amb2.bus = "FX"; add_child(amb2)
	if garage_open: _amb_play(amb, "amb_garage", -10.0); _amb_play(amb2, "", 0.0); return
	if state == S.MENU: _amb_play(amb, "", 0.0); _amb_play(amb2, "", 0.0); return
	var M: Dictionary = MAPS[map_idx]; var th = String(M.get("theme", "")); var nm = String(M.name).to_lower()
	var base = "amb_wind"
	if map_idx == 0 or (th == "world" and _section(near_i) == 0): base = "amb_harbour"
	elif th in ["maastricht", "rooftop"] or (th == "world" and _section(near_i) == 1): base = "amb_traffic"
	elif M.has("arena"): base = "amb_traffic"
	_amb_play(amb, base, -16.0)
	_amb_play(amb2, "amb_rain" if VARIANTS[variant] == "Wet" else "", -12.0)

# ================================================================= collectibles: cassettes and crew stickers
const COLLECT := [
	["cassette", "Night Drive Mix '99", "ナイトドライブ"], ["cassette", "Harbour Eurobeat Vol.3", "ユーロビート"], ["cassette", "Kanjo Tape", "環状"],
	["cassette", "Touge Tuesdays", "峠"], ["cassette", "Konbini Phonk", "コンビニ"], ["cassette", "Rainy Wyck Sessions", "雨"],
	["sticker", "Shakotan Club", "シャコタン"], ["sticker", "Night Echo crew", "ナイトエコー"], ["sticker", "Crimson Line", "クリムゾン"],
	["sticker", "Street Syndicate", "シンジケート"], ["sticker", "Dust Wanderers", "ダスト"], ["sticker", "Drift Missile Society", "ミサイル"],
	["sticker", "Grassroots Euro Drift", "ユーロ"], ["sticker", "Maas Kanjo Club", "マース"], ["cassette", "Ronin Underground Live", "浪人"],
	["sticker", "Ishikawa Motors", "石川"],
]
var pickups: Array = []
func _spawn_pickups() -> void:
	pickups.clear()
	var m = center.size()
	if m < 8: return
	var ids = []
	var th = String(MAPS[map_idx].get("theme", ""))
	if th == "world": ids = range(0, 12)
	elif th == "maastricht": ids = [12, 13]
	else: ids = [12 + (map_idx % 4)]
	var rng = RandomNumberGenerator.new(); rng.seed = 900 + map_idx
	for k in ids:
		var id = "col_%d" % k
		if save.collect.has(id): continue
		var i = int(rng.randf_range(0.05, 0.95) * m); var nrm = Vector2(-tang[i].y, tang[i].x)
		var p = center[i] + nrm * rng.randf_range(-ROAD_W * 0.35, ROAD_W * 0.35)
		var C = COLLECT[k]
		var mi = MeshInstance3D.new(); var bm = BoxMesh.new(); bm.size = Vector3(0.9, 0.55, 0.12) if C[0] == "cassette" else Vector3(0.8, 0.8, 0.05); mi.mesh = bm
		var mt = StandardMaterial3D.new(); mt.albedo_color = Color("#ffb347") if C[0] == "cassette" else Color("#eb168b"); mt.emission_enabled = true; mt.emission = mt.albedo_color; mt.emission_energy_multiplier = 2.0
		mi.material_override = mt; mi.position = Vector3(p.x, 1.2, p.y); track_root.add_child(mi)
		var lt = OmniLight3D.new(); lt.light_color = mt.albedo_color; lt.omni_range = 5.0; lt.light_energy = 1.5; mi.add_child(lt)
		pickups.append({"id": id, "k": k, "p": p, "n": mi})

func _pickups_tick(dt: float) -> void:
	for pk in pickups:
		if not is_instance_valid(pk.n): continue
		pk.n.rotation.y += dt * 2.0; pk.n.position.y = 1.2 + sin(race_t * 3.0 + float(pk.k)) * 0.2
		if state == S.RACE and pos.distance_to(pk.p) < 2.8:
			var C = COLLECT[pk.k]
			var a: Array = save.collect; a.append(pk.id); save.collect = a
			save.credits = int(save.credits) + 150; save.xp = int(save.xp) + 40; _write_save()
			_toast("%s FOUND · %s「%s」  +150 CR  (%d/%d)" % [String(C[0]).to_upper(), C[1], C[2], save.collect.size(), COLLECT.size()], Color("#ffb347"))
			pk.n.queue_free()

# ================================================================= motion-comic upgrades
# Portrait cut-outs are used when present (res://campaign/portraits/portrait_<id>_<expr>.png),
# sliding in from the speaker's side; lines may carry an expression as a third field.
# The art panel gets a slow camera push and a diagonal manga cut; rain overlays in wet chapters.
var s_portrait: TextureRect
var s_rain: CPUParticles2D
func _story_extras(ln: Array) -> void:
	if story_ui == null: return
	if s_portrait == null:
		s_portrait = TextureRect.new(); s_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; s_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
		s_portrait.custom_minimum_size = Vector2(460, 520); s_portrait.size = Vector2(460, 520); s_portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
		story_ui.add_child(s_portrait); story_ui.move_child(s_portrait, 3)
		var cut = Polygon2D.new(); cut.color = Color(INK, 0.85); cut.polygon = PackedVector2Array([Vector2(0, 0), Vector2(220, 0), Vector2(60, 2000), Vector2(0, 2000)])
		story_ui.add_child(cut); story_ui.move_child(cut, 3)
		s_rain = CPUParticles2D.new(); s_rain.amount = 160; s_rain.lifetime = 0.8; s_rain.direction = Vector2(0.2, 1); s_rain.spread = 2.0
		s_rain.initial_velocity_min = 900; s_rain.initial_velocity_max = 1200; s_rain.gravity = Vector2.ZERO
		s_rain.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE; s_rain.emission_rect_extents = Vector2(900, 10); s_rain.position = Vector2(640, -20)
		s_rain.scale_amount_min = 1.0; s_rain.color = Color(0.8, 0.85, 1.0, 0.35); story_ui.add_child(s_rain)
	var who = String(ln[0]); var ex = String(ln[2]) if ln.size() > 2 else "neutral"
	var path = "res://campaign/portraits/portrait_%s_%s.png" % [who, ex]
	if not ResourceLoader.exists(path): path = "res://campaign/portraits/portrait_%s_neutral.png" % who
	if ResourceLoader.exists(path) and who != "narrator":
		var tex = load(path); var left = (s_i % 2 == 0)
		if s_portrait.texture != tex:
			s_portrait.texture = tex; s_portrait.flip_h = not left
			var vp = story_ui.size; var x0 = 40.0 if left else vp.x - 500.0
			s_portrait.position = Vector2(x0 + (-120.0 if left else 120.0), vp.y - 720.0); s_portrait.modulate.a = 0.0
			var tw = create_tween().set_parallel(true)
			tw.tween_property(s_portrait, "position:x", x0, 0.25).set_trans(Tween.TRANS_BACK); tw.tween_property(s_portrait, "modulate:a", 1.0, 0.2)
		s_portrait.visible = true
	else: s_portrait.visible = false
	var txt = String(ln[1])
	if txt.ends_with("!") or txt.contains("!!"):        # reaction shot
		var b = s_lbl.bub.position; var tw2 = create_tween()
		for k in 4: tw2.tween_property(s_lbl.bub, "position", b + Vector2(randf_range(-8, 8), randf_range(-5, 5)), 0.03)
		tw2.tween_property(s_lbl.bub, "position", b, 0.03)
	s_rain.emitting = not mission.is_empty() and int(mission.get("variant", 0)) == 4
	s_lbl.art.scale = Vector2(1.0, 1.0); s_lbl.art.pivot_offset = story_ui.size * 0.5
	create_tween().tween_property(s_lbl.art, "scale", Vector2(1.06, 1.06), 6.0)


# ================================================================= stance tuning (JDM / Euro drift look)
# Ride height and negative camber per car, saved. Lowered cars sit visibly closer to the road,
# camber tilts the wheels in at the top. Purely visual so it never upsets the handling baseline.
const STANCE_DROP := [0.0, 0.04, 0.08, 0.12]
const STANCE_CAMBER := [0.0, 0.05, 0.1, 0.16]
func _stance() -> Array:
	var st: Dictionary = save.stance
	var a = st.get(String(CARS[car_idx][0]), [0, 0])
	return [clampi(int(a[0]), 0, 3), clampi(int(a[1]), 0, 3)]
func _cycle_stance(k: int) -> void:
	var a = _stance(); a[k] = (a[k] + 1) % 4
	var st: Dictionary = save.stance; st[String(CARS[car_idx][0])] = a; save.stance = st; _write_save()
	_toast(["Ride height: ", "Camber: "][k] + ["stock", "street", "low", "slammed"][a[k]] if k == 0 else "Camber: " + ["0°", "-3°", "-6°", "-9°"][a[1]], RED)
	if garage: _garage_text()
func _apply_stance_visual() -> void:
	if car_model == null: return
	var a = _stance()
	car_model.position.y = -STANCE_DROP[a[0]]
	for w in wheels:
		var n: Node3D = wheels[w]
		if is_instance_valid(n):
			var left = w.ends_with("E")
			n.rotation.z = STANCE_CAMBER[a[1]] * (1.0 if left else -1.0)
			n.position.y = n.get_meta("y0", n.position.y) + STANCE_DROP[a[0]]
			if not n.has_meta("y0"): n.set_meta("y0", n.position.y - STANCE_DROP[a[0]])

# a reflection probe around the player's car on High: paint and glass reflect the real scene
func _car_probe() -> void:
	if gfx < 2 or car_root == null: return
	var rp = ReflectionProbe.new(); rp.size = Vector3(30, 12, 30); rp.update_mode = ReflectionProbe.UPDATE_ONCE
	rp.box_projection = false; rp.intensity = 0.8; rp.position = Vector3(0, 2, 0); car_root.add_child(rp)

# ================================================================= visual tuning: stance, camber, underglow, window tint
# Stored per car in save.style. Stance lowers the body over the wheels and adds negative camber
# (the shakotan / oni-kyan look); underglow is a coloured strip + light under the sills (EDM meet vibe).
const GLOWS := ["off", "#eb168b", "#3fa9ff", "#8fff6a", "#ffb347", "#ffffff"]
var underglow: OmniLight3D
var glow_strip: MeshInstance3D
func _style() -> Dictionary:
	var all: Dictionary = save.style
	return all.get(String(CARS[car_idx][0]), {"stance": 0, "glow": 0, "tint": 0})
func _set_style(k: String, v: int) -> void:
	var all: Dictionary = save.style; var st: Dictionary = _style().duplicate(); st[k] = v
	all[String(CARS[car_idx][0])] = st; save.style = all; _write_save(); _apply_style()
func _apply_style() -> void:
	if car_model == null: return
	var st = _style()
	var low = [0.0, 0.045, 0.09][int(st.get("stance", 0))]
	car_model.position.y = -low
	for w in wheels:
		var n: Node3D = wheels[w]
		if is_instance_valid(n): n.set_meta("camber", [0.0, 0.06, 0.13][int(st.get("stance", 0))] * (1.0 if w.ends_with("E") else -1.0))
	if underglow == null or not is_instance_valid(underglow):
		underglow = OmniLight3D.new(); underglow.omni_range = 4.5; underglow.light_energy = 2.2; underglow.position = Vector3(0, 0.12, 0); car_root.add_child(underglow)
		glow_strip = MeshInstance3D.new(); var bm = BoxMesh.new(); bm.size = Vector3(1.5, 0.02, 3.2); glow_strip.mesh = bm; glow_strip.position = Vector3(0, 0.08, 0); car_root.add_child(glow_strip)
	var g = int(st.get("glow", 0))
	underglow.visible = g > 0; glow_strip.visible = g > 0
	if g > 0:
		var c = Color(GLOWS[g]); underglow.light_color = c
		var gm = StandardMaterial3D.new(); gm.albedo_color = c; gm.emission_enabled = true; gm.emission = c; gm.emission_energy_multiplier = 3.0; glow_strip.material_override = gm
	var tint = int(st.get("tint", 0))
	for mi in car_model.find_children("*", "MeshInstance3D", true, false):
		if mi.mesh == null: continue
		for si in mi.mesh.get_surface_count():
			var m = mi.get_active_material(si)
			if m is BaseMaterial3D and (String(m.resource_name).to_lower().begins_with("vidro") or String(m.resource_name).to_lower() == "glass"):
				var mm: BaseMaterial3D = m.duplicate(); mm.albedo_color = Color(0.1, 0.11, 0.13).lerp(mm.albedo_color, [1.0, 0.45, 0.12][tint])
				mm.roughness = 0.03; mm.metallic_specular = 1.0; mi.set_surface_override_material(si, mm)

# ================================================================= "ray-traced" look: reflections and paint
# Godot has no hardware ray tracing in this setup, so the look comes from stacking what it does have:
# SDFGI bounce (High), SSIL + SSR (Medium/High), a reflection probe that follows your car so the
# paint mirrors the real surroundings, and a metallic-flake normal map in the clear-coat.
var car_probe: ReflectionProbe
var flake_tex: NoiseTexture2D
func _rt_look() -> void:
	env.ssr_enabled = gfx >= 1; env.ssr_max_steps = 64 if gfx == 2 else 32
	env.ssil_enabled = gfx >= 1; env.ssil_radius = 5.0; env.ssil_intensity = 1.0
	if gfx == 2: RenderingServer.directional_shadow_atlas_set_size(8192, true)
	if car_root and gfx >= 1:
		if car_probe == null or not is_instance_valid(car_probe):
			car_probe = ReflectionProbe.new(); car_probe.size = Vector3(60, 20, 60); car_probe.box_projection = false
			car_probe.update_mode = ReflectionProbe.UPDATE_ONCE; car_probe.intensity = 0.9; car_probe.enable_shadows = false
			car_probe.cull_mask = 1; add_child(car_probe)
		car_probe.global_position = car_root.global_position + Vector3(0, 3, 0)
	if flake_tex == null:
		var n = FastNoiseLite.new(); n.frequency = 0.9; n.noise_type = FastNoiseLite.TYPE_CELLULAR
		flake_tex = NoiseTexture2D.new(); flake_tex.width = 256; flake_tex.height = 256; flake_tex.seamless = true; flake_tex.noise = n; flake_tex.as_normal_map = true; flake_tex.bump_strength = 1.5
var _probe_t = 0.0
func _probe_tick(dt: float) -> void:
	if car_probe == null or not is_instance_valid(car_probe) or car_root == null: return
	_probe_t += dt
	if _probe_t > (0.5 if gfx == 2 else 1.5):          # re-capture every so often as you drive
		_probe_t = 0.0; car_probe.global_position = car_root.global_position + Vector3(0, 3, 0)
		car_probe.update_mode = ReflectionProbe.UPDATE_ONCE

# ================================================================= breakable parts for every car
# Most models are one solid body mesh, so their bumpers and side skirts are cut out at load time:
# triangles in the bumper/skirt zones (from the body's own bounds) move into separate pieces that
# share the same vertices and materials. They then hang and tear off exactly like hand-built parts,
# leaving the real hole behind.
var split_cache := {}
func _zone_of(c: Vector3, bb: AABB, on: Dictionary) -> String:
	var cx = bb.position.x + bb.size.x * 0.5; var cz = bb.position.z + bb.size.z * 0.5
	var y0 = bb.position.y; var H = bb.size.y; var W = bb.size.x; var Lz = bb.size.z
	var dx = c.x - cx; var hy = c.y - y0
	if c.z > bb.end.z - 0.38 and hy < H * 0.45: return "front_bumper" if on.has("front_bumper") else ""
	if c.z < bb.position.z + 0.38 and hy < H * 0.45: return "rear_bumper" if on.has("rear_bumper") else ""
	if absf(dx) > W * 0.3 and c.z > bb.end.z - Lz * 0.3 and hy < H * 0.62:
		var fz = "fender_l" if dx > 0.0 else "fender_r"
		return fz if on.has(fz) else ""
	if absf(dx) > W * 0.34 and absf(c.z - cz) < Lz * 0.2 and hy > H * 0.26 and hy < H * 0.66:
		var dz = "door_l" if dx > 0.0 else "door_r"
		if on.has(dz): return dz
	if absf(dx) > W * 0.5 - 0.14 and hy < H * 0.3 and absf(c.z - cz) < Lz * 0.28:
		var sz = "skirt_l" if dx > 0.0 else "skirt_r"
		return sz if on.has(sz) else ""
	if c.z > cz + Lz * 0.18 and c.z < bb.end.z - 0.38 and hy > H * 0.5 and absf(dx) < W * 0.3 and on.has("hood"): return "hood"
	return ""

func _split_parts() -> void:
	var bb = _body_aabb(car_model)
	if bb.size == Vector3.ZERO: return
	var zones = {"front_bumper": 1, "rear_bumper": 1, "fender_l": 1, "fender_r": 1, "door_l": 1, "door_r": 1, "skirt_l": 1, "skirt_r": 1, "hood": 1}
	var have = ",".join(PackedStringArray(parts_live.keys())).to_lower()
	if have.contains("bumper"): zones.erase("front_bumper"); zones.erase("rear_bumper")
	if have.contains("skirt"): zones.erase("skirt_l"); zones.erase("skirt_r")
	if have.contains("door"): zones.erase("door_l"); zones.erase("door_r")
	if have.contains("fender"): zones.erase("fender_l"); zones.erase("fender_r")
	if have.contains("hood") or have.contains("bonnet"): zones.erase("hood")
	for mi in car_model.find_children("*", "MeshInstance3D", true, false):
		var nm = String(mi.name)
		if not (mi.mesh is ArrayMesh) or nm.begins_with("Roda_") or nm.begins_with("wheel_") or nm == "Sombra" or not mi.visible: continue
		var is_part = false
		for pn in parts_live.values():
			if is_instance_valid(pn) and (pn == mi or pn.is_ancestor_of(mi)): is_part = true
		if is_part or zones.is_empty(): continue
		var src: ArrayMesh = mi.mesh
		var rel = car_model.global_transform.affine_inverse() * mi.global_transform
		var ckey = "%d|%s|%s" % [src.get_instance_id(), ",".join(PackedStringArray(zones.keys())), str(rel.origin.snapped(Vector3.ONE * 0.01))]
		var body = ArrayMesh.new(); var pieces = {}
		if split_cache.has(ckey):
			body = split_cache[ckey][0]; pieces = split_cache[ckey][1]
		else:
			for z in zones: pieces[z] = ArrayMesh.new()
			var mats = []
			for si in src.get_surface_count():
				var arr = src.surface_get_arrays(si)
				var vs: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
				var idx: PackedInt32Array = arr[Mesh.ARRAY_INDEX] if arr[Mesh.ARRAY_INDEX] != null else PackedInt32Array(range(vs.size()))
				var keep = PackedInt32Array(); var bins = {}
				for z in zones: bins[z] = PackedInt32Array()
				for t in range(0, idx.size() - 2, 3):
					var c = rel * ((vs[idx[t]] + vs[idx[t + 1]] + vs[idx[t + 2]]) / 3.0)
					var hit = _zone_of(c, bb, zones)
					var dst: PackedInt32Array = keep if hit == "" else bins[hit]
					dst.append(idx[t]); dst.append(idx[t + 1]); dst.append(idx[t + 2])
					if hit == "": keep = dst
					else: bins[hit] = dst
				var mat = mi.get_active_material(si); mats.append(mat)
				var prim = src.surface_get_primitive_type(si)
				if keep.size() > 0:
					var a2 = arr.duplicate(); a2[Mesh.ARRAY_INDEX] = keep; body.add_surface_from_arrays(prim, a2); body.surface_set_material(body.get_surface_count() - 1, mat)
				for z in zones:
					if bins[z].size() > 0:
						var a3 = arr.duplicate(); a3[Mesh.ARRAY_INDEX] = bins[z]
						pieces[z].add_surface_from_arrays(prim, a3); pieces[z].surface_set_material(pieces[z].get_surface_count() - 1, mat)
			split_cache[ckey] = [body, pieces]
		var moved = false
		for z in zones:
			if pieces[z].get_surface_count() == 0: continue
			moved = true
			var part = MeshInstance3D.new(); part.name = z; part.mesh = pieces[z]; part.layers = mi.layers
			if parts_live.has(z) and is_instance_valid(parts_live[z]):
				# same panel spread over several meshes: hang it under the first piece so it all breaks together
				parts_live[z].add_child(part); part.global_transform = mi.global_transform
			else:
				part.transform = mi.transform; mi.get_parent().add_child(part); parts_live[z] = part
		if moved:
			dent_orig.erase(mi)
			mi.mesh = body
			for si in body.get_surface_count(): mi.set_surface_override_material(si, null)


# ================================================================= CUTSCENE DIRECTOR (art-pack campaign presentation)
# Data: scripts/story_beats.gd, generated from the pack's mission_story.json by tools/import_aio.py.
# Each game mission keeps its own written dialogue; the pack's widescreen painting sets the scene
# on the first line and the pack's lines close the exchange. Speakers appear as angled speaker
# cards (native-size crops, never blown up); the player uses the four real alpha pose sprites.
# Sho's unmasked card and the photo painting are spoiler-locked until "The Photo" (c5_5) is cleared.
const BEATS_DATA = preload("res://scripts/story_beats.gd")
const CARD_W := 196.0
const CARD_H := 230.0
const CARD_SLANT := 26.0
var win_scene := ""
var s_side := {}
var s_cards := {}
var s_player: TextureRect
var s_inset: TextureRect
var s_snow: CPUParticles2D
var s_silent := false
var s_art_path := ""

func _spoiler_ok() -> bool:
	return save.camp.has("c5_5")

func _beats_merge(base: Array, add: Array) -> Array:
	var out: Array = []; var have := {}
	for ln in base: out.append((ln as Array).duplicate()); have[String(ln[1])] = true
	var art := ""
	for b in add:
		if art == "" and String(b[3]) != "": art = String(b[3])
		if not have.has(String(b[1])): out.append((b as Array).duplicate())
	if art != "" and not out.is_empty():
		var f: Array = out[0]
		while f.size() < 3: f.append("neutral")
		if f.size() < 4: f.append(art)
		elif String(f[3]) == "": f[3] = art
	return out

func _beats_for(id: String, key: String) -> Array:
	var B: Dictionary = BEATS_DATA.BEATS.get(id, {})
	return B.get(key, [])

func _safe_art(p: String) -> String:
	if p.contains("memories") and not _spoiler_ok(): p = "res://campaign/cine/shop.jpg"
	return p if ResourceLoader.exists(p) else ""

func _chapter_panel(ch: int, fallback: int) -> Texture2D:
	var P: Array = BEATS_DATA.PANELS
	if ch == 5 and not _spoiler_ok(): return _art_tex(fallback)     # that panel shows the old photo
	if ch >= 0 and ch < P.size() and ResourceLoader.exists(String(P[ch])): return load(String(P[ch]))
	return _art_tex(fallback)

func _play_win_scene() -> void:
	if win_scene == "" or mission.is_empty(): win_scene = ""; return
	var id = win_scene; win_scene = ""
	var lines = _beats_merge(mission.get("win", []), _beats_for(id, "win"))
	if lines.is_empty(): return
	var a: Array = save.seen
	if not a.has(id + ":win"): a.append(id + ":win"); save.seen = a; _write_save()
	_story_play(lines, int(CAMP.DATA.chapters[int(mission.ch)].art), "MISSION COMPLETE", String(mission.title), func(): pass)

func _homecoming_lines() -> Array:
	return _beats_merge([], _beats_for("@shop", "pre") + _beats_for("@shop", "win"))

func _director_reset(lines: Array) -> void:
	s_side.clear(); s_silent = false; s_art_path = ""
	for k in s_cards:
		if is_instance_valid(s_cards[k]): s_cards[k].queue_free()
	s_cards.clear()
	if s_player: s_player.visible = false
	if s_inset: s_inset.visible = false
	if s_lbl.has("bg"): s_lbl.bg.color = Color(0.04, 0.04, 0.06, 1.0)
	s_lbl.art.visible = true
	for ln in lines:
		if (ln as Array).size() > 3 and String(ln[3]) != "":
			_director_art(String(ln[3]), true); break
	hud.move_child(story_ui, -1)

func _director_art(p: String, instant := false) -> void:
	p = _safe_art(p)
	if p == "" or p == s_art_path: return
	s_art_path = p
	var tex: Texture2D = load(p)
	if p.contains("/world/"):
		# small location plates: framed inset over the dimmed live game view, never stretched to full screen
		if s_inset == null:
			s_inset = TextureRect.new(); s_inset.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; s_inset.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
			s_inset.mouse_filter = Control.MOUSE_FILTER_IGNORE; story_ui.add_child(s_inset); story_ui.move_child(s_inset, s_lbl.art.get_index() + 1)
			var fr = ReferenceRect.new(); fr.border_color = PAPER; fr.border_width = 3.0; fr.editor_only = false; fr.set_anchors_preset(Control.PRESET_FULL_RECT); fr.mouse_filter = Control.MOUSE_FILTER_IGNORE; s_inset.add_child(fr)
		var w = minf(tex.get_width() * 1.35, story_ui.size.x - 120.0); var h = w * tex.get_height() / float(tex.get_width())
		s_inset.texture = tex; s_inset.size = Vector2(w, h); s_inset.position = Vector2((story_ui.size.x - w) * 0.5, maxf(70.0, story_ui.size.y - 240.0 - h))
		s_inset.visible = true; s_lbl.art.visible = false
		if s_lbl.has("bg"): s_lbl.bg.color = Color(0.04, 0.04, 0.06, 0.55)
	else:
		if s_inset: s_inset.visible = false
		s_lbl.art.visible = true; s_lbl.art.texture = tex
		if s_lbl.has("bg"): s_lbl.bg.color = Color(0.04, 0.04, 0.06, 1.0)
		if not instant and not bool(save.rmotion):
			s_lbl.art.modulate = Color(0.35, 0.35, 0.4); create_tween().tween_property(s_lbl.art, "modulate", Color(0.82, 0.82, 0.86), 0.3)

func _card_tex(who: String, ex: String) -> Texture2D:
	var id = who
	if who == "king" and ex.contains("unmasked") and _spoiler_ok(): id = "king_unmasked"
	var p = "res://campaign/cards/card_%s.png" % id
	return load(p) if ResourceLoader.exists(p) else null

func _make_card(who: String) -> Node2D:
	var n = Node2D.new(); n.name = "card_" + who
	var C: Dictionary = CAMP.DATA.chars.get(who, {"name": who, "color": "#ece7df"})
	var border = Polygon2D.new(); border.color = Color(C.color)
	border.polygon = PackedVector2Array([Vector2(CARD_SLANT - 7, -7), Vector2(CARD_W + 7, -7), Vector2(CARD_W - CARD_SLANT + 7, CARD_H + 7), Vector2(-7, CARD_H + 7)])
	n.add_child(border)
	var ink = Polygon2D.new(); ink.color = INK
	ink.polygon = PackedVector2Array([Vector2(CARD_SLANT - 2, -2), Vector2(CARD_W + 2, -2), Vector2(CARD_W - CARD_SLANT + 2, CARD_H + 2), Vector2(-2, CARD_H + 2)])
	n.add_child(ink)
	var pic = Polygon2D.new(); pic.name = "pic"; pic.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	pic.polygon = PackedVector2Array([Vector2(CARD_SLANT, 0), Vector2(CARD_W, 0), Vector2(CARD_W - CARD_SLANT, CARD_H), Vector2(0, CARD_H)])
	n.add_child(pic)
	var plate = Label.new(); plate.text = String(C.name).to_upper(); plate.position = Vector2(4, CARD_H + 8)
	plate.add_theme_font_size_override("font_size", 15); plate.add_theme_color_override("font_color", Color(C.color))
	plate.add_theme_color_override("font_outline_color", INK); plate.add_theme_constant_override("outline_size", 6); n.add_child(plate)
	story_ui.add_child(n); story_ui.move_child(n, s_lbl.bub.get_index())
	return n

func _card_set_tex(n: Node2D, tex: Texture2D) -> void:
	var pic: Polygon2D = n.get_node("pic")
	if tex == null or pic.texture == tex: return
	pic.texture = tex
	var ts = tex.get_size(); var uv = PackedVector2Array()
	for p in pic.polygon: uv.append(p / Vector2(CARD_W, CARD_H) * ts)
	pic.uv = uv

func _card_home(side: int) -> Vector2:
	var vp = story_ui.size
	var y = vp.y - 200.0 - CARD_H - 30.0
	return Vector2(70.0, y) if side == 0 else Vector2(vp.x - 70.0 - CARD_W, y)

func _player_pose(name: String) -> void:
	var p = "res://campaign/player/%s.png" % name
	if ResourceLoader.exists(p): s_player.texture = load(p)

func _story_director(ln: Array) -> void:
	if story_ui == null: return
	var who = String(ln[0]); var ex = String(ln[2]) if ln.size() > 2 else "neutral"; var txt = String(ln[1])
	if ln.size() > 3 and String(ln[3]) != "": _director_art(String(ln[3]))
	var calm = bool(save.rmotion)
	# side assignment: first speaker left, the next different one right, then they keep their sides
	if who != "narrator" and not s_side.has(who): s_side[who] = 0 if s_side.size() % 2 == 0 else 1
	var side = int(s_side.get(who, -1))
	# the player: real pose sprites (walking in, then front / side / crouch by beat)
	var is_you = who == "you" and ResourceLoader.exists("res://campaign/player/front.png")
	if is_you:
		if s_player == null:
			s_player = TextureRect.new(); s_player.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; s_player.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
			s_player.mouse_filter = Control.MOUSE_FILTER_IGNORE; s_player.size = Vector2(330, 340); story_ui.add_child(s_player)
		story_ui.move_child(s_player, s_lbl.bub.get_index())
		var home = _card_home(side) + Vector2(-60.0 if side == 0 else -70.0, -100.0)
		s_player.flip_h = side == 1
		if not s_player.visible:
			s_player.visible = true; _player_pose("walking"); s_player.position = home + Vector2(-260.0 if side == 0 else 260.0, 0)
			if calm: s_player.position = home; _player_pose("front")
			else:
				var tw = create_tween(); tw.tween_property(s_player, "position", home, 0.32).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
				tw.tween_callback(func(): _player_pose("front"))
		else:
			_player_pose("crouch" if ex.contains("silence") else ("side" if txt.ends_with("...") or txt.ends_with("?") else "front"))
		s_player.modulate = Color(1, 1, 1, 1)
	elif s_player and s_player.visible:
		s_player.modulate = Color(0.55, 0.55, 0.6, 1)
	# speaker cards: active one full size, the other kept as a dimmed reaction inset
	for k in s_cards:
		var c: Node2D = s_cards[k]
		if not is_instance_valid(c) or k == who: continue
		c.modulate = Color(0.5, 0.5, 0.55, 0.9)
		if calm: c.scale = Vector2(0.8, 0.8)
		else: create_tween().tween_property(c, "scale", Vector2(0.8, 0.8), 0.15)
	if who != "narrator" and not is_you:
		var tex = _card_tex(who, ex)
		if tex != null:
			var c2: Node2D = s_cards.get(who)
			var home2 = _card_home(side)
			if c2 == null or not is_instance_valid(c2):
				c2 = _make_card(who); s_cards[who] = c2; c2.position = home2 + Vector2(-240.0 if side == 0 else 240.0, 0)
				if calm: c2.position = home2
				else: create_tween().tween_property(c2, "position", home2, 0.22).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
			_card_set_tex(c2, tex)
			c2.modulate = Color(1, 1, 1, 1); c2.scale = Vector2.ONE
			if not calm:
				c2.scale = Vector2(1.04, 1.04); create_tween().tween_property(c2, "scale", Vector2.ONE, 0.15)
	# weather + action overlays
	if s_snow == null:
		s_snow = CPUParticles2D.new(); s_snow.amount = 140; s_snow.lifetime = 4.0; s_snow.direction = Vector2(0.15, 1); s_snow.spread = 25.0
		s_snow.initial_velocity_min = 60; s_snow.initial_velocity_max = 140; s_snow.gravity = Vector2(0, 8)
		s_snow.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE; s_snow.emission_rect_extents = Vector2(1000, 10); s_snow.position = Vector2(640, -20)
		s_snow.scale_amount_min = 2.0; s_snow.scale_amount_max = 4.0; s_snow.color = Color(1, 1, 1, 0.7); story_ui.add_child(s_snow)
	s_snow.emitting = not calm and s_art_path.contains("snow")
	if s_rain:
		s_rain.emitting = not calm and (s_rain.emitting or (not mission.is_empty() and int(mission.get("ch", -1)) == 5 and s_art_path.contains("shop")))
	if s_art_path.contains("final_duel") and not calm: s_lbl.lines.visible = true
	if calm:
		s_lbl.art.scale = Vector2.ONE
	# silence for emotional beats, back to the ducked bed afterwards
	var want_silent = ex.contains("silence")
	if want_silent != s_silent:
		s_silent = want_silent; _music_duck(-60.0 if want_silent else -8.0, 0.8)

func _toggle_rmotion() -> void:
	save.rmotion = not bool(save.rmotion); _write_save(); _menu_text()

# ================================================================= free roam: modelled POIs, discoveries, weekly meets
const POI_MODEL := {"shop": "ishikawa_motors", "ramen": "ramen_shop", "konbini": "convenience_store", "petrol": "petrol_station",
	"rest": "mountain_rest", "scrap": "scrapyard", "harbour": "harbor", "hq": "rooftop"}
const POI_ART := {"shop": "ishikawa_motors", "ramen": "ramen_shop", "konbini": "convenience_store", "petrol": "petrol_station",
	"rest": "mountain_rest", "scrap": "scrapyard", "harbour": "harbor", "hq": "rooftop", "arcade": "arcade"}
# new locations; real-world references are scenery inspiration only, every route is a fictional closed course
const POIS_X := [
	{"id": "junction", "name": "Midnight Junction PA", "jp": "深夜パーキング", "at": 0.12, "side": -1, "col": "#ff5ec4", "who": "mika", "model": "midnight_junction",
	 "acts": [["Car spotting", "spot", 0], ["Join the meet (Harbor Docks)", "meet", 0]]},
	{"id": "dealer", "name": "Takeda Used Cars", "jp": "中古車センター", "at": 0.41, "side": 1, "col": "#ffd84a", "who": "", "model": "used_car_dealer",
	 "acts": [["Browse cars & upgrades", "garage", 0], ["Kei truck test drive", "delivery", 0]]},
	{"id": "oldtown", "name": "Old Town arcade street", "jp": "旧市街", "at": 0.44, "side": 1, "col": "#ff9d5c", "who": "", "model": "old_town",
	 "acts": [["Hear a rumour", "rumour", 0], ["Alley precision run", "challenge", 0]]},
	{"id": "arcade", "name": "Game Center Neon", "jp": "ゲームセンター", "at": 0.5, "side": 1, "col": "#b46bff", "who": "taku", "model": "arcade",
	 "acts": [["Cabinet: score attack (Drift Bowl)", "cabinet", 0], ["Hear a rumour", "rumour", 0]]},
	{"id": "parking", "name": "Underground car park", "jp": "地下駐車場", "at": 0.64, "side": 1, "col": "#6fd0c4", "who": "", "model": "underground_parking",
	 "acts": [["Pillar run (Rooftop Lot)", "hq_event", 0]]},
	{"id": "academy", "name": "Redline Drift Academy", "jp": "ドリフト学校", "at": 0.7, "side": -1, "col": "#ff7a3a", "who": "gen", "model": "drift_academy",
	 "acts": [["Practice bowl", "practice", 0], ["Academy exam: long chains", "exam", 0]]},
	{"id": "arena", "name": "Concrete Arena", "jp": "コンクリートアリーナ", "at": 0.75, "side": 1, "col": "#c0c4cc", "who": "kai", "model": "concrete_arena", "min_ch": 4,
	 "acts": [["Tight technical layout", "challenge", 0], ["Tandem with Kai", "tandem", 0]]},
	{"id": "ridge", "name": "Sunset Ridge lookout", "jp": "夕焼け峠", "at": 0.85, "side": -1, "col": "#ffb15e", "who": "ren", "model": "sunset_ridge", "min_ch": 2,
	 "acts": [["Sunset touge race (Myogi)", "touge", 0]]},
	{"id": "workshop", "name": "Daichi's old workshop", "jp": "古い工房", "at": 0.89, "side": 1, "col": "#d98b4a", "who": "daichi", "model": "abandoned_workshop", "min_ch": 5,
	 "acts": [["Full restoration (2500 CR)", "restore", 2500], ["Look at the old photo", "photo", 0]]},
	{"id": "raceway", "name": "Redline Raceway", "jp": "レッドラインサーキット", "at": 0.93, "side": -1, "col": "#ff3b3b", "who": "hana", "model": "redline_raceway", "min_ch": 3,
	 "acts": [["Circuit race vs crews (Akagi)", "circuit", 0]]},
	{"id": "secret", "name": "Secret practice spot", "jp": "秘密の練習場", "at": 0.97, "side": 1, "col": "#8fa7ff", "who": "ren", "model": "secret_practice", "min_ch": 2,
	 "acts": [["Night snow practice", "snowrun", 0]]},
]
const WEEKDAYS := ["Thursday", "Friday", "Saturday", "Sunday", "Monday", "Tuesday", "Wednesday"]
var weekly_pending := ""
var _vcm: StandardMaterial3D
var poi_blocks: Array = []

func _all_pois() -> Array:
	return POIS + POIS_X

func _story_ch() -> int:
	var nx = _next_mission()
	return CAMP.DATA.chapters.size() if nx.is_empty() else int(nx[0])

func _poi_locked(P: Dictionary) -> bool:
	return _story_ch() < int(P.get("min_ch", 0))

func _poi_pos(P: Dictionary) -> Array:
	var m = center.size(); var i = int(float(P.at) * m) % m; var nrm = Vector2(-tang[i].y, tang[i].x)
	return [i, nrm, center[i] + nrm * float(P.side) * (ROAD_W * 0.5 + 6.5)]

func _poi_prepare() -> void:
	poi_blocks.clear()
	for P in _all_pois():
		var r = _poi_pos(P); poi_blocks.append(r[2] + r[1] * float(P.side) * 4.5)
	clock_min = maxf(clock_min, float(save.clock))

func _poi_block(p: Vector2) -> bool:
	for c in poi_blocks:
		if p.distance_to(c) < 20.0: return true
	return false

func _vc_mat() -> StandardMaterial3D:
	if _vcm == null:
		_vcm = StandardMaterial3D.new(); _vcm.vertex_color_use_as_albedo = true; _vcm.roughness = 0.85
	return _vcm

func _poi_model(P: Dictionary, nrm: Vector2, c: Vector2) -> void:
	var key = String(P.get("model", POI_MODEL.get(String(P.id), "")))
	var path = "res://world/%s.glb" % key
	if key == "" or not ResourceLoader.exists(path): return
	var ps = load(path)
	if not (ps is PackedScene): return
	var n: Node3D = ps.instantiate()
	var side = float(P.side); var at = c + nrm * side * 4.5
	var face = -nrm * side
	n.position = Vector3(at.x, 0.0, at.y); n.rotation.y = atan2(face.x, face.y)
	track_root.add_child(n)
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		if String(mi.name) == "ground": mi.visible = false; continue        # placement slab: the world terrain is the ground
		mi.material_override = _vc_mat()
	# warm forecourt light for night scenes
	var lt = OmniLight3D.new(); lt.light_color = Color("#ffcf8a"); lt.light_energy = 1.6; lt.omni_range = 14.0
	lt.position = Vector3(0, 4.0, 5.0); n.add_child(lt)

func _poi_discover(P: Dictionary) -> void:
	var id = String(P.id)
	if save.disc.has(id) or _poi_locked(P): return
	var a: Array = save.disc; a.append(id); save.disc = a
	save.credits = int(save.credits) + 100; save.xp = int(save.xp) + 30; _write_save()
	_toast("DISCOVERED · %s  +100 CR  (%d/%d)" % [P.name, a.size(), _all_pois().size()], Color(P.col))

func _weekday() -> int:
	return int(clock_min / 1440.0) % 7

func _week_key(kind: String) -> String:
	return "%s_%d" % [kind, int(clock_min / 1440.0) / 7]

func _weekly_acts(P: Dictionary) -> Array:
	var out: Array = []
	var d = _weekday()
	if d == 0 and String(P.id) == "rest" and not save.wk.has(_week_key("thu")): out.append(["THURSDAY RUN · weekly bonus 600 CR", "weekly_thu", 0])
	if d == 1 and String(P.id) in ["harbour", "junction"] and not save.wk.has(_week_key("fri")): out.append(["FRIDAY MEET · weekly bonus 600 CR", "weekly_fri", 0])
	return out

func _weekly_finish() -> void:
	if weekly_pending == "": return
	var key = weekly_pending; weekly_pending = ""
	if save.wk.has(key) or score < 300.0: return
	var w: Dictionary = save.wk; w[key] = true; save.wk = w
	last_earned += 600
	last_mission = (last_mission + "\n" if last_mission != "" else "") + "WEEKLY EVENT COMPLETE · +600 credits"

func _poi_art(P: Dictionary) -> String:
	var k = String(POI_ART.get(String(P.id), ""))
	return ("res://campaign/world/%s.jpg" % k) if k != "" else ""

func _poi_extra(P: Dictionary, act: String) -> bool:
	match act:
		"weekly_thu": weekly_pending = _week_key("thu"); _quick_event(3, 0, 0, ""); return true
		"weekly_fri": weekly_pending = _week_key("fri"); _quick_event(0, 0, 0, ""); return true
		"spot":
			var cars = ["a slammed Basalt on steel wheels", "two kei trucks with matching underglow", "a wagon with a ducktail it didn't come with", "a white Roadstar that looks a lot like yours"]
			_story_play([["narrator", "Tonight at the PA: %s." % cars[randi() % cars.size()], "neutral", _poi_art(P)]], 0, String(P.name).to_upper(), String(P.name), func(): pass); return true
		"cabinet": _quick_event(2, 0, 0, ""); return true
		"practice": _quick_event(2, 0, 0, ""); return true
		"exam": _quick_event(2, 0, 0, ""); return true
		"touge": _quick_event(3, 0, 2, ""); return true
		"circuit": _quick_event(5, 0, 2, ""); return true
		"snowrun": _quick_event(6, 0, 0, ""); return true
		"restore":
			_repair_parts(false); _repair()
			var all: Dictionary = save.mismatch; all.erase(String(CARS[car_idx][0])); save.mismatch = all
			var dd: Dictionary = save.dmg; dd.erase(String(CARS[car_idx][0])); save.dmg = dd
			_spawn_car(); _toast("Restored: matching factory panels, fresh paint, every lamp working.", Color(P.col)); return false
		"photo":
			if not _spoiler_ok(): _toast("Daichi keeps the workshop locked for now.", MUTED); return false
			_story_play(_beats_merge([], _beats_for("c5_5", "win")), 0, String(P.name).to_upper(), "The Photo", func(): pass); return true
	return false

# ================================================================= input devices: keyboard/mouse, controller, touch
# The last device used decides the on-screen hints, whether the touch pad is shown and whether
# menus get controller focus. Touch-generated mouse events (device -1) never count as a mouse.
var input_dev := "kb"
var _focus_t := 0.0

func _input_boot() -> void:
	if OS.has_feature("mobile") or (OS.has_feature("web") and DisplayServer.is_touchscreen_available() and Input.get_connected_joypads().is_empty()):
		input_dev = "touch"
	elif Input.get_connected_joypads().size() > 0: input_dev = "pad"
	Input.joy_connection_changed.connect(_on_joy_changed)
	_set_input_dev(input_dev, true)

func _on_joy_changed(_dev: int, connected: bool) -> void:
	if connected: _set_input_dev("pad")
	elif input_dev == "pad": _set_input_dev("touch" if OS.has_feature("mobile") else "kb")

func _input(e: InputEvent) -> void:
	var d = input_dev
	if e is InputEventScreenTouch or e is InputEventScreenDrag: d = "touch"
	elif e is InputEventJoypadButton and e.pressed: d = "pad"
	elif e is InputEventJoypadMotion and absf(e.axis_value) > 0.45: d = "pad"
	elif e is InputEventKey and e.pressed: d = "kb"
	elif e is InputEventMouseButton and e.pressed and e.device != -1: d = "kb"
	if d != input_dev: _set_input_dev(d)

func _set_input_dev(d: String, quiet := false) -> void:
	var was = input_dev; input_dev = d
	_touch_vis()
	if state == S.RACE and lbl.has("hint"): lbl.hint.text = _drive_hint()
	if d != "touch" and touch is TouchDrive: (touch as TouchDrive).release_all()
	_pad_focus_mode(d == "pad")
	if not quiet and was != d and is_inside_tree() and lbl.has("toast"):
		_toast({"kb": "Keyboard & mouse", "pad": "Controller", "touch": "Touch controls"}[d], MUTED)

func _drive_hint() -> String:
	match input_dev:
		"pad": return "RT gas · LT brake · left stick steer · X / RB e-brake · Y reset · R3 radio · Back menu"
		"touch": return "left side: tap or slide to steer · right side: GAS · BRAKE · E-BRAKE"
	return "W/↑ gas · S/↓ brake · A/D steer · Space/Shift e-brake · R reset · N radio · Esc menu"

var race_assisted := false
func _toggle_assist() -> void:
	save.assist = not bool(save.assist); _write_save(); _menu_text()
	_toast("Drift assist ON · auto throttle · half XP · not used online" if bool(save.assist) else "Drift assist off", RED if bool(save.assist) else MUTED)

func _toggle_tsteer() -> void:
	save.tsteer = 1 - int(save.tsteer); _write_save(); _menu_text()
	if touch is TouchDrive: (touch as TouchDrive).tilt = int(save.tsteer) == 1

func _toggle_tgas() -> void:
	save.tgas = not bool(save.tgas); _write_save(); _menu_text()
	if touch is TouchDrive: (touch as TouchDrive).auto_gas = bool(save.tgas)

# controller menus: every button becomes focusable and the topmost open panel gets focus,
# so the d-pad / stick + A navigate the UI (Godot's ui_* actions). Never during driving or story.
func _pad_focus_mode(on: bool) -> void:
	if hud == null: return
	for b in hud.find_children("*", "BaseButton", true, false):
		if b is BaseButton: (b as BaseButton).focus_mode = Control.FOCUS_ALL if on else Control.FOCUS_NONE
	if not on:
		var fo = get_viewport().gui_get_focus_owner()
		if fo: fo.release_focus()

func _pad_focus_tick(dt: float) -> void:
	if input_dev != "pad": return
	_focus_t -= dt
	if _focus_t > 0.0: return
	_focus_t = 0.25
	var driving = state == S.RACE and (poi_panel == null or not is_instance_valid(poi_panel))
	var fo = get_viewport().gui_get_focus_owner()
	if driving or _story_active():
		if fo: fo.release_focus()
		return
	if fo and fo.is_visible_in_tree(): return
	_pad_focus_mode(true)
	var kids = hud.get_children(); kids.reverse()
	for k in kids:
		if not (k is Control) or not k.is_visible_in_tree() or k == touch: continue
		for b in k.find_children("*", "BaseButton", true, false):
			if b.is_visible_in_tree() and not b.disabled:
				b.grab_focus(); return

# Multi-touch driving pad. Left 45% of the screen steers: tap the left or right half of it for full
# lock, or put a thumb down and slide for analog steering. Right side has three pedals you can slide
# between without lifting (gas, brake, e-brake). Every finger is tracked on its own.
class TouchDrive extends Control:
	var blocked: Callable
	var on_pause: Callable
	var on_reset: Callable
	var auto_gas := false
	var tilt := false
	var tilt_zero := 0.0
	var fingers := {}
	var _font: Font
	func _ready() -> void:
		_font = ThemeDB.fallback_font
	# notches / rounded corners: keep every control inside the display's safe area
	func _inset() -> Rect2:
		var full = Rect2(Vector2.ZERO, size)
		if not OS.has_feature("mobile"): return full
		var ws = Vector2(DisplayServer.window_get_size())
		if ws.x <= 0.0: return full
		var sa = DisplayServer.get_display_safe_area(); var k = size / ws
		var l = maxf(0.0, sa.position.x * k.x); var r = maxf(0.0, (ws.x - sa.end.x) * k.x); var b = maxf(0.0, (ws.y - sa.end.y) * k.y); var t = maxf(0.0, sa.position.y * k.y)
		return Rect2(Vector2(l, t), size - Vector2(l + r, t + b))
	func _pedals() -> Dictionary:
		var R = _inset(); var w = R.end.x; var h = R.end.y; var u = clampf(size.y / 720.0, 0.8, 1.6)
		return {"accel": [Vector2(w - 140 * u, h - 150 * u), 105 * u, "GAS"],
			"brake": [Vector2(w - 345 * u, h - 105 * u), 82 * u, "BRAKE"],
			"handbrake": [Vector2(w - 165 * u, h - 360 * u), 82 * u, "E-BRAKE"],
			"reset": [Vector2(w - 360 * u, h - 300 * u), 44 * u, "⟲"],
			"pause": [Vector2(R.position.x + 56 * u, R.position.y + 56 * u), 40 * u, "II"]}
	func _role(p: Vector2) -> String:
		var P0 = _pedals()
		for k0 in ["pause", "reset"]:
			if p.distance_to(P0[k0][0]) < P0[k0][1] * 1.4: return k0
		if p.x < size.x * 0.45 and p.y > size.y * 0.3: return "tiltbtn" if tilt else "steer"
		var best = ""; var bd = INF; var P = _pedals()
		for k in P:
			if k == "pause" or k == "reset": continue
			var d = p.distance_to(P[k][0])
			if d < P[k][1] * 1.3 and d < bd: best = k; bd = d
		return best
	func _input(e: InputEvent) -> void:
		if not is_visible_in_tree() or (blocked.is_valid() and blocked.call()):
			if not fingers.is_empty(): release_all()
			return
		if e is InputEventScreenTouch:
			if e.pressed:
				var r = _role(e.position)
				if r == "": return
				if r == "pause" or r == "reset":
					Input.vibrate_handheld(12)
					var cb: Callable = on_pause if r == "pause" else on_reset
					get_viewport().set_input_as_handled()
					if cb.is_valid(): cb.call()
					return
				if r == "tiltbtn": tilt_zero = Input.get_accelerometer().y; get_viewport().set_input_as_handled(); return
				fingers[e.index] = {"role": r, "o": e.position, "p": e.position, "drag": false}
				if r == "handbrake": Input.vibrate_handheld(18)
				_apply(); get_viewport().set_input_as_handled()
			elif fingers.has(e.index):
				fingers.erase(e.index); _apply(); get_viewport().set_input_as_handled()
		elif e is InputEventScreenDrag and fingers.has(e.index):
			var f: Dictionary = fingers[e.index]; f.p = e.position
			if f.role == "steer":
				if absf(e.position.x - f.o.x) > 16.0: f.drag = true
			else:
				var r2 = _role(e.position)
				if r2 in ["accel", "brake", "handbrake"] and r2 != f.role:
					f.role = r2
					if r2 == "handbrake": Input.vibrate_handheld(18)
			_apply(); get_viewport().set_input_as_handled()
	func _steer_value() -> float:
		var v = 0.0
		if tilt:      # landscape phone: rolling the device left/right steers; tap the left side to re-centre
			var a = Input.get_accelerometer()
			var o = DisplayServer.screen_get_orientation()
			var g = a.y if o == DisplayServer.SCREEN_LANDSCAPE else -a.y
			v = clampf((g - tilt_zero) / 4.0, -1.0, 1.0)
			if absf(v) < 0.06: v = 0.0
			return v
		for i in fingers:
			var f = fingers[i]
			if f.role != "steer": continue
			if f.drag: v = clampf((f.p.x - f.o.x) / (size.x * 0.09), -1.0, 1.0)
			else: v = -1.0 if f.o.x < size.x * 0.225 else 1.0
		return v
	func _held(role: String) -> bool:
		for i in fingers:
			if fingers[i].role == role: return true
		return false
	func _apply() -> void:
		var st = _steer_value()
		_act("left", maxf(0.0, -st)); _act("right", maxf(0.0, st))
		var brk = _held("brake")
		_act("accel", 1.0 if (_held("accel") or (auto_gas and not brk)) else 0.0)
		_act("brake", 1.0 if brk else 0.0)
		_act("handbrake", 1.0 if _held("handbrake") else 0.0)
		queue_redraw()
	func _act(act: String, v: float) -> void:
		if v > 0.01: Input.action_press(act, v)
		else: Input.action_release(act)
	func release_all() -> void:
		fingers.clear()
		for a in ["left", "right", "accel", "brake", "handbrake"]: Input.action_release(a)
		queue_redraw()
	func _notification(what: int) -> void:
		if what == NOTIFICATION_VISIBILITY_CHANGED and not visible: release_all()
	func _process(_dt: float) -> void:
		if visible and tilt and not (blocked.is_valid() and blocked.call()): _apply()
		if visible and auto_gas and fingers.is_empty() and not (blocked.is_valid() and blocked.call()): Input.action_press("accel", 1.0)
	func _draw() -> void:
		var h = size.y; var w = size.x
		# steering area: two chevrons and the analog thumb when sliding (tilt mode: a level gauge)
		var sy = _inset().end.y - 140.0
		if tilt:
			var sv = _steer_value(); var c0 = Vector2(w * 0.22, sy)
			draw_arc(c0, 90.0, PI * 1.15, PI * 1.85, 32, Color(1, 1, 1, 0.3), 6.0)
			var ang = PI * 1.5 + sv * PI * 0.35
			draw_line(c0, c0 + Vector2(cos(ang), sin(ang)) * 90.0, Color("#f20b36"), 6.0)
			if _font: draw_string(_font, c0 + Vector2(-70, 40), "TILT · tap to centre", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(1, 1, 1, 0.6))
		for k in (0 if tilt else 2):
			var cx = _inset().position.x + w * (0.11 if k == 0 else 0.33); var dirx = -1.0 if k == 0 else 1.0
			var on = (_steer_value() < -0.05) if k == 0 else (_steer_value() > 0.05)
			var col = Color(1, 1, 1, 0.55 if on else 0.22)
			draw_circle(Vector2(cx, sy), 74.0, Color(0, 0, 0, 0.25))
			draw_arc(Vector2(cx, sy), 74.0, 0, TAU, 40, col, 3.0)
			var pts = PackedVector2Array([Vector2(cx + dirx * 26, sy), Vector2(cx - dirx * 14, sy - 30), Vector2(cx - dirx * 14, sy + 30)])
			draw_colored_polygon(pts, col)
		for i in fingers:
			var f = fingers[i]
			if f.role == "steer" and f.drag:
				draw_line(f.o, Vector2(f.p.x, f.o.y), Color(1, 1, 1, 0.4), 4.0)
				draw_circle(Vector2(f.p.x, f.o.y), 26.0, Color(0.95, 0.05, 0.2, 0.6))
		var P = _pedals()
		for k in P:
			var on2 = _held(k) or (k == "accel" and auto_gas and not _held("brake"))
			if k == "pause" or k == "reset":
				draw_circle(P[k][0], P[k][1], Color(0, 0, 0, 0.35)); draw_arc(P[k][0], P[k][1], 0, TAU, 32, Color(1, 1, 1, 0.5), 2.0)
				if _font:
					var tw0 = _font.get_string_size(P[k][2], HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x
					draw_string(_font, P[k][0] + Vector2(-tw0 * 0.5, 8), P[k][2], HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color(1, 1, 1, 0.8))
				continue
			var c = Color("#f20b36") if k == "accel" else (Color("#ffb347") if k == "handbrake" else Color("#8fa7ff"))
			draw_circle(P[k][0], P[k][1], Color(c, 0.45 if on2 else 0.16))
			draw_arc(P[k][0], P[k][1], 0, TAU, 48, Color(c, 0.9 if on2 else 0.5), 3.0)
			if _font:
				var fs = 22; var tw = _font.get_string_size(P[k][2], HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
				draw_string(_font, P[k][0] + Vector2(-tw * 0.5, 8), P[k][2], HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(1, 1, 1, 0.85))

# ================================================================= mobile performance
# Phones run the Mobile renderer: SDFGI/SSAO/SSIL/volumetrics are unavailable there anyway, so the
# budget goes to resolution and frame rate. A dynamic-resolution governor keeps 60 fps (FSR 1 upscale
# below 85%), small scenery and lamps fade out with distance, particle counts are halved and shadow
# maps are smaller. Desktop is untouched.
var dyn_scale := 1.0
var _fps_acc := 0.0
var _fps_n := 0
func _is_mobile() -> bool:
	return OS.has_feature("mobile") or OS.has_feature("web_android") or OS.has_feature("web_ios")

func _mobile_quality() -> void:
	if not _is_mobile(): return
	var vp = get_viewport()
	vp.msaa_3d = Viewport.MSAA_DISABLED
	vp.screen_space_aa = Viewport.SCREEN_SPACE_AA_FXAA if gfx >= 1 else Viewport.SCREEN_SPACE_AA_DISABLED
	RenderingServer.directional_shadow_atlas_set_size(1024 if gfx == 0 else 2048, true)
	sun.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL if gfx < 2 else DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
	sun.directional_shadow_max_distance = [40.0, 60.0, 80.0][gfx]
	RenderingServer.directional_soft_shadow_filter_set_quality(RenderingServer.SHADOW_QUALITY_HARD if gfx < 2 else RenderingServer.SHADOW_QUALITY_SOFT_VERY_LOW)
	env.glow_enabled = gfx >= 1
	if cam: cam.far = 700.0
	dyn_scale = [0.7, 0.85, 1.0][gfx]
	_apply_dyn_scale()

func _apply_dyn_scale() -> void:
	var vp = get_viewport()
	vp.scaling_3d_mode = Viewport.SCALING_3D_MODE_FSR if dyn_scale < 0.85 and not OS.has_feature("web") else Viewport.SCALING_3D_MODE_BILINEAR
	vp.scaling_3d_scale = dyn_scale

func _dyn_res_tick(dt: float) -> void:
	if not _is_mobile() or state != S.RACE: return
	_fps_acc += dt; _fps_n += 1
	if _fps_acc < 2.0: return
	var fps = _fps_n / _fps_acc; _fps_acc = 0.0; _fps_n = 0
	var top = [0.8, 0.9, 1.0][gfx]
	if fps < 50.0 and dyn_scale > 0.55: dyn_scale = maxf(0.55, dyn_scale - (0.1 if fps < 38.0 else 0.05)); _apply_dyn_scale()
	elif fps > 58.5 and dyn_scale < top: dyn_scale = minf(top, dyn_scale + 0.05); _apply_dyn_scale()

func _mobile_trim() -> void:
	if not _is_mobile() or track_root == null: return
	var far = [110.0, 150.0, 200.0][gfx]
	for g in track_root.find_children("*", "GeometryInstance3D", true, false):
		var gi: GeometryInstance3D = g
		var ab = gi.get_aabb()
		if gi.material_override != null and (gi.material_override == road_mat or gi.material_override == ground_mat): continue
		if gi is MultiMeshInstance3D or ab.size.length() < 45.0:     # never the road or terrain
			gi.visibility_range_end = far; gi.visibility_range_end_margin = 15.0
			gi.visibility_range_fade_mode = GeometryInstance3D.VISIBILITY_RANGE_FADE_DISABLED
			if ab.size.length() < 3.0: gi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for l in track_root.find_children("*", "Light3D", true, false):
		var lt: Light3D = l
		lt.shadow_enabled = false
		if lt is OmniLight3D or lt is SpotLight3D:
			lt.distance_fade_enabled = true; lt.distance_fade_begin = far * 0.45; lt.distance_fade_length = 20.0
	for p in get_tree().root.find_children("*", "GPUParticles3D", true, false):
		if not p.has_meta("full_amount"): p.set_meta("full_amount", p.amount); p.amount = maxi(8, int(p.amount * (0.35 if gfx == 0 else 0.55)))
