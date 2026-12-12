ran = false
executed = false
alarms = []
if !variable_instance_exists(id,"spawned") {
	spawned = false
}
with player {
	dir = Up
}
sdm($"Deltatime: {global.deltatime}")
spawned = true
song = []
disable = false