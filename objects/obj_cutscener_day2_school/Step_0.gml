if disable {
	exit
}
var kris_actor = cutscene_get_actor_instance(Actors.Kris)

if place_meeting(x,y,obj_mainchara) && !ran {
	
	ran = true
	if !instance_exists(obj_cutscene_controller) {
		master_cutscener = instance_create(0,0,obj_cutscene_controller)
	}
}
if spawned {
	ran = true
	if !instance_exists(obj_cutscene_controller) {
		master_cutscener = instance_create(0,0,obj_cutscene_controller)
	}
}
if instance_exists(kris_actor) && ran {
	
	if !executed {
		con = obj_cutscene_controller.con
		if con == 0 {
			con+=0.1
			executed = true
			var alarm1 = cutscene_create_timer(65,function(){
				var kris = cutscene_get_actor_instance(Actors.Kris)
				cutscene_walk(kris,Up,2,85)
			})
			var alarm2 = cutscene_create_timer(65+115,function(){
				var kris = cutscene_get_actor_instance(Actors.Kris)
				cutscene_actor_set_direction(kris,Right)
			
			})
			var alarm3 = cutscene_create_timer(65+115+60,function(){
				cutscene_move_camera(Right,150,7)
			
			})
			var alarm4 = cutscene_create_timer(65+115+60+120,function(){
				var kris = cutscene_get_actor_instance(Actors.Kris)
				var susie = cutscene_actor_create(obj_susie_actor,2000,kris.y-8)
				cutscene_walk(susie,Left,3,120)
			
			})
			var alarm5 = cutscene_create_timer(65+115+60+120+121,function(){
				var kris = cutscene_get_actor_instance(Actors.Kris)
				var susie = cutscene_get_actor_instance(Actors.Susie)
				cutscene_actor_show_emotion(susie,Actor_Emotion.ExclamationMark,60)
			
			})
			var alarm6 = cutscene_create_timer(65+115+60+120+121+80,function(){
				//var kris = cutscene_get_actor_instance(Actors.Kris)
				//var susie = cutscene_actor_create(obj_susie_actor,2000,kris.y-8)
				global.msg[0] = "#t009#fnt001^002#F006#E000* Hey, ^020^002is that...?"
				scr_susieface_offset()
				instance_create(0,0,obj_drawer)
			
			})
			cutscene_start_alarm(alarm1)
			cutscene_start_alarm(alarm2)
			cutscene_start_alarm(alarm3)
			cutscene_start_alarm(alarm4)
			cutscene_start_alarm(alarm5)
			cutscene_start_alarm(alarm6)
		}
		
	}
	
}
with obj_cutscene_controller {
	if con == 1 {
		con+=0.1
		
		
		var alarm1 = cutscene_create_timer(75,function(){
			var susie = cutscene_get_actor_instance(Actors.Susie)
			cutscene_walk(susie,Left,7,100)
			cutscene_move_camera(Left,83,12)
		})
		var alarm2 = cutscene_create_timer(75+84,function(){
			global.msg[0] = "#t009#fnt001^002#F006#E007* Kris!?"
			scr_susieface_offset()
			instance_create(0,0,obj_drawer)
		})
		cutscene_start_alarm_other(alarm1)
		cutscene_start_alarm_other(alarm2)
	}
	else if con == 2 {
		con +=0.1
		var alarm1 = cutscene_create_timer(85,function(){
			var susie = cutscene_get_actor_instance(Actors.Susie)
			cutscene_actor_set_sprite(susie,spr_susie_confused,0)
			with susie {
				onetimeanim = false
				image_speed = 1
			}
		})
		var alarm2 = cutscene_create_timer(85+30,function(){
			global.msg[0] = "#t009#fnt001^002#F006#E035* Wait, ^020^002Kris."
			global.msg[1] = "#t009#fnt001^002#F006#E010* What brings you here at^/  school anyway?"
			global.msg[2] = "#F009#E000$C   Just^/_cruising       ^|         School^/_________________________Matters /E"
			scr_susieface_offset()
			
			instance_create(0,0,obj_drawer)
		})
		cutscene_start_alarm_other(alarm1)
		cutscene_start_alarm_other(alarm2)
	}
	else if con == 3 {
		if global.choice == 0 {
			global.choice = -1
			snd_play(mus_patchubun,1.5)
			global.msg[0] = "#t009#fnt001^002#F006#E020* I see Kris..."
			global.msg[1] = "#t009#fnt001^002#F006#E026* Well me. ^/^020^002* I've just been doing^/  random shit upstairs."
			scr_susieface_offset()
			instance_create(0,0,obj_drawer)
		}
		else if global.choice == 1{
			global.choice = -1
			snd_play(snd_break2,1.2)
		}
		con += 0.1
	}
}

visible = !global.cutscene