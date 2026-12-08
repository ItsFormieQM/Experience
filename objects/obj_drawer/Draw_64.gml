var chars = []
if !string_ends_with(test_string,"/E") {
	test_string += "/E"
}
if !global.setting_profanity {
	checkedforswear = true
	test_string = scr_profanity_replace(test_string)
}
if string_length(test_string) <= 0 {
	instance_destroy()
}
for (var i = 1; i <= string_length(test_string); i++) {
	if string_char_at(test_string,i) == "$" {
		if string_char_at(test_string,i+1) == "C" {
			var instachoicer = instance_create(0,0,obj_instawriter_choicer,{test_string: other.test_string})
			visible = false
			exit
		}
	}
}

startsnd = asset_get_index(startsnd)


test_string = string_replace_all(test_string, "{c}", global.name)
test_string = string_replace_all(test_string, "{C}", global.name)
var last_char = string_char_at(test_string, string_length(test_string))
draw_set_font(font)
var scale = 2
timer++
snd_timer++
if string_char_at(test_string,index) == "  " {
	timer = delay
	snd_delay = delay
}
if global.held_x && global.flag[Flag.Can_DialogueFastSkip]{
	timer += delay / 2
	snd_timer += delay / 2
	
}

if buffer {
	buffer = false
	timer = delay
}
if global.held_c {
	interacted = true
}
if global.held_c || global.interacted_x {
	
	while !stop_draw {
		index++
	
		if string_char_at(test_string, index) == "/" {
			if string_char_at(test_string,index+1) == "S" {
				if string_canbe_int(string_char_at(test_string,index+2)) &&
					string_canbe_int(string_char_at(test_string,index+3)) && 
					string_canbe_int(string_char_at(test_string,index+4)) {
					var cmp = floor(real(string_char_at(test_string,index+2) +
								string_char_at(test_string,index+3) +
								string_char_at(test_string,index+4)
							))
				
				
					switch cmp {
						case 0:
							snd_play(snd_phonecall,1.1)
							//audio_play_sound(snd_phonecall,91,false)
							break
						default:
							break
				
					}
					index += 5
				}
		
			}
			else if string_char_at(test_string,index+1) == "H" {
				halt = true
				index += 2
			}
			else if string_char_at(test_string,index+1) == "R" {
				halt = false
				index += 2
			}
			else if string_char_at(test_string,index + 1) == "C" {
				is_choicer = true
			}
			else if string_char_at(test_string, index + 1) == "S" {
				index += 2
				skippable = true
			}
			else if string_char_at(test_string, index + 1) == "E" {
				stop_draw = true
				stop_snd = true
				paused = true
				if !is_choicer
					alarm[0] = 3
				else {
					skippable = true
				}
				index += 2
			}
		}
	
		if string_char_at(test_string,index) == "\\" {
			if string_char_at(test_string,index+1) == "E"{
				if string_canbe_int(string_char_at(test_string,index+2)) &&
					string_canbe_int(string_char_at(test_string,index+3)) &&
					string_canbe_int(string_char_at(test_string,index+4)) {
						while true {
							var cmp = real(string_char_at(test_string,index+2) +
											string_char_at(test_string,index+3) +
											string_char_at(test_string,index+4)
									)
							with global.facechoice {
								image_index = cmp
							}
							test_string = string_delete(test_string,index,5)
						
							break
						
						}
					
					}
			}
		}
		if string_char_at(test_string, index) == "#" {
			// Give points
			if string_char_at(test_string, index+1) == "E" {
				if string_canbe_int(string_char_at(test_string, index+2)) &&
					string_canbe_int(string_char_at(test_string, index+3)) &&
					string_canbe_int(string_char_at(test_string, index+4)){
						var expression = string_copy(test_string,index+2,3)
						expression = real(expression)
					
						with global.facechoice {
							image_index = expression
							event_user(0)
						
						}
						index += 5
					
				}
			}
			if string_char_at(test_string, index + 1) == "C" {
				var idk = false
				is_choicer = true
				index += 2
				var ii = index + 3 
				var choicer_str = ""
				for (var i = ii; i <= string_length(test_string); i++) {
				
					if string_char_at(test_string, i) != " " {
						if string_char_at(test_string,i) == "_" {
							test_string = string_delete(test_string,i,1)
							test_string = string_insert(" ",test_string,i)
						}
						choicer_str += string_char_at(test_string,i)
					
					}
					else {
						if string_length(choicer_str) != 0 {
							array_push(choicer_choices,choicer_str)
						
						}
						choicer_str = ""
					}
				}
				sdm(choicer_choices)
				for (var i = 0; i < array_length(choicer_choices);i++) {
					if string_char_at(choicer_choices[i],1) == "^" {
						array_delete(choicer_choices,i,1)
						i--
					}
					if string_char_at(choicer_choices[i],1) == "/" {
						array_delete(choicer_choices,i,1)
						i--
					}
					if string_char_at(choicer_choices[i],1) == "#" {
						array_delete(choicer_choices,i,1)
						i--
					}
				
				}
				sdm(choicer_choices)
				sdm(test_string)
			
			
			}
			if string_char_at(test_string, index + 1) == "G" {
				if string_char_at(test_string, index + 2) == "P" {
					if (string_char_at(test_string, index + 3) == "+" || string_char_at(test_string, index + 3) == "-") &&
						string_canbe_int(string_char_at(test_string, index + 4)) &&
						string_canbe_int(string_char_at(test_string, index + 5)) &&
						string_canbe_int(string_char_at(test_string, index + 6)) {
							global.player_points += real(
														string_char_at(test_string, index + 3) +
														string_char_at(test_string, index + 4) +
														string_char_at(test_string, index + 5) +
														string_char_at(test_string, index + 6)
													)
							index += 7
					}
				}
			}
		
			// Sound Player
			if string_char_at(test_string, index + 1) == "S" {
				if string_char_at(test_string, index + 2) == "P" {
					if string_canbe_int(string_char_at(test_string, index + 3)) &&
						string_canbe_int(string_char_at(test_string, index + 4)) &&
						string_canbe_int(string_char_at(test_string, index + 5)) {
							var compare = real(
											string_char_at(test_string, index + 3) +
											string_char_at(test_string, index + 4) +
											string_char_at(test_string, index + 5)
										)
							switch compare {
								case 0:
									snd_play(snd_notice,1)
									break
								case 1:
									snd_play(snd_openchest,1)
									break
								case 2:
									snd_play(snd_award_1,1)
									break
								default:
									break
							}
							index += 6
					}
				}
			}
			// Expression Scaler By X
			if string_char_at(test_string, index + 1) == "E" {
				if string_char_at(test_string, index + 2) == "S" {
					if string_char_at(test_string, index + 3) == "C" {
						if string_char_at(test_string, index + 4) == "X" {
							if string_canbe_int(string_char_at(test_string, index + 5)) &&
								string_canbe_int(string_char_at(test_string, index + 6)) && 
								string_canbe_int(string_char_at(test_string, index + 7)) {
								_spr_scalex = real(
												string_char_at(test_string, index + 5) +
												string_char_at(test_string, index + 6) +
												string_char_at(test_string, index + 7)
											)
								index += 8
							
							}
						}
					}
				}
			}
		
			// Expression Scaler By Y
			if string_char_at(test_string, index + 1) == "E" {
				if string_char_at(test_string, index + 2) == "S" {
					if string_char_at(test_string, index + 3) == "C" {
						if string_char_at(test_string, index + 4) == "Y" {
							if string_canbe_int(string_char_at(test_string, index + 5)) &&
								string_canbe_int(string_char_at(test_string, index + 6)) && 
								string_canbe_int(string_char_at(test_string, index + 7)) {
								_spr_scaley = real(
												string_char_at(test_string, index + 5) +
												string_char_at(test_string, index + 6) +
												string_char_at(test_string, index + 7)
											)
								index += 8
							
							}
						}
					}
				}
			}
			// Expression Changer (What character portrait to use)
		
		
			if string_char_at(test_string, index + 1) == "F" {
				special_text = true
				index += 2
			}
		
			if string_char_at(test_string, index + 1) == "A" {
				chest_award = true
				index += 2	
			}	
		
			if string_char_at(test_string, index + 1) == "r" {
				if string_char_at(test_string, index + 2) == "t" {
					if string_canbe_int(string_char_at(test_string, index + 3)) &&
						string_canbe_int(string_char_at(test_string, index + 4)) &&
						string_canbe_int(string_char_at(test_string, index + 5)) &&
						string_canbe_int(string_char_at(test_string, index + 6)) &&
						string_canbe_int(string_char_at(test_string, index + 7)) {
							fade_rate = real($"{string_char_at(test_string, index + 3)}{string_char_at(test_string, index + 4)}.{string_char_at(test_string, index + 5)}{string_char_at(test_string, index + 6)}{string_char_at(test_string, index + 7)}")
							index += 8
					}
				}
			}
		
			if string_char_at(test_string, index + 1) == "t" {
				if string_canbe_int(string_char_at(test_string, index + 2)) &&
					string_canbe_int(string_char_at(test_string, index + 3)) &&
					string_canbe_int(string_char_at(test_string, index + 4)) {
					var compare = real(
						string_char_at(test_string, index + 2) +
						string_char_at(test_string, index + 3) +
						string_char_at(test_string, index + 4)
					)
					index += 5
					switch compare {
						case 0:
							snd = snd_txt1
							break
						case 1:
							snd = snd_txt2
							break
						case 2:
							snd = typer_sound.flowery
							break
						case 3:
							snd = snd_txtnoelle
							break
						case 4:
							snd = typer_sound.gaster
							break
						case 5:
							snd = snd_floweytalk1
							break
						case 6:
							snd = snd_floweytalk2
							break
						case 7:
							snd = snd_toriel_talk1
							break
						case 8:
							snd = snd_sans_talk1
							break
						case 9:
							snd = snd_txtsus
							break
						case 10:
							snd = snd_txtral
							break
						case 11:
							snd = snd_testtalk
							break
						case 999:
							snd = noone
							break
						default:
							snd = noone
							break
					}	
				}
			}
		
			if string_char_at(test_string, index + 1) == "f" {
				if string_char_at(test_string, index + 2) == "n" {
					if string_char_at(test_string, index + 3) == "t" {
						if string_canbe_int(string_char_at(test_string, index + 4)) &&
							string_canbe_int(string_char_at(test_string, index + 5)) &&
							string_canbe_int(string_char_at(test_string, index + 6)) {
							var compare = real(
											string_char_at(test_string, index + 4) +
											string_char_at(test_string, index + 5) +
											string_char_at(test_string, index + 6)
										)
							index += 7
							switch compare {
								case 1:
									font = fnt_main
									sdm("font main")
									break
								case 2:
									font = fnt_sans
									break
								default:
									break
							}
						}
					}
				}	
			}	
		}
	
		if string_char_at(test_string, index) == "^" {
			if string_char_at(test_string, index + 1) == "D" {
				if string_char_at(test_string, index + 2) == "T" {
					if string_canbe_int(string_char_at(test_string, index + 3)) &&
						string_canbe_int(string_char_at(test_string, index + 4)) &&
						string_canbe_int(string_char_at(test_string, index + 5)) &&
						string_canbe_int(string_char_at(test_string, index + 6)) {
					
						distance = real(
							string_char_at(test_string, index + 3) +
							string_char_at(test_string, index + 4) +
							string_char_at(test_string, index + 5) +
							string_char_at(test_string, index + 6)
						)
						index += 6
					}
				}
			}	
			else if string_char_at(test_string, index + 1) == "S" {
				if string_canbe_int(string_char_at(test_string, index + 2)) &&
					string_canbe_int(string_char_at(test_string, index + 3)) &&
					string_canbe_int(string_char_at(test_string, index + 4)) {
					var _d1 = string_char_at(test_string, index + 2)
					var _d2 = string_char_at(test_string, index + 3)
					var _d3 = string_char_at(test_string, index + 4)
					snd_delay = real(_d1 + _d2 + _d3)
					snd_timer = 0
					index += 4
				}
			}	
			else if string_canbe_int(string_char_at(test_string, index + 1)) &&
				string_canbe_int(string_char_at(test_string, index + 2)) &&
				string_canbe_int(string_char_at(test_string, index + 3)) {
				var _d1 = string_char_at(test_string, index + 1)
				var _d2 = string_char_at(test_string, index + 2)
				var _d3 = string_char_at(test_string, index + 3)
				delay = real(_d1 + _d2 + _d3)
				timer = 0
				index += 3
			}
			else if string_char_at(test_string, index + 1) == "+" || !string_canbe_int(string_char_at(test_string, index + 1)) {
				visible_text += string_char_at(test_string, index)
				visible_text += string_char_at(test_string, index + 1)
				index++
			}
		}
		else {
			visible_text += string_char_at(test_string, index)
		}
	
		timer = 0
	
		if string_length(visible_text) >= string_length(test_string) {
			stop_snd = true	
			sdm("true")
			canplay = false
		}	
	}
}
else {
	if timer / global.deltatime >= delay*framescale && !stop_draw {
		index++
		if string_char_at(test_string, index) == "/" {
			if string_char_at(test_string,index+1) == "S" {
				if string_canbe_int(string_char_at(test_string,index+2)) &&
					string_canbe_int(string_char_at(test_string,index+3)) && 
					string_canbe_int(string_char_at(test_string,index+4)) {
					var cmp = floor(real(string_char_at(test_string,index+2) +
								string_char_at(test_string,index+3) +
								string_char_at(test_string,index+4)
							))
				
				
					switch cmp {
						case 0:
							snd_play(snd_phonecall,1.1)
							//audio_play_sound(snd_phonecall,91,false)
							break
						default:
							break
				
					}
					index += 5
				}
		
			}
			else if string_char_at(test_string,index+1) == "H" {
				halt = true
				index += 2
			}
			else if string_char_at(test_string,index+1) == "R" {
				halt = false
				index += 2
			}
			else if string_char_at(test_string,index + 1) == "C" {
				is_choicer = true
			}
			else if string_char_at(test_string, index + 1) == "S" {
				index += 2
				skippable = true
			}
			else if string_char_at(test_string, index + 1) == "E" {
				stop_draw = true
				stop_snd = true
				paused = true
				if !is_choicer
					alarm[0] = 10
				else {
					skippable = true
				}
				index += 2
			}
		}
	
		if string_char_at(test_string,index) == "\\" {
			if string_char_at(test_string,index+1) == "E"{
				if string_canbe_int(string_char_at(test_string,index+2)) &&
					string_canbe_int(string_char_at(test_string,index+3)) &&
					string_canbe_int(string_char_at(test_string,index+4)) {
						while true {
							var cmp = real(string_char_at(test_string,index+2) +
											string_char_at(test_string,index+3) +
											string_char_at(test_string,index+4)
									)
							with global.facechoice {
								image_index = cmp
							}
							test_string = string_delete(test_string,index,5)
						
							break
						
						}
					
					}
			}
		}
		if string_char_at(test_string, index) == "#" {
			// Give points
			if string_char_at(test_string, index+1) == "E" {
				if string_canbe_int(string_char_at(test_string, index+2)) &&
					string_canbe_int(string_char_at(test_string, index+3)) &&
					string_canbe_int(string_char_at(test_string, index+4)){
						var expression = string_copy(test_string,index+2,3)
						expression = real(expression)
					
						with global.facechoice {
							image_index = expression
							event_user(0)
						
						}
						index += 5
					
				}
			}
			if string_char_at(test_string, index + 1) == "C" {
				var idk = false
				is_choicer = true
				index += 2
				var ii = index + 3 
				var choicer_str = ""
				for (var i = ii; i <= string_length(test_string); i++) {
				
					if string_char_at(test_string, i) != " " {
						if string_char_at(test_string,i) == "_" {
							test_string = string_delete(test_string,i,1)
							test_string = string_insert(" ",test_string,i)
						}
						choicer_str += string_char_at(test_string,i)
					
					}
					else {
						if string_length(choicer_str) != 0 {
							array_push(choicer_choices,choicer_str)
						
						}
						choicer_str = ""
					}
				}
				sdm(choicer_choices)
				for (var i = 0; i < array_length(choicer_choices);i++) {
					if string_char_at(choicer_choices[i],1) == "^" {
						array_delete(choicer_choices,i,1)
						i--
					}
					if string_char_at(choicer_choices[i],1) == "/" {
						array_delete(choicer_choices,i,1)
						i--
					}
					if string_char_at(choicer_choices[i],1) == "#" {
						array_delete(choicer_choices,i,1)
						i--
					}
				
				}
				sdm(choicer_choices)
				sdm(test_string)
			
			
			}
			if string_char_at(test_string, index + 1) == "G" {
				if string_char_at(test_string, index + 2) == "P" {
					if (string_char_at(test_string, index + 3) == "+" || string_char_at(test_string, index + 3) == "-") &&
						string_canbe_int(string_char_at(test_string, index + 4)) &&
						string_canbe_int(string_char_at(test_string, index + 5)) &&
						string_canbe_int(string_char_at(test_string, index + 6)) {
							global.player_points += real(
														string_char_at(test_string, index + 3) +
														string_char_at(test_string, index + 4) +
														string_char_at(test_string, index + 5) +
														string_char_at(test_string, index + 6)
													)
							index += 7
					}
				}
			}
		
			// Sound Player
			if string_char_at(test_string, index + 1) == "S" {
				if string_char_at(test_string, index + 2) == "P" {
					if string_canbe_int(string_char_at(test_string, index + 3)) &&
						string_canbe_int(string_char_at(test_string, index + 4)) &&
						string_canbe_int(string_char_at(test_string, index + 5)) {
							var compare = real(
											string_char_at(test_string, index + 3) +
											string_char_at(test_string, index + 4) +
											string_char_at(test_string, index + 5)
										)
							switch compare {
								case 0:
									snd_play(snd_notice,1)
									break
								case 1:
									snd_play(snd_openchest,1)
									break
								case 2:
									snd_play(snd_award_1,1)
									break
								default:
									break
							}
							index += 6
					}
				}
			}
			// Expression Scaler By X
			if string_char_at(test_string, index + 1) == "E" {
				if string_char_at(test_string, index + 2) == "S" {
					if string_char_at(test_string, index + 3) == "C" {
						if string_char_at(test_string, index + 4) == "X" {
							if string_canbe_int(string_char_at(test_string, index + 5)) &&
								string_canbe_int(string_char_at(test_string, index + 6)) && 
								string_canbe_int(string_char_at(test_string, index + 7)) {
								_spr_scalex = real(
												string_char_at(test_string, index + 5) +
												string_char_at(test_string, index + 6) +
												string_char_at(test_string, index + 7)
											)
								index += 8
							
							}
						}
					}
				}
			}
		
			// Expression Scaler By Y
			if string_char_at(test_string, index + 1) == "E" {
				if string_char_at(test_string, index + 2) == "S" {
					if string_char_at(test_string, index + 3) == "C" {
						if string_char_at(test_string, index + 4) == "Y" {
							if string_canbe_int(string_char_at(test_string, index + 5)) &&
								string_canbe_int(string_char_at(test_string, index + 6)) && 
								string_canbe_int(string_char_at(test_string, index + 7)) {
								_spr_scaley = real(
												string_char_at(test_string, index + 5) +
												string_char_at(test_string, index + 6) +
												string_char_at(test_string, index + 7)
											)
								index += 8
							
							}
						}
					}
				}
			}
			// Expression Changer (What character portrait to use)
		
		
			if string_char_at(test_string, index + 1) == "F" {
				special_text = true
				index += 2
			}
		
			if string_char_at(test_string, index + 1) == "A" {
				chest_award = true
				index += 2	
			}	
		
			if string_char_at(test_string, index + 1) == "r" {
				if string_char_at(test_string, index + 2) == "t" {
					if string_canbe_int(string_char_at(test_string, index + 3)) &&
						string_canbe_int(string_char_at(test_string, index + 4)) &&
						string_canbe_int(string_char_at(test_string, index + 5)) &&
						string_canbe_int(string_char_at(test_string, index + 6)) &&
						string_canbe_int(string_char_at(test_string, index + 7)) {
							fade_rate = real($"{string_char_at(test_string, index + 3)}{string_char_at(test_string, index + 4)}.{string_char_at(test_string, index + 5)}{string_char_at(test_string, index + 6)}{string_char_at(test_string, index + 7)}")
							index += 8
					}
				}
			}
		
			if string_char_at(test_string, index + 1) == "t" {
				if string_canbe_int(string_char_at(test_string, index + 2)) &&
					string_canbe_int(string_char_at(test_string, index + 3)) &&
					string_canbe_int(string_char_at(test_string, index + 4)) {
					var compare = real(
						string_char_at(test_string, index + 2) +
						string_char_at(test_string, index + 3) +
						string_char_at(test_string, index + 4)
					)
					index += 5
					switch compare {
						case 0:
							snd = snd_txt1
							break
						case 1:
							snd = snd_txt2
							break
						case 2:
							snd = typer_sound.flowery
							break
						case 3:
							snd = snd_txtnoelle
							break
						case 4:
							snd = typer_sound.gaster
							break
						case 5:
							snd = snd_floweytalk1
							break
						case 6:
							snd = snd_floweytalk2
							break
						case 7:
							snd = snd_toriel_talk1
							break
						case 8:
							snd = snd_sans_talk1
							break
						case 9:
							snd = snd_txtsus
							break
						case 10:
							snd = snd_txtral
							break
						case 11:
							snd = snd_testtalk
							break
						case 999:
							snd = noone
							break
						default:
							snd = noone
							break
					}	
				}
			}
		
			if string_char_at(test_string, index + 1) == "f" {
				if string_char_at(test_string, index + 2) == "n" {
					if string_char_at(test_string, index + 3) == "t" {
						if string_canbe_int(string_char_at(test_string, index + 4)) &&
							string_canbe_int(string_char_at(test_string, index + 5)) &&
							string_canbe_int(string_char_at(test_string, index + 6)) {
							var compare = real(
											string_char_at(test_string, index + 4) +
											string_char_at(test_string, index + 5) +
											string_char_at(test_string, index + 6)
										)
							index += 7
							switch compare {
								case 1:
									font = fnt_main
									sdm("font main")
									break
								case 2:
									font = fnt_sans
									break
								default:
									break
							}
						}
					}
				}	
			}	
		}
	
		if string_char_at(test_string, index) == "^" {
			if string_char_at(test_string, index + 1) == "D" {
				if string_char_at(test_string, index + 2) == "T" {
					if string_canbe_int(string_char_at(test_string, index + 3)) &&
						string_canbe_int(string_char_at(test_string, index + 4)) &&
						string_canbe_int(string_char_at(test_string, index + 5)) &&
						string_canbe_int(string_char_at(test_string, index + 6)) {
					
						distance = real(
							string_char_at(test_string, index + 3) +
							string_char_at(test_string, index + 4) +
							string_char_at(test_string, index + 5) +
							string_char_at(test_string, index + 6)
						)
						index += 6
					}
				}
			}	
			else if string_char_at(test_string, index + 1) == "S" {
				if string_canbe_int(string_char_at(test_string, index + 2)) &&
					string_canbe_int(string_char_at(test_string, index + 3)) &&
					string_canbe_int(string_char_at(test_string, index + 4)) {
					var _d1 = string_char_at(test_string, index + 2)
					var _d2 = string_char_at(test_string, index + 3)
					var _d3 = string_char_at(test_string, index + 4)
					snd_delay = real(_d1 + _d2 + _d3)
					snd_timer = 0
					index += 4
				}
			}	
			else if string_canbe_int(string_char_at(test_string, index + 1)) &&
				string_canbe_int(string_char_at(test_string, index + 2)) &&
				string_canbe_int(string_char_at(test_string, index + 3)) {
				var _d1 = string_char_at(test_string, index + 1)
				var _d2 = string_char_at(test_string, index + 2)
				var _d3 = string_char_at(test_string, index + 3)
				delay = real(_d1 + _d2 + _d3)
				timer = 0
				index += 3
			}
			else if string_char_at(test_string, index + 1) == "+" || !string_canbe_int(string_char_at(test_string, index + 1)) {
				visible_text += string_char_at(test_string, index)
				visible_text += string_char_at(test_string, index + 1)
				index++
			}
		}
		else {
			visible_text += string_char_at(test_string, index)
		}
	
		timer = 0
	
		if string_length(visible_text) >= string_length(test_string) {
			stop_snd = true	
			
			canplay = false
		}	
		if strat(test_string,index) != " " {
			if !stop_draw {
				if snd == typer_sound.flowery {
					if playtxt {
						handle = typersnd_play(snd,handle)
					
					}
				}
				else if snd == snd_txtsus {
					if playtxt && delay <= 3 {
						handle = typersnd_play(snd,handle)
					}
					else {
						handle = typersnd_play(snd,handle)
					}
				}
				else if snd != noone {
					handle = typersnd_play(snd,handle)
					paused = false
				}
			
			}
		}
	}
}
if delay >= 10 {
	paused = true
}

