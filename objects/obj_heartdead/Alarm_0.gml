
if global.flag[Flag.Story_RefusedSOUL] == 0 {
	alarm[1] = (40 * 2)*framescale
}
else if global.flag[Flag.Story_RefusedSOUL] == 1 {
	alarm[3] = 20*framescale
}
snd_play(snd_break)
sprite_index = spr_heartbreak