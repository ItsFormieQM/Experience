var event = async_load[? "event_type"]
if event == "close_requested" || event == "OS_close_request" {
	game_end(0)
}
sdm("async")
sdm(json_encode(async_load))

if async_load[?"event_type"] == "gamepad discovered" {
	sdm("found")
	var pindex = async_load[?"pad_index"]
	gamepad_set_axis_deadzone(pindex,0.35)
	array_push(global.controllers,pindex)
	snd_play(snd_award_1,1.2)
}
else if async_load[?"event_type"] == "gamepad lost" {
	var pindex = async_load[?"pad_index"]
	array_delete(global.controllers,array_get_index(global.controllers,pindex),1)
	snd_play(snd_battlefall,1)
}