var dsett = draw_get_settings()
if active {
	draw_set_valign(fa_top)
	draw_set_halign(fa_left)
	draw_set_colour(c_white)
	draw_set_font(fnt_main_battletxt_small)
	for (var i = 0; i < len(rooms); i++) {
		if index == i {
			draw_set_colour(c_yellow)
		}
		draw_text(20+camx_ab,(20+(18*i))+camy_ab,room_get_name(rooms[i]))
		draw_set_colour(c_white)
	}
}
draw_set_settings(dsett)