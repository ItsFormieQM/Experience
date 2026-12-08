index = 0
choicer = 0
max_save_files = 5
choices = [
	"Continue",
	"Copy",
	"Erase",
]
event_user(0)
sett_i = 0
sdm("wtf")
opened_settings = false
erase_file = function(file) {
	if global.osflavor != Mobile {
		if file_exists(file) {
			file_delete(file)
		}
		values = get_values()
		save_files = save_files_list()
	}
	else {
		sdm("filerr")
		sdm(file)
		var twosf = exclusive_saf_separate(file)
		sdm("twosf")
		sdm(twosf)
		if saf_file_exists(twosf[0],twosf[1]) {
			//saf_file_remove(twosf[0],twosf[1])
			saf_directory_remove(twosf[0])
			
		}
		values = get_values()
		save_files = save_files_list()
	}
}

loaded = false
save_files_list = function() {
	if global.osflavor != Mobile {
		var save_files_found = []
		var file = noone
		for (var i = 1; i <= max_save_files; i++) {
			global.save_folder = $"{game_save_id}Chapter {global.chapter}/save{i}/"
			sdm(global.save_folder)
			file = file_find_first(global.save_folder + "savedata.txt", fa_none)
			if file == "" {
				array_push(save_files_found,{location: noone})
				file_find_next()
			}
			else {
				array_push(save_files_found,{location: global.save_folder + "savedata.txt"})
				file_find_next()
			}
		}
		file_find_close()
		return save_files_found
	}
	else {
		
		var save_files_found = []
		var sdir = $"/Chapter 1/"
		for (var i = 1; i <= max_save_files; i++) {
			//var temp = json_parse(saf_directory_get_contents(sdir+$"save{i}"))
			//for (var j = 0; j < temp.file_length; j++) {
			//	if len(temp) > 0 {
			//		array_push(save_files_found,{location: $"/Chapter {global.chapter}/save{i}/" + "savedata.txt"})
			//	}
			//	else {
			//		array_push(save_files_found,{location: noone})
			//		break
			//	}
			//}
			if saf_file_exists($"{sdir}save{i}","savedata.txt") {
				array_push(save_files_found,{location: $"/Chapter {global.chapter}/save{i}/" + "savedata.txt"})
			}
			else {
				array_push(save_files_found,{location: noone})
			}
		}
		return save_files_found
	}
}
get_values = function() {
	var values = []
	var save_files = save_files_list()
	sdm($"savefiles: {save_files}")
	if global.osflavor != Mobile {
		for (var i = 0; i < array_length(save_files); i++) {
			var temp_value = scr_get_savefile_values(save_files[i].location)
			array_push(values,temp_value)
		}
	}
	else {
		for (var i = 0; i < array_length(save_files); i++) {
			var bru = exclusive_saf_separate(save_files[i].location)
			sdm($"BRU: {bru}")
			var temp_value = scr_get_savefile_values(bru[0])
			array_push(values,temp_value)
		}
	}
	return values
}
alpha = 1
values = get_values()
save_files = save_files_list()
sdm(save_files_list())
sdm(get_values())