scr_tempsave(0)
hurtspr = spr_susie_bhurt
ogspr = sprite_index
image_xscale *= -1
idle = spr_susie_b_idle
conv = 0
stats = {
	name: "Susie",
	maxhp: 180,
	hp: 180,
	atk: 15,
	def: 5,
	spareable: true,
	sparemeter: -9
}
alarm[4] = 240
sparemethod = 
new Spare(
	[scr_settext("#t000^002#fnt001* You spared Susie!","susie_enem_1_1_spare")],
	["#t000^002#fnt001^W* You tried sparing Susie...^/^015^002* But Susie is too determined to^/  defeat you."],
	0
) 
bcon = 0
atktimer = 0
atkanim = false
global.cbmessage[0] = scr_settext("#t000^002#fnt001* Susie attacks!","susie_enem_intro_1")
sparealarmnum = 2
dmger = noone
altmercy = 0
idkabtts = function() {
	
	with obj_susie_enemy {
		altmercy++
	}
	exit
	
}
leader = true
idkabtts_1 = function() {
	
	if !variable_instance_exists(object_index,"son") {
		son = 0
		
	}
	if is_undefined(son) {
		son = 0
	}
	son++
	with obj_hero_kris {
		actout = true
	}
	if !i_exists(obj_susie_enemy) {
		with obj_battlelooper {
			with obj_hero_kris {
				actout = false
			}
			son = undefined
			pop_loopfunc(1)
		}
		global.dialogue_enable_progress = true
		
		exit
	}
	if son == 1 {
		global.dialogue_enable_progress = false
		with global.selectedenemeynormal  {
			if stats.hp > 20 {
				damage(irandom_range(32,70))
			}
			else {
				damage(-1)
			}	
			with obj_hero_kris {
				snd_play(snd_sussuprised,0.95)
				xslashaura = true
				image_index = 0
				sprite_index = spr_kris_battle_xslash
				image_speed = 1
				snd_play(snd_xslash_slash)
				onetimeanim = true
			}
		}
	}
	
	else if son == 30 {
		
		with global.selectedenemeynormal{
			damage(irandom_range(32,70))
		}
		with obj_battlelooper {
			//with global.selectedenemeynormal {
			//	var struct = static_get(idkabtts)
			//	if struct != undefined {
			//	    variable_struct_remove(struct, "con")
			//	}
			//}
			with obj_hero_kris {
				snd_play(snd_sussuprised,0.95)
				image_index = 0
				
				image_speed = 1
				snd_play(snd_xslash_slash)
				onetimeanim = true
			}
			
			
			sdm("worked")
		}
		
		
	}
	else if son == 55 {
		
		
		with obj_hero_kris {
				
			image_index = 0
			sprite_index = spr_kris_lw_battle_idle
			image_speed = ispconstant
			onetimeanim = false
				
		}
		
		
	}
	else if son >= 100 {
		with obj_battlelooper {
			with obj_hero_kris {
				actout = false
			}
			pop_loopfunc(1)
		}
		global.dialogue_enable_progress = true
		son = undefined
		
		
	}
	
}
global.flag[Flag.Story_FightingSusie_1] = true
global.flag[Flag.Story_SusieState_1] = SusieState_1.Fought
idkabtts_2 = function() {
	
	with obj_susie_enemy {
		
		
		mercycon = floor(mercycon) + 1
		with obj_battlelooper {
			pop_loopfunc(1)
		}
		exit
	}
}
array_push(
	global.actables,
	{
		_id: id, 
		actables: [
			new Act_Check("Check",0,none,[scr_settext("#t000^002^W* SUSIE - ATK 15 DEF 5^/* Looks determined to fight you.^/* Try convincing her to stop?","susie_enem_check_1")]),
			//new Act_MercyAdders("Convince",20,100,none,["#t000^002* Froggit didn't understand what^/  you said, ^020^002but was flattered anyway."]),
			new ActDamagers_Custom("Convince",15,obj_susie_enemy.stats.maxhp,none,["#t000^002^W* You tried convincing Susie."],1,{name: 1, func: idkabtts_2}),
			new ActDamagers_Custom("X-Slash",65,20,none,["#t000^002* Kris used X-Slash."],1,{name: 1, func: idkabtts_1}) 
		]
	}
)
mercycon = 0
atkcon = 0

shudder = false
con = 0
dmgercount = 0
debughpshow = true
kill = function() {
	
}
damage = function(dmg = -1) {
	
	mercycon--
	if dmg > 0 {
		dmg = (dmg / stats.def) + irandom_range(stats.def-0.3321,stats.def+0.7953)
		dmg = clamp(dmg,0,99999999)
		stats.hp -= floor(dmg)
		if stats.hp <= 0 {
			with obj_battlecontroller {
				new_mus_fade(song[0],30,0)
			}
			sprite_index = hurtspr
			image_xscale *= -1
			alarm[7] = 35
			image_speed = 0
			snd_play(snd_sussuprised,1.2)
			exit
		}
		snd_play(snd_enemy_damage,1.2)
		shudder = true
		con = 0
		alarm[1] = 1
		
		stats.hp = clamp(stats.hp,0,stats.maxhp)
	}
	else {
		dmg = -1
	}
	
	
	sdm($"DAMAGE NUMBER: {dmg}")
	var yoff = 0
	if i_exists(dmger) {
		yoff = sprite_get_height(spr_numbers_yellow)*dmgercount
	}
	else {
		dmgercount = 0
		yoff = 0
	}
	dmger = instance_create(xstart-(106/2)-12,ystart-yoff,obj_damage_writer,{damage: floor(dmg)},true)
	dmgercount++
}
bc = obj_battlecontroller
atkcount = 0
shudder_amnt = 16
add_mercy = function(dmg = 0) {
	if dmg < 0 {
		snd_play(snd_mercyremove)
		var dmger = instance_create(bbox_left+(sprite_width/2)-4,y,obj_damage_writer,{damage: round(dmg)},true)
		with dmger {
			type = 5
		}
	}
	else if dmg == 0 {
		var dmger = instance_create(bbox_left+(sprite_width/2)-4,y,obj_damage_writer,{damage: round(dmg)},true)
		with dmger {
			type = 5
		}
	}
	else {
		var dmger = instance_create(bbox_left+(sprite_width/2)-4,y,obj_damage_writer,{damage: round(dmg)},true)
		with dmger {
			type = 5
		}
		snd_play(snd_mercyadd,1.2)
	}
	stats.sparemeter += clamp(dmg,-100,100)
	if stats.sparemeter >= 100 {
		stats.spareable = true	
	}	
} 
alarm[0] = 120
xpos = i_exists(obj_susie_actor) ? ((camx_ab+camw_ab) + 100)-(abs(sprite_width*2)):camx_ab+(camw_ab/2)
ypos = i_exists(obj_hero_kris) ? (200 + camy_ab)-8:camy_ab+(camh_ab/2)
drag = false

spdr = point_distance(x,y,xpos,ypos) / 20
move_towards_point(xpos,ypos,spdr)
battleintro = true
aura = []
selected = false

global.cbattlemus[0] = new_mus_init(mus_battle_rb)
global.flag[Flag.Story_FightingSusie_1] = true

