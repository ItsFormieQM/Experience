ran = false
executed = false
alarms = []
if !variable_instance_exists(id,"spawned") {
	spawned = true
}
with obj_mainchara {
	x = 1277
	y = 224
}

mus_fade(60,0)
song = []