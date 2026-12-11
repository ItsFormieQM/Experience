if visible {
	if !lagreduce {
		values = scr_get_savefile_values()
		ran = false
		lagreduce = true
	}
	
	global.canmove = false
	if !file_saved && canmove {
		if global.d_press {
			i++
			check_values()
		}
		else if global.a_press {
			i-- 
			check_values()
		}
	}
	if global.interacted {
		if file_saved {
			visible = false
			global.canmove = true
			global.interacted = false
			lagreduce = false
			exit
		}
		if i == 0 {
			
			ran = false
			successsave()
			values = scr_get_savefile_values()
			
		}
		else if i == 1 {
			visible = false
			global.canmove = true
			global.interacted = false
			lagreduce = false
		}
		
	}
	
}
else {
	file_saved = false
	colour = c_white
	ran = false
}