timer++
global.time++
if keyboard_check_pressed(vk_f4) && global.osflavor == PC {
	global.is_fs = !global.is_fs
	window_center()
	scr_save_preferences()
}

if keyboard_check_pressed(vk_numpad1) {
	cmd_kill()
}
if keyboard_check(ord("E")) {
	sactive = true
	if game_get_speed(gamespeed_fps) != 20 {
		game_set_speed(20,gamespeed_fps)
	}
}
else {
	sactive = false
	if game_get_speed(gamespeed_fps) == 20 {
		game_set_speed(60*framescale,gamespeed_fps)
	}
}
window_set_fullscreen(global.is_fs)
global.is_fs = window_get_fullscreen()
