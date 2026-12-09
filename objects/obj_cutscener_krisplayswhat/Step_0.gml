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
		instance_create(0,0,obj_dialogue)
	}
	
}
if instance_exists(kris_actor) && ran {
	
	if !executed {
		executed = true
		cutscene_actor_set_visibility(kris_actor,false)
		var susie = cutscene_actor_create(obj_susie_actor,1277,224)
		cutscene_actor_set_direction(susie,Left)
		cutscene_actor_walk(susie,Left,2,170)
		var alarm1 = cutscene_create_timer(160,function(){
			snd_play(mus_patchubun,1.2,1,true)
		})
		var alarm2 = cutscene_create_timer(160+40,function(){
			var susie = cutscene_actor_get_instance(Actors.Susie)
			cutscene_actor_show_emotion(susie,Actor_Emotion.ExclamationMark,50)
		})
		var alarm3 = cutscene_create_timer(160+40+70,function(){
			global.msg[0] = "#t009#fnt001^002#F008#E002* What the fuck."
		})
		cutscene_start_alarm(alarm1)
		cutscene_start_alarm(alarm2)
		cutscene_start_alarm(alarm3)
	}
	
}
if global.cutscene {
	with obj_cutscene_controller {
		if con == 1 {
			con += 0.1
		}
	}
}
visible = !global.cutscene