var test = visible_text
draw_set_halign(fa_left)
draw_set_valign(fa_top)

for (var i = 1; i <= string_length(test); i++) {
	knifity = false
	var char = string_char_at(test, i)
	if char == "^" {
		var future_char_2 = string_char_at(test, i + 1)
		if future_char_2 == "/" {
			var temp = 14
			if global.flag[Flag.On_Battle] {
				temp = 8
			}
			_y += string_height(char) * scale + temp
			_x = _x_offset
			i++
			if string_char_at(test,i) == " " {
				i++
			}
			if string_char_at(test,i) == " " {
				i++
			}
			continue
		}
		else if future_char_2 == "." {
			var deviationx = 45
			var deviationy = 124.5
			knifity = true
			if knifity {
				draw_sprite_ext(
					spr_aqua_knife_dlg,
					0,
					_x + deviationx + 60,
					(_y + deviationy) + 55,
					3.2,
					3.2,
					0,
					c_white,
					1
				)
			}
			i++
			continue
		}
		else if future_char_2 == "R" { 
			colour = c_red
			draw_set_colour(c_red) 
			i++
			continue 
		}
		else if future_char_2 == "+" { 
			gaster = true 
			snd = noone
			i++ 
			continue
		} 
		else if future_char_2 == "W" { 
			colour = c_white
			draw_set_colour(c_white)
			i++
			continue
		}
		else if future_char_2 == "Y" { 
			colour = c_yellow 
			draw_set_colour(c_yellow)
			i++
			continue
		}
		else if future_char_2 == "B" { 
			colour = c_blue
			draw_set_colour(c_blue)
			i++
			continue
		}
		else if future_char_2 == "G" { 
			colour = c_green
			draw_set_colour(c_green)
			i++
			continue
		}
		else if future_char_2 == "K" { 
			colour = c_black
			draw_set_colour(c_black)
			i++
			continue
		}
		else if future_char_2 == "M" { 
			colour = c_maroon
			draw_set_colour(c_maroon)
			i++
			continue
		}
		else if future_char_2 == "O" { 
			colour = c_orange
			draw_set_colour(c_orange)
			i++
			continue
		}
		else if future_char_2 == "P" { 
			colour = make_colour_rgb(254, 150, 224)
			draw_set_colour(colour)
			i++
			continue
		}
		else if future_char_2 == "S" { 
			colour = c_silver
			draw_set_colour(c_silver)
			i++
			continue
		}
		else if future_char_2 == "T" { 
			colour = c_teal
			draw_set_colour(c_teal)
			i++
			continue
		}
		else if future_char_2 == "A" { 
			colour = c_aqua
			draw_set_colour(c_aqua)
			i++
			continue
		}
		else if future_char_2 == "F" { 
			colour = c_fuchsia
			draw_set_colour(c_fuchsia)
			i++
			continue
		}
		else if future_char_2 == "L" { 
			colour = c_lime
			draw_set_colour(c_lime)
			i++
			continue
		}
		else if future_char_2 == "N" { 
			colour = c_navy
			draw_set_colour(c_navy)
			i++
			continue
		}
		else if future_char_2 == "'" { 
			colour = c_dkgray
			draw_set_colour(c_dkgray)
			i++
			continue
		}
		else if future_char_2 == "?" { 
			colour = c_gray
			draw_set_colour(c_gray)
			i++
			continue
		}
		else if future_char_2 == ":" { 
			colour = c_ltgray
			draw_set_colour(c_ltgray)
			i++
			continue
		}
		
	}
	
	if !gaster {
		var cam = view_camera[0]
		var camw = camera_get_view_width(cam)
		scale = (surface_get_width(application_surface) / camw)
		var deviationx = 45
		var deviationy = 124.5
		
		
		draw_text_ext_transformed_colour(
			_x + deviationx,_y + deviationy+OVERRIDE_Y,char,1,999,scale,scale,0,colour,colour,colour,colour,alpha
		)
		
		if is_choicer {
			var ff = 0
			if array_length(choicer_choices) != 0 {
				
				for (var k = 0; k < array_length(choicer_choices); k++) {
					if char == string_char_at(choicer_choices[k],1) {
						
						array_push(choice_pos_map,{xpos: _x + deviationx, ypos: _y + deviationy})
					}
				}
			}
		}
		
		_x += (string_width(char) * scale) + distance
		
	}
	else {
		
		var _text = char
		var _tx = _x
		var _ty = _y
		var _border_thick = 2 * scale
		var _text_color = draw_get_colour()
		var _outline_color = c_gray
		var deviationx = 45
		var deviationy = 124.5
		for (var j = 1; j <= _border_thick; j++) {
			draw_text_transformed_colour(
				_tx - j + deviationx, _ty + deviationy, _text, scale,scale,0,_outline_color,_outline_color,_outline_color,_outline_color,alpha
			)
			draw_text_transformed_colour(
				_tx + j + deviationx, _ty + deviationy, _text, scale,scale,0,_outline_color,_outline_color,_outline_color,_outline_color,alpha
			)
			draw_text_transformed_colour(
				_tx + deviationx, _ty - j + deviationy, _text, scale,scale,0,_outline_color,_outline_color,_outline_color,_outline_color,alpha
			)
			draw_text_transformed_colour(
				_tx + deviationx, _ty + j + deviationy, _text, scale,scale,0,_outline_color,_outline_color,_outline_color,_outline_color,alpha
			)
		}
		
		draw_text_transformed_colour(
			_tx + deviationx,_ty + deviationy,_text,scale,scale,0,_text_color,_text_color,_text_color,_text_color,alpha
		)
		
		_x += (string_width(char) * scale) + distance
		
	}
	
}

_x = global.xx_offset[count]
_y = global.yy_offset[count]
draw_set_colour(c_white)
if instance_exists(obj_dialogue) && !global.flag[Flag.On_Battle] {
	with obj_dialogue {
		visible = true
	}
}
if is_choicer && stop_draw{
	if !instance_exists(obj_choicer) {
		var cleaned = []
		for (var i = 0; i < array_length(choice_pos_map); i++) {
			var unique = true
			for (var k = 0; k < array_length(cleaned); k++) {
				if choice_pos_map[i].xpos == cleaned[k].xpos && choice_pos_map[i].ypos == cleaned[k].ypos {
					unique = false
				}
			}
			if unique {
				array_push(cleaned,choice_pos_map[i])
			}
		}
		sdm(cleaned)
		instance_create(0,0,obj_choicer,{positionmap: cleaned})
	}
}