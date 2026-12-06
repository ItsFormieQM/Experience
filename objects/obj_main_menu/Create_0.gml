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
	if file_exists(file) {
		file_delete(file)
	}
	values = get_values()
	save_files = save_files_list()
}

loaded = false
save_files_list = function() {
	if global.osflavor == Mobile {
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
		for (var i = 0; i <= max_save_files; i++) {}
	}
}
get_values = function() {
	var values = []
	var save_files = save_files_list()
	for (var i = 0; i < array_length(save_files); i++) {
		var temp_value = scr_get_savefile_values(save_files[i].location)
		array_push(values,temp_value)
	}
	return values
}
alpha = 1
values = get_values()
save_files = save_files_list()
sdm(save_files_list())
sdm(get_values())