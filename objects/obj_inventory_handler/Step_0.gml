if global.cutscene {
	exit
}

if global.interacted_x {
	if astate && first_menu {
		global.interacted_c = true
		othermenu_i = 0
	}
	if !first_menu {
		if !itemselop {
			first_menu = true
		}
		else if itemselop {
			itemselop = false
			itemop = Pause_ItemOptions.USE
		}
	}
	
	
}
if global.interacted_c {
	if !astate && !global.canmove {
		exit
	}
	astate = !astate
	if !astate {
		global.canmove = true
		othermenu_i = 0
	}
	if astate {
		snd_play(snd_menu_move,1.2)
		first_menu = true
	}
	itemselop = false
	itemop = Pause_ItemOptions.USE
}
if astate {
	
	with obj_mainchara {
		global.canmove = false
	}
	if first_menu {
		if global.w_press {
			first_menu_i--
			if first_menu_i < 0{
				first_menu_i = first_menu_len-1
			}
			snd_play(snd_menu_move,1.2)
		}
		else if global.s_press {
			first_menu_i++
			if first_menu_i >= first_menu_len {
				first_menu_i = 0
			}
			snd_play(snd_menu_move,1.2)
		}
		else if global.interacted {
			othermenu = first_menu_i
			
			switch othermenu {
				case Pause_Options.ITEM:
					if len(global.player_items) > 0 {
						break
					}
					exit
				case Pause_Options.SETT:
					settindex = 0
					break
				default:
					break
			}
			first_menu = false
			snd_play(snd_select,1.2)
		}
	}
	else {
		if othermenu == Pause_Options.ITEM {
			if len(global.player_items) > 1 {
				if !itemselop {
					if global.w_press {
						othermenu_i--
						if othermenu_i < 0{
							othermenu_i = len(global.player_items)-1
						}
						snd_play(snd_menu_move,1.2)
					}
					else if global.s_press {
						othermenu_i++
						if othermenu_i >= len(global.player_items) {
							othermenu_i = 0
						}
						snd_play(snd_menu_move,1.2)
					}
				}
			}
			if len(global.player_items) > 0 {
				if itemselop {
					if global.a_press {
						itemop--
						if itemop < 0 {
							itemop = Pause_ItemOptions.COUNT-1
						}	
						snd_play(snd_menu_move,1.2)
					}
					else if global.d_press {
						itemop++
						if itemop >= Pause_ItemOptions.COUNT {
							itemop = 0
						}
						snd_play(snd_menu_move,1.2)
					}
				}
			}
			if global.interacted {
				
				if itemselop {
					switch itemop {
						case Pause_ItemOptions.USE:
							for (var i = 0; i < len(global.player_items[othermenu_i].description[0]); i++) {
								global.msg[i] = global.player_items[othermenu_i].description[0][i]
							}
							script_execute_ext(asset_get_index(global.player_items[othermenu_i].exec),global.player_items[othermenu_i].args)
							scr_normaltextoffset()
							first_menu = true
							othermenu = Pause_Options.NOONE
							
							astate = false
							
							instance_create(0,0,obj_drawer)
							array_delete(global.player_items,othermenu_i,1)
							othermenu_i = 0
							break
						case Pause_ItemOptions.INFO:
							for (var i = 0; i < len(global.player_items[othermenu_i].description[1]); i++) {
								global.msg[i] = global.player_items[othermenu_i].description[1][i]
							}
							scr_normaltextoffset()
							first_menu = true
							othermenu = Pause_Options.NOONE
							othermenu_i = 0
							astate = false
							instance_create(0,0,obj_drawer)
							snd_play(snd_select,1.2)
							break
						case Pause_ItemOptions.DROP:
							for (var i = 0; i < len(global.player_items[othermenu_i].description[2]); i++) {
								global.msg[i] = global.player_items[othermenu_i].description[2][i]
							}
							scr_normaltextoffset()
							first_menu = true
							othermenu = Pause_Options.NOONE
							
							astate = false
							instance_create(0,0,obj_drawer)
							snd_play(snd_select,1.2)
							array_delete(global.player_items,othermenu_i,1)
							othermenu_i = 0
							break
						default:
							c_error("son")
							break
					}
				
					itemselop = false
					itemop = Pause_ItemOptions.USE
				}
				else {
					itemselop = true
					itemop = Pause_ItemOptions.USE
					snd_play(snd_select,1.2)
				}
			}
		}
		else if othermenu == Pause_Options.SETT {
			if global.w_press {
				settindex--
				if settindex < 0 {
					settindex = len(setts)-1
				}
				snd_play(snd_menu_move,1.2)
				
			}
			else if global.s_press {
				settindex++
				if settindex >= len(setts) {
					settindex = 0
				}
				snd_play(snd_menu_move,1.2)
			}
			if global.interacted {
				
				if is_callable(setts[settindex].func) {
					if !struct_exists(setts[settindex],"excluded") {
						script_execute(setts[settindex].func)
					}
				}
				setts = scr_exclude_settings(scr_get_settings())
				
			}
		}
	}
}

