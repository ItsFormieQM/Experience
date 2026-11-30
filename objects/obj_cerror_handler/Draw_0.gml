draw_sprite(
	spr_black,
	0,
	camx_ab,
	camy_ab
)
var sett = draw_get_settings()
draw_set_halign(fa_center)
draw_set_valign(fa_top)
draw_set_font(fnt_main_battletxt)
draw_set_colour(c_white)
draw_text(320,180,"An exception has occured!\nIt has been printed in the console.")
draw_text(320,280,"Press Enter to ignore.")
draw_text(320,280+40,"Press Shift to close the game.")
if keyboard_check_pressed(vk_enter) {
	instance_destroy()
	
}
else if keyboard_check_pressed(vk_shift) {
	cmd_end()
}
draw_set_settings(sett)