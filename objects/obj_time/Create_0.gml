global.refreshrate = ceil(display_get_frequency())
global.fframescale = 1
global.deltatime = 1
global.chapter = string(1)
global.debug = false
var env = environment_get_variable("formerhyde")
if env == "1" {
	global.debug = true
}
application_surface_draw_enable(false)
sdm($"Deltatime: {global.deltatime}")
timer = 0
global.is_fs = false
global.langchoice = Language.en
sactive = false
scr_load_preferences()
scr_init()
if global.osflavor != Mobile {
	room_goto(room_gaster)
}
else {
	instance_create(0,0,OBJ_System)
}
if global.debug {
	var rmmanager = instance_create(0,0,obj_debug_room_manager)
	
}
texture_prefetch("Default")
hascontroller = false
enableautoz = false
enable = function() {
	enableautoz = true
	alarm[1]  =1
}
global.controllers = []
sdm(global.is_fs ? "True" : "False")
window_center()
scr_load_audio_external()
window_set_position(window_get_x(), window_get_y() - 20)
depth = -666
