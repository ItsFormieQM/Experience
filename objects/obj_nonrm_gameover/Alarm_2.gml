mus_fade(120,0)
var darkerSON = instance_create(0,0,obj_fader_menu,{},true) 
with darkerSON {
	incrementor = -0.008
}


alarm[4] = 120*framescale