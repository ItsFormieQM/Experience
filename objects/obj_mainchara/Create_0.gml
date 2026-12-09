_x = 624
_y = 0
timer = 0
ogdepth = depth
loaded = false
goto_x = 0
goto_y = 0
move_l = false
move_r = false
move_u = false
move_d = false
ogimageindex = 0
scr_depth()
alpha_shd = shader_get_uniform(shd_customcolour,"colour")
if !instance_exists(obj_camera)
	instance_create(x,y,obj_camera)
pleasestop = false
sp = 3 / framescale
image_speed = 0
dir = 0
ran = false
onwater = false
if image_xscale < 2 {
	image_xscale = 2
	image_yscale = 2
}
#macro Left "l"
#macro Right "r"
#macro Up "u"
#macro Down "d"
noclip = false
alpha = 1
colour = 1
removed_variable_1 = false

jump_state = false
rot = 0
occupied = false
movement_frames = []
mov_append_tmr = 0
buffer = true
heart_show = false
heart_show_ran = 0
heart_aura_struct = [
	
	
]
previnp = noone
array_push(heart_aura_struct,{spr: spr_soul_battle_start, spr_indice: 0,xscale: 1, yscale: 0.35, alpha: 0.1, alpha_regress: false})
heart_timer = 0

inventory_state = Inventory_State.off
inventory_index_first = 0
inventory_index_second = 0
watersurf = noone
