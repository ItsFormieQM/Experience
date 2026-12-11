if !visible {
	exit
}
if global.interacted_c {
}
if inventory_state {
	global.canmove = false
	if global.s_press {
		
	}
}
//if t == 0 {
//	global.interacted_f = true
//	xstart = x
//	cmd_noclip()
//}
//if t >= 0 && t <= 50*framescale {
//	t++
//	keyboard_key_press(vk_left)
//}
//else {
//	keyboard_key_release(vk_left)
//	sdm($"TIMER YO THE FRAME: {t}")
//	sdm($"XPOS: {abs(xstart)-abs(x)}")
//}

if !global.flag[Flag.On_Battle] {
	
	if global.flag[Flag.Player_Running] {
		sp = 4
	}
	else {
		sp = 3
	}
	if global.canmove {
		if floor(image_index) == 1 || floor(image_index) == 3{
			if !onwater {
				if timer >= round(60/sp)+5{
					snd_play(snd_footstep1)
					timer = 0
				}
			}
			else {
				if timer >= round(60/sp)+5{
					snd_play(snd_splash,1.5)
					timer = 0
				}
			}
			
		}
		if !global.cutscene {
			if global.interacted_f {
				global.flag[Flag.Player_Running] = !global.flag[Flag.Player_Running]
	
			}
			if global.a_held {
				
				x -= sp / framescale
				
				image_speed = floor(sp / 2)
				dir = Left
				previnp = dir
				if !noclip
					if place_meeting(x - 1,y,obj_wall) {
			
						x += sp / framescale
						previnp = noone
						global.a_held = false
					}
		
			}
			
			else if global.d_held {
				x += sp / framescale
				image_speed = floor(sp / 2)
				dir = Right
				previnp = dir
				if !noclip
					if place_meeting(x + 1,y,obj_wall) {
						x -= sp  / framescale
						previnp = noone
						global.d_held = false
					}
		
			}
			if global.w_held {
				y -= sp / framescale
				image_speed = floor(sp / 2)
				dir = Up
				previnp = dir
				if !noclip
					if place_meeting(x,y - 1,obj_wall) {
			
						y += sp / framescale
						previnp = noone
						global.w_held = false
					}
		
			}
			else if global.s_held {
				y += sp / framescale
				image_speed = floor(sp / 2)
				dir = Down
				previnp = dir
				
				if !noclip
					if place_meeting(x,y + 1,obj_wall) {
			
						y -= sp / framescale
						previnp = noone
						global.s_held = false
					}
		
			}
			
		}
	}
	if (!global.canmove) || (!global.w_held && !global.a_held && !global.s_held && !global.d_held && !jump_state) {
		ran = false
		if sprite_index == spr_mainchara_l || sprite_index == spr_mainchara_r {
			if floor(image_index) % 2 == 0 {
				image_index = 0
				image_speed = 0
			}
			
		}
		else {
			if floor(image_index) % 2 == 0 {
				image_index = 0
				image_speed = 0
			}
		}
		previnp = noone
	}	
	else if global.canmove {
		if !ran {
			ran = true
			image_index = 0
			image_index = 1
			timer = 60
		}
	}
	
	if true {
		if dir == Down {
			sprite_index = spr_mainchara_d
			direction = 270
		}
		if dir == Right {
			sprite_index = spr_mainchara_r
			direction = 0
		}
		if dir == Up {
			sprite_index = spr_mainchara_u
			direction = 90
		}
		if dir == Left {
			sprite_index = spr_mainchara_l
			direction = 180
		}
	}
	
}
if image_index != 0 {
	timer += 1 / framescale
}	



