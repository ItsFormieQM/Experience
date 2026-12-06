function scr_get_savefile_values(filename = ""){
	sdm($"OGFILENAME: {filename}")
	if global.osflavor == Mobile {
		return (scr_get_savefile_values_saf(filename))
		exit
	}
	if filename = "" {
		filename = global.save_folder + "savedata.txt"
	}
	if !file_exists(filename) {
		return [
			0,//rm,
			0,
			0,
			scr_get_custom_roomname(room),
			0,
			global.lv,
			0
		]
	}
	var file = file_text_open_read(filename)
	
	var rm = file_text_read_real(file)
	file_text_readln(file)
	
	var _x = file_text_read_real(file)
	file_text_readln(file)
	
	var _y = file_text_read_real(file)
	file_text_readln(file)
	
	var custom_rm_name = file_text_read_string(file)
	file_text_readln(file)
		
	var oldtime = file_text_read_real(file)
	file_text_readln(file)
		
	var oldlv = file_text_read_real(file)
	file_text_readln(file)
	
	var wm_slot = file_text_read_real(file)
	file_text_readln(file)
	
	file_text_close(file)
	
	return [
		rm,
		_x,
		_y,
		custom_rm_name,
		oldtime,
		oldlv,
		wm_slot
	]
}
function scr_get_savefile_values_saf(filename= "") {
	var fname = "savedata.txt"
	sdm($"filename gettersaf: {filename}")
	if filename = "" || is_undefined(filename){
		filename = $"/Chapter 1/save{global.save_index}"
	}
	sdm($"filename gettersaf: {filename}")
	if !saf_file_exists(filename,fname) {
		sdm("fro should run son")
		return [
			0,//rm,
			0,
			0,
			scr_get_custom_roomname(room),
			0,
			global.lv,
			0
		]
	}
	var file = saf_file_text_open_read(filename,fname)
	
	var rm = int64(asset_get_index(string_trim(saf_file_text_read_string(file))))
	saf_file_text_readln(file)
	var _x = int64(saf_file_text_read_real(file))
	saf_file_text_readln(file)
	
	var _y = int64(saf_file_text_read_real(file))
	saf_file_text_readln(file)
	
	var custom_rm_name = string_replace_all(saf_file_text_read_string(file),"_"," ")
	saf_file_text_readln(file)
		
	var oldtime = int64(saf_file_text_read_real(file))
	saf_file_text_readln(file)
		
	var oldlv = int64(saf_file_text_read_real(file))
	saf_file_text_readln(file)
	
	var wm_slot = int64(saf_file_text_read_real(file))
	saf_file_text_readln(file)
	
	saf_file_text_close(file)
	
	return [
		rm,
		_x,
		_y,
		custom_rm_name,
		oldtime,
		oldlv,
		wm_slot
	]
}
function exclusive_saf_separate(str) {
	var temp = ""
	var i = len(str)
	if !is_string(str) {
		return ["",""]
	}
	while i >= 1 {
		if strat(str,i) == "/" {
			break
		}
		temp += strat(str,i)
		i--
	}
	sdm($"strcpy: {[string_copy(str,1,i),temp]}")
	return [string_copy(str,1,i-1)]
}