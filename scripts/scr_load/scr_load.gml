function scr_load(){
	if global.osflavor == Mobile {
		scr_saf_load()
		exit
	}
	try {
		var filename = global.save_folder + "savedata.txt"
	
		if !file_exists(filename) {
			return -1
		}
		if !layer_exists("TECHNICAL") {
			layer_create(-999, "TECHNICAL")
		}
		if !instance_exists(obj_mainchara) {
			if room == room_gaster {
				instance_create(320,240,obj_mainchara)
				with obj_mainchara {
					visible = false
				}
			}
			else {
				instance_create(-666,-666,obj_mainchara)
			}
		}
	
		var file = file_text_open_read(filename)
		var rm = asset_get_index(file_text_read_string(file))
		if rm == -1 {
			c_error("wtf")
			exit
		}
		file_text_readln(file)
	
		obj_mainchara.goto_x = file_text_read_real(file)
		file_text_readln(file)
	
		obj_mainchara.goto_y = file_text_read_real(file)
		file_text_readln(file)
	
		file_text_readln(file)
		
		global.time = file_text_read_real(file)
		global.oldtime = global.time
		file_text_readln(file)
		
		global.lv = file_text_read_real(file)
		file_text_readln(file)
	
		var wm_slot = file_text_read_real(file)
		file_text_readln(file)
		var i = 0
		while true {
			var hp = file_text_read_real(file)
				
			file_text_readln(file)
			if hp == floor(0) {
				
				break
			}
			
			var maxhp = file_text_read_real(file)
			file_text_readln(file)
			
			if maxhp == floor(0) {
				
				break
			}
			global.maxhp[i] = maxhp
			global.hp[i] = hp
			i++
			
		}
		
		file_text_close(file)
	
		filename = global.save_folder + "flags.json"
		if file_exists(filename) {
			file = file_text_open_read(filename)
			for (i = 0; i <= Flag.COUNT; i++) {
				var sanitized_value = ""
				var value = file_text_read_string(file)
			
				for (var j = 1; j <= string_length(value); j++) {
					if string_char_at(value,j) == " " {
						for (var k = j + 1; k <= string_length(value); k++) {
							sanitized_value += string_char_at(value,k)
						}
						break
					}
				}
				file_text_readln(file)
				if string_canbe_int(sanitized_value) {
					sanitized_value = real(sanitized_value)
				}
				if string_canbe_bool(sanitized_value) {
					sanitized_value = bool(sanitized_value)
				}
				sdm(sanitized_value)
				global.flag[i] = sanitized_value
			}
			file_text_close(file)
			
		}
		var sjson = global.save_folder + "items.json"
		if file_exists(sjson) {
			var jbuffer = buffer_load(sjson)
			var content = buffer_read(jbuffer,buffer_string)
			try {
				
				global.player_items = json_parse(content)
				
			}
			catch (ex) {
				
			}
			
			buffer_delete(jbuffer)
		}
		instance_create(obj_mainchara.x,obj_mainchara.y,obj_warp, {target_marker_slot: wm_slot, target_room: rm, is_onload: true})
		random_set_seed(global.flag[Flag.Game_Seed],true)
	}
	catch (_exception) {
		var ri = irandom_range(room_first,room_last)
		room_goto(ri)
	}
	display_set_timing_method(tm_sleep)
	display_set_sleep_margin(30)
	
}
function scr_saf_load() {
	try {
		var fdir = $"/Chapter 1/save{global.save_index}"
		var fname = "savedata.txt"
	
		if !saf_file_exists(fdir,fname) {
			return -1
		}
		if !layer_exists("TECHNICAL") {
			layer_create(-999, "TECHNICAL")
		}
		if !instance_exists(obj_mainchara) {
			if room == room_gaster {
				instance_create(320,240,obj_mainchara)
				with obj_mainchara {
					visible = false
				}
			}
			else {
				instance_create(-666,-666,obj_mainchara)
			}
		}
	
		var file = saf_file_text_open_read(fdir,fname)
		var rm = asset_get_index(saf_file_text_readln(file))
		if rm == -1 {
			c_error("wtf")
			exit
		}
		
	
		obj_mainchara.goto_x = int(saf_file_text_readln(file))
		
	
		obj_mainchara.goto_y = int(saf_file_text_readln(file))
		
	
		//here lies shit
		saf_file_text_readln(file)
		
		global.time = int(saf_file_text_readln(file))
		global.oldtime = global.time
	
		
		global.lv = int(saf_file_text_readln(file))
		
	
		var wm_slot = int(saf_file_text_readln(file))
		
		var i = 0
		while true {
			var hp = saf_file_text_readln(file)
			if !string_canbe_int(hp) {
				break
			}
			var maxhp = saf_file_text_readln(file)
			if !string_canbe_int(maxhp) {
				break
			}
			global.maxhp[i] = int(maxhp)
			global.hp[i] = int(hp)
			i++
		}
		
		saf_file_text_close(file)
		
		
		fname = "flags.txt"
		if saf_file_exists(fdir,fname) {
			file = saf_file_text_open_read(fdir,fname)
			for (i = 0; i <= Flag.COUNT; i++) {
				var sanitized_value = ""
				var value = saf_file_text_readln(file)
			
				for (var j = 1; j <= string_length(value); j++) {
					if string_char_at(value,j) == " " {
						for (var k = j + 1; k <= string_length(value); k++) {
							sanitized_value += string_char_at(value,k)
						}
						break
					}
				}
				
				if string_canbe_int(sanitized_value) {
					sanitized_value = real(sanitized_value)
				}
				if string_canbe_bool(sanitized_value) {
					sanitized_value = bool(sanitized_value)
				}
				sdm(sanitized_value)
				global.flag[i] = sanitized_value
			}
			saf_file_text_close(file)
		}
		
		fname = "items.json"
		if saf_file_exists(fdir,fname) {
			var jstr = ""
			file = saf_file_text_open_read(fdir,fname)
			jstr = saf_file_text_readln(file)
			saf_file_text_close(file)
			
			
			try {
				sdm("its jstr")
				sdm(jstr)
				if jstr != "" {
					var content = json_parse(jstr)
					global.player_items = content
				}
				
			}
			catch (ex) {
				c_error("error in the items json thing", true)
			}
		}
		instance_create(obj_mainchara.x,obj_mainchara.y,obj_warp, {target_marker_slot: wm_slot, target_room: rm, is_onload: true})
		random_set_seed(global.flag[Flag.Game_Seed],true)
	}
	catch (_exception) {
		sdm(_exception)
		var ri = irandom_range(room_first,room_last)
		sdm("fucked")
		snd_play(snd_error,6)
		room_goto(ri)
		c_error("fucked",true)
	}
	display_set_timing_method(tm_sleep)
	display_set_sleep_margin(30)

}