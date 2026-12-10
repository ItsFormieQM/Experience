
if astate {
	var sett = draw_get_settings()
	var cx = camx_ab
	var cy = camy_ab
	var scoffer = 5
	draw_set_colour(c_white)
	
	draw_rectangle((16*2 + cx), (16*2 + cy), (86*2 + cx)+12, (70*2 + cy),false)
	draw_rectangle((16*2 + cx), (74*2 + cy), (86*2 + cx)+12, (147*2 + cy)+36,false)
	
	draw_set_color(c_black)
	draw_rectangle((19*2 + cx), (19*2 + cy), (83*2 + cx)+12, (67*2 + cy),false)
	draw_rectangle((19*2 + cx), (77*2 + cy), (83*2 + cx)+12, (144*2 + cy)+36,false)
	draw_set_font(fnt_mainsmall)
	draw_set_colour(c_white)
	draw_text(23*2+cx,(20*2+cy)+4,"Kris")
	draw_set_font(fnt_cryptsmall)
	var lvpos = 23*2 + cx + string_width("LV  ")
	draw_text(23*2 + cx, 40*2 + cy, "LV")
	draw_text(lvpos, 40*2 + cy, string(global.lv))
	draw_text(23*2 + cx, 49*2 + cy, "HP")
	draw_text(lvpos, 49*2 + cy, string(global.hp[0]) + "/" + string(global.maxhp[0]))
	draw_text(23*2 + cx, 58*2 + cy, "$")
	draw_text(lvpos, 58*2 + cy, string(global.player_points))
	draw_set_font(fnt_main_battletxt)
	draw_set_colour(c_white)
	if len(global.player_items) <= 0 {
		draw_set_colour(c_gray)
	}
	
	
	draw_text(42*2 + cx, 84*2 + cy, "ITEM")
	draw_set_colour(c_white)
	draw_text(42*2 + cx, 102*2 + cy, "STAT")
	draw_text(42*2 + cx, 120*2 + cy, "CELL")
	draw_text(42*2 + cx, 138*2 + cy, scr_settext("SETT","pausemenu_sett"))
	if first_menu {
		draw_sprite_ext(
			spr_small_heart,
			0,
			((42*2) - sprite_get_width(spr_small_heart))+cx,
			(((84+(first_menu_i*18))*2) + sprite_get_height(spr_small_heart))+cy,
			1,
			1,
			0,
			c_white,
			1
		)
	}
	else {
		switch othermenu {
			case Pause_Options.ITEM:
				draw_set_colour(c_white)
				var xer = 550
				draw_rectangle(95*2+cx,16*2+cy,xer+cx,465+cy,false)
				draw_set_colour(c_black)
				draw_rectangle(98*2+cx,19*2+cy,(xer-6)+cx,459+cy,false)
				draw_set_colour(c_white)
				
				for (var i = 0; i < len(global.player_items); i++) {
					draw_text(98*2+cx+50,(19*2+cy+20)+(i*30),global.player_items[i].name)
				}
				var yer = 75
				xer = 8
				draw_text(116*2+cx+xer,170*2+cy+yer,"USE")
				draw_text(116*2 + cx + 48*2+xer, 170*2+cy+yer,"INFO")
				draw_text(116*2+cx+105*2+xer,170*2+cy+yer,"DROP")
				if itemselop {
					switch itemop {
						case Pause_ItemOptions.USE:
							draw_sprite(
								spr_small_heart,
								0,
								116*2+((48*2)*itemop)-10+cx,
								170*2+cy+yer+sprite_get_height(spr_small_heart)
							)
							break
						case Pause_ItemOptions.INFO:
							draw_sprite(
								spr_small_heart,
								0,
								116*2+((48*2)*Pause_ItemOptions.INFO)-10+cx,
								170*2+cy+yer+sprite_get_height(spr_small_heart)
							)
							break
						case Pause_ItemOptions.DROP:
							draw_sprite(
								spr_small_heart,
								0,
								116*2+((48*2)*Pause_ItemOptions.DROP)+10+cx,
								170*2+cy+yer+sprite_get_height(spr_small_heart)
							)
							break
						default:
							c_error("sonion")
							break
					}
					
				}
				else {
					draw_sprite_ext(
						spr_small_heart,
						0,
						98*2+30+cx,
						(75+(othermenu_i*30))+cy,
						1,
						1,
						0,
						c_white,
						1
					)
				}
				break
			case Pause_Options.STAT:
				break
			case Pause_Options.CELL:
				break
			case Pause_Options.SETT:
				xer = 600	
				draw_set_colour(c_white)
				draw_rectangle(95*2+cx,16*2+cy,xer+cx,465+cy,false)
				draw_set_colour(c_black)
				draw_rectangle(98*2+cx,19*2+cy,(xer-6)+cx,459+cy,false)
				draw_set_colour(c_white)
				draw_set_font(fnt_main_battletxt_small)
				draw_sprite(
					spr_small_heart,
					0,
					(98*2+cx+50)-sprite_get_width(spr_small_heart),
					(19*2+cy+20)+(settindex*30)+(sprite_get_height(spr_small_heart)/2)
				)
				for (var i = 0; i < len(setts); i++) {
					if struct_exists(setts[i],"excluded") {
						draw_set_colour(c_gray)
					}
					draw_text_ext_transformed(
						98*2+cx+50,
						(19*2+cy+20)+(i*30),
						setts[i].name +string(is_method(setts[i].state) ? method_call(setts[i].state) : setts[i].state),
						1,
						999999,
						1.3,
						1.3,
						0
					)
					draw_set_colour(c_white)
				}
				break
			default:
				break
		}
	}
	draw_set_settings(sett)
}