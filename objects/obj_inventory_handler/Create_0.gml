astate = false
first_menu_len = 4
first_menu_i = 0
first_menu = false
othermenu = Pause_Options.NOONE
othermenu_i = 0
itemlen = MaxItems
itemselop = false
itemop = Pause_ItemOptions.USE
enum Pause_Options {
	NOONE = -1,
	ITEM,
	STAT,
	CELL,
	SETT
}
enum Pause_ItemOptions {
	USE,
	INFO,
	DROP,
	COUNT,
}