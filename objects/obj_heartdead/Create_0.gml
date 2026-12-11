alarm[0] = 20 * 2 *framescale
image_speed = 0

msgnum = -1
dingus = 0
currentvol = 1
heartcon = 0
hearttimer = 0
if global.flag[Flag.Story_FightingSusie_1] {
	instance_destroy()
	
	instance_create(0,0,obj_gameover_susieevent)
	exit
}	
with obj_overworld_controller {
	other.x = playerx 
	other.y = playery
}
sdm($"heartx: {x}")
sdm($"hearty: {y}")
