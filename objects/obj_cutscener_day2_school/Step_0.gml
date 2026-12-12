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
			var susie = cutscene_actor_create(obj_susie_actor,2112,kris.y-8)
			cutscene_walk(susie,Left,3,120)
			
		})
		cutscene_start_alarm(alarm1)
		cutscene_start_alarm(alarm2)
		cutscene_start_alarm(alarm3)
		cutscene_start_alarm(alarm4)
	}
	
}
with obj_cutscene_controller {
	if con == 1 {
		con+=0.1
		other.alarm[0] = 1
	}
}
visible = !global.cutscene