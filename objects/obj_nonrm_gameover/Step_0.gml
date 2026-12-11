if image_alpha < 1 {
	var incrementor = 0.0085
	image_alpha += incrementor / framescale
}
else {
	if !ran {
		ran = true
		alarm[0] = 20
	}
}
if waitfordonity {
	if !instance_exists(obj_drawer) && ran1 == false{
		alarm[2] = 70*framescale
		ran1 = true
	}
}
if i_exists(obj_dialogue) {
	instance_destroy(obj_dialogue)
}