if !global.flag[Flag.On_Battle] {
	
	
	if move_l {
		x -= sp/framescale
		image_speed = sp / 2
		dir = Left
		if !noclip {
			//if place_meeting(x - 1,y,obj_wall) {
			//	x += sp/framescale
			//}
		}
	}
	if move_r {
		x += sp/framescale
		image_speed = sp / 2
		dir = Right
		if !noclip {
			//if place_meeting(x + 1,y,obj_wall) {
			//	x -= sp /framescale
			//}
		}
	}
	if move_u {
		y -= sp/framescale
		image_speed = sp / 2
		dir = Up
		if !noclip {
			//if place_meeting(x,y - 1,obj_wall) {
			//	y += sp/framescale
			//}
		}
	}
	if move_d {
		y += sp/framescale
		image_speed = sp / 2
		dir = Down
		if !noclip {
			//if place_meeting(x,y + 1,obj_wall) {
			//	y -= sp	/framescale
			//}
		}
	}
	if !switched_sprite {
		if !moving {
			ran = false
			if floor(image_index) % 2 == 0 {
				image_index = 0
				image_speed = 0
			}
		
		}	
		else {
			if !ran {
				ran = true
				image_index = 1
			}
		}
	}
	
	
}

if !global.cutscene {
	instance_destroy()
	//obj_mainchara.x = x
	//obj_mainchara.y = y

	sdm(global.actors)
}
