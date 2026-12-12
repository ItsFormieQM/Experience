function scr_facechoice(choice){
	if choice == noone {
		global.facechoice = noone
		return
	}
	global.facechoice = noone
	
	enum facechoice {
		toriel,
		sans,
		papyrus,
		noelle,
		flowery,
		flowey,
		susie,
		ralsei,
		susie_bangs,
		nope,
	}
	switch choice {
		case facechoice.nope:
			global.facechoice = noone
			break
		case facechoice.toriel: // toriel
			global.facechoice = obj_toriel_face_dialogue
			break
		case facechoice.sans:
			break
		case facechoice.papyrus:
			break
		case facechoice.susie:
			global.facechoice = obj_susie_face_dialogue
			break
		case facechoice.susie_bangs:
			global.facechoice = obj_susie_bangs_face_dialogue
			break
		case facechoice.noelle:
			global.facechoice = obj_noelle_face_dialogue
			break
		case facechoice.ralsei:
			global.facechoice = obj_ralsei_face_dialogue
			break
		default:
			break
	}

}
function scr_susieface_offset() {
	var display_scale = (surface_get_width(application_surface) / camw_ab)
	var finalx = (round((((88 * 4) + 0) * display_scale)) / display_scale)
	var finaly = 960 /2 + 85
				
	for (var i = 0; i < array_length(global.msg); i++) {
		global.xx_offset[i] = finalx - 32
		global.yy_offset[i] = finaly
		global.xx_offset_spriter[i] =( 35 + (sprite_get_width(spr_susie_bangs_face) / 3)) + 7
		global.yy_offset_spriter[i] = (175 * 2) - 6
	}
}