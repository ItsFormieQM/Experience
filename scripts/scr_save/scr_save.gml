function scr_save(savepoint_id){
	if global.osflavor == Mobile {
		saf_save(savepoint_id)
		exit
	}
	var filename = global.save_folder + "savedata.txt"
	sdm(filename)
	if file_exists(filename) {
		file_delete(filename)
	}
	if !instance_exists(obj_mainchara) {
		return -1
	}
	var file = file_text_open_write(filename)
	
	// player room line 1
	file_text_write_string(file,room_get_name(room))
	file_text_writeln(file)
		
	// player x line 2
	file_text_write_real(file,obj_mainchara.x)
	file_text_writeln(file)
	
	// player y line 3
	file_text_write_real(file,obj_mainchara.y)
	file_text_writeln(file)
	
	// custom room name, ion think ts is unused btw
	file_text_write_string(file,scr_get_custom_roomname(room))
	file_text_writeln(file)
	
	// time in frames line 5
	file_text_write_real(file,global.time)
	file_text_writeln(file)
	
	// lv line 6
	file_text_write_real(file,global.lv)
	file_text_writeln(file)
	
	// slot number of the nearest warp marker line 7
	file_text_write_real(file,savepoint_id)
	file_text_writeln(file)
	
	// lines idk
	for (var i = 0; i < len(global.hp) && i < len(global.maxhp); i++) {
		file_text_write_real(file,global.hp[i])
		file_text_writeln(file)
		file_text_write_real(file,global.maxhp[i])
		file_text_writeln(file)
	}
	file_text_write_string(file,"end of hp")
	file_text_writeln(file)
	
	// itemer
	for (var i = 0; i < len(global.player_items); i++) {
		file_text_write_string(file,global.player_items[i])
		file_text_writeln(file)
	}
	file_text_close(file)
	// FLAGS SAVING
	filename = global.save_folder + "flags.json"
	if file_exists(filename) {
		file_delete(filename)
	}
	file = file_text_open_write(filename)
	for (var i = 0; i < Flag.COUNT; i++) {
		if !is_bool(global.flag[i]) {
			if i == 11 {
				file_text_write_string(file,global.flags_name[i] + ": "+ string("false"))
				file_text_writeln(file)
			}
			else {
				file_text_write_string(file,global.flags_name[i] + ": "+ string(global.flag[i]))
				file_text_writeln(file)
			}
		}
		else {
			file_text_write_string(file,global.flags_name[i] + ": "+ string(global.flag[i] ? "true":"false"))
			file_text_writeln(file)
		}
	}
	file_text_close(file)
	var sjson = global.save_folder + "items.json"
	// items as json
	if file_exists(sjson) {
		file_delete(sjson)
	}
	var ijson = file_text_open_write(sjson) 
	file_text_write_string(ijson,json_stringify(global.player_items,false))
	file_text_close(ijson)
}
function saf_save(sid) {
	
	var fdir = $"/Chapter 1/save{global.save_index}"
	
	if saf_directory_exists(fdir) {
		var tfdir = $"/Chapter 1"
		saf_directory_remove(fdir)
		saf_directory_create(tfdir, $"save{global.save_index}")
	}
	else {
		var tfdir = $"/Chapter 1"
		saf_directory_create(tfdir, $"save{global.save_index}")
	}
	var file = saf_file_text_open_write(fdir,"savedata.txt")
	// player room line 1
	saf_file_text_write_string(file,room_get_name(room))
	saf_file_text_writeln(file,"")
		
	// player x line 2
	saf_file_text_write_real(file,obj_mainchara.x)
	saf_file_text_writeln(file,"")
	
	// player y line 3
	saf_file_text_write_real(file,obj_mainchara.y)
	saf_file_text_writeln(file,"")
	
	// custom room name, ion think ts is unused btw
	saf_file_text_write_string(file,string_replace_all(scr_get_custom_roomname(room)," ","_"))
	saf_file_text_writeln(file,"")
	
	// time in frames line 5
	saf_file_text_write_real(file,global.time)
	saf_file_text_writeln(file,"")
	
	// lv line 6
	saf_file_text_write_real(file,global.lv)
	saf_file_text_writeln(file,"")
	
	// slot number of the nearest warp marker line 7
	saf_file_text_write_real(file,savepoint_id)
	saf_file_text_writeln(file,"")
	
	// lines idk
	for (var i = 0; i < len(global.hp) && i < len(global.maxhp); i++) {
		saf_file_text_write_real(file,global.hp[i])
		saf_file_text_writeln(file,"")
		saf_file_text_write_real(file,global.maxhp[i])
		saf_file_text_writeln(file,"")
	}
	saf_file_text_write_string(file,"end of hp")
	saf_file_text_writeln(file,"")
	
	// itemer
	for (var i = 0; i < len(global.player_items); i++) {
		saf_file_text_write_string(file,global.player_items[i])
		saf_file_text_writeln(file,"")
	}
	saf_file_text_close(file)
	// FLAGS SAVING
	
	if saf_file_exists(fdir,"flags.txt") {
		saf_file_remove(fdir,"flags.txt")
	}
	
	file = saf_file_text_open_write(fdir,"flags.txt")
	for (var i = 0; i < Flag.COUNT; i++) {
		if !is_bool(global.flag[i]) {
			if i == 11 {
				saf_file_text_write_string(file,global.flags_name[i] + ": "+ string("false"))
				saf_file_text_writeln(file,"")
			}
			else {
				saf_file_text_write_string(file,global.flags_name[i] + ": "+ string(global.flag[i]))
				saf_file_text_writeln(file,"")
			}
		}
		else {
			saf_file_text_write_string(file,global.flags_name[i] + ": "+ string(global.flag[i] ? "true":"false"))
			saf_file_text_writeln(file,"")
		}
	}
	saf_file_text_close(file)
	if saf_file_exists(fdir,"items.json") {
		saf_file_remove(fdir,"items.json")
		
	}
	saf_file_create(fdir,"items.json","application/json")
	file = saf_file_text_open_write(fdir,"items.json")
	saf_file_text_write_string(file,json_stringify(global.player_items,false))
	saf_file_text_close(file)
}