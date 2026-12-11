if i_exists(player) {
	if keyboard_check_pressed(ord("1")) {
		active = !active
		if active {
			global.canmove = false
		}
		else {
			global.canmove = true
		}
	}
}
if active {
	if global.w_press {
		index--
		if index < 0 {
			index = len(rooms)-1
		}
	}
	else if global.s_press {
		index++
		if index >= len(rooms) {
			index = 0
		}
	}
	else if global.interacted {
		room_goto(rooms[index])
		global.interacted = false
		active = false
	}
}