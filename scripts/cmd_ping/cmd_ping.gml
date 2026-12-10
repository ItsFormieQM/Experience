function cmd_ping(){
	if !i_exists(obj_ping) {
		instance_create(0,0,obj_ping)
	}
	with obj_ping {
		send()
	}
}