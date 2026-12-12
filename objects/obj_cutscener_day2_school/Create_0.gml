ran = false
executed = false
alarms = []
if !variable_instance_exists(id,"spawned") {
	spawned = false
}
with player {
	dir = Up
}
con = 0
sdm($"Deltatime: {global.deltatime}")
spawned = true
song = []
disable = false