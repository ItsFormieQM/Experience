#region Camera
function _camx(){
	var cam = view_camera[0]
	var result = camera_get_view_x(cam)
	return result
}
function _camy(){
	var cam = view_camera[0]
	var result = camera_get_view_y(cam)
	return result
}
function _camw(){
	var cam = view_camera[0]
	var result = camera_get_view_width(cam)
	return result
}
function is_dreamworld() {
	var rm = room_get_name(room)
	var checkrm = string_copy(rm,1,8)
	if checkrm == "room_drw" {
		return true
	}
	return false
}
function c_error(str,_continue = false) {
	if _continue {
		instance_create(0,0,obj_cerror_handler)
		sdm("---(OPTIONAL) LOGIC ERROR---")
		sdm("")
		sdm(str)
		sdm("")
		sdm("----------------------------")
		return
	}
	show_error(str,false)
}
function overflow_safe(variable,overflownum,underflownum,overflownumset,underflownumset) {
	if variable > overflownum {
		variable = overflownumset
	}
	else if variable < underflownum {
		variable = underflownumset
	}
}
function _camh(){
	var cam = view_camera[0]
	var result = camera_get_view_height(cam)
	return result
}
function cam_setpos_ab(_x,_y) {
	var cam = view_camera[0]
	camera_set_view_pos(cam,_x,_y)
}
function strat(str,index) {
	return string_char_at(str,index)
}
#macro camx_ab _camx()
#macro camy_ab _camy()
#macro camw_ab _camw()
#macro camh_ab _camh()
#macro guiw display_get_gui_width()
#macro guih display_get_gui_height()
#endregion 
#region instances
function exists(obj) {
	if asset_get_index(obj) == -1 {
		return false
	}
	return instance_exists(obj)
}
#endregion
#region Draw settings
///@desc Returns the draw settings in the current frame. Returns an array with order from 0 - 3. oldcol,oldfnt,oldh,oldv
function draw_get_settings() {
	var oldcol = draw_get_colour()
	var oldfnt = draw_get_font()
	var oldh = draw_get_halign()
	var oldv = draw_get_valign()
	return [oldcol,oldfnt,oldh,oldv]
}
function draw_set_settings(oldsett) {
	draw_set_colour(oldsett[0])
	draw_set_font(oldsett[1])
	draw_set_halign(oldsett[2])
	draw_set_valign(oldsett[3])
}
#endregion
///@desc WIP abstraction. Aims to replicate the 'len' function in python to use one global abstraction.
///@param {any} input Input arrays or strings for now.
function len(input) {
	if is_array(input) {
		return array_length(input)
	}
	else if is_string(input) {
		return string_length(input)
	}
	return undefined
}
function lower(str) {
	return string_lower(str)
}
function i_destroy() {
	instance_destroy()
}
function sdm(str="") {
	show_debug_message(str)
}
function i_exists(obj) {
	if is_string(obj) {
		return false
	}
	if instance_exists(obj)
		return true
	return false
}
function string_to_array(str) {
	str = string(str)
	var bf = []
	for (var i = 1; i <= len(str); i++) {
		array_push(bf,string_char_at(str,i))
	}
	return bf
}
function tss_group(array) {
	for (var i = 0; i < len(array); i++) {
		tss(array[i])
	}
}
function tss(inp) {
	time_source_start(inp)
}
function ap(array,val) {
	array_push(array,val)
}
function tileset_shader_set() {
	if (event_type == ev_draw_pre && event_number == 0) {
		shader_set(shd_dreamworld_btint)
	}
}
function tileset_shader_reset() {
	if (event_type == ev_draw_pre && event_number == 0) {
		shader_reset()
	}
}
function cardinal_direction_opposite(num) {
	var opp = direction + 180 % 360
	return opp
}
function date_get_month_name(num) {
	num = floor(clamp(num,0,12) - 1)
	var names = [
		"Jan", 
		"Feb", 
		"Mar", 
		"Apr", 
		"May", 
		"Jun", 
		"Jul", 
		"Aug", 
		"Sep", 
		"Oct", 
		"Nov", 
		"Dec"
	]
	return (names[num])
}
function Setting_Option(_name,_defstate,_scr) constructor {
	name = _name
	state = _defstate
	func = _scr
}
function boolstr(inp) {
	return bool(inp) ? "true":"false"
}
function safe_execute() {
	
}
function int(str) {
	var temp = real(str)
	return int64(temp)
}