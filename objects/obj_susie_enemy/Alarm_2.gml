snd_play(snd_spare,2.5)
scr_enemydefeat()
image_speed = 0
var sparer = instance_create(x,y,obj_spareanim)
global.flag[Flag.Story_SusieState_1] = SusieState_1.Spared
sparer.image_index = image_index
sparer.sprite_index = sprite_index
sparer.image_xscale = image_xscale
sparer.image_yscale = image_yscale
instance_destroy()