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
			cutscene_walk(kris,Up,2,80)
		})
		cutscene_start_alarm(alarm1)
	}
	
}
with obj_cutscene_controller {
	if con == 1 {
		con+=0.1
		other.alarm[0] = 1
	}
}
visible = !global.cutscene