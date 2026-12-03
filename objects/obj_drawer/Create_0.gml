playtxt = false
knifity = false
sndhandle = noone
handle = noone
halt = false
advance = false
stopit = false
OVERRIDE_Y = 0
checkedforswear = false
interacted = false
if !variable_instance_exists(id,"owner") {
	owner = noone
}
for (var i = 0; i < len(global.msg); i++) {
	if is_undefined(global.msg[i]) {
		global.msg[i] = "* Error"
	}
}
if !variable_instance_exists(id,"identifier") {
	identifier = none	
}	

if instance_exists(obj_mainchara)
	obj_mainchara.image_index = 0
sdm("instantiate drwawer")
is_choicer = false
buffer = true
global.canmove = false
chest_award = false
distance = 0
fade_rate = 0.02
fade = false
alpha = 1
colour = c_white
paused = false
special_text = false
test_string = ""
skippable = false
current_string = ""
visible_text = ""
timer = 0
index = 0
delay = 5
stop_draw = false
colour = c_white
position_map = []
snd_timer = 0
snd_delay = 5
chars = []
count = 0
spriter = noone
spriter_indice = 0
_x_offset = global.xx_offset[count]
_x = _x_offset
_y = global.yy_offset[count]
_spr_scalex = 0
_spr_scaley = 0                                                                                                                                
if spriter != noone {
	_spr_x = global.xx_offset_spriter[count]
	_spr_y = global.yy_offset_spriter[count]
}
plot = 0
test_string = global.msg[count]
font = fnt_main
for (var i = 1; i <= string_length(test_string); i++) {
	if string_char_at(test_string,i) == "E" {
		if string_char_at(test_string,i+1) == "T" {
			if string_canbe_int(test_string) {}
		} 
	}
} 
startsnd = ""
ransps = false
stop_snd = false
audio_falloff_set_model(audio_falloff_none)
gaster = false
if string_char_at(test_string,1) == "^" && string_char_at(test_string,2) == "+" {
	snd = noone
	
}
else {
	snd = snd_txt1	
}
choicer_text = ""
choicer_choices = []
choice_pos_map = [] // struct
font = fnt_main
snd = noone
ran = false
scr_facechoice(noone)
event_user(0)
sdm(test_string)
