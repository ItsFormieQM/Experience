function cmd_load(file = 1){
	if !string_canbe_int(file) {
		return -1
	}
	global.cutscene = false
	file = integer_floor(real(file))
	var max_save_files = 5
	if file > max_save_files {
		file = max_save_files
	}
	if file <= 0 {
		file = 1
	}
	if global.osflavor != Mobile {
		global.save_folder = $"{game_save_id}Chapter {global.chapter}/save{file}/"
	}
	else {
		global.save_folder = $"/Chapter {global.chapter}/save{file}"
	}
	sdm(global.save_folder)
	scr_load()  
	return 0
}