if !application_surface_is_draw_enabled() {	
	var apppos = application_get_position()
	gpu_set_blendenable(false)
	draw_surface_stretched(application_surface,apppos[0],apppos[1],apppos[2]-apppos[0],apppos[3]-apppos[1])
	gpu_set_blendenable(true)
}
else {
	
}