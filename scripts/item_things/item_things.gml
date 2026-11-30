function Item(_name,_description,_usescr,_argarray) constructor{
	name = _name
	description = _description
	exec = _usescr
	args = _argarray
}


function item_heal(num) {
	for (var i = 0; i < len(global.hp); i++) {
		global.hp[i] += num
		global.hp[i] = clamp(global.hp[i],0,global.maxhp[i])
	}
	snd_play(snd_heal,1.2)
	
}
function item_drug_urself(interpretts) {
	var cmd = ""
	var range = []
	for (var i = 0; i <= len(interpretts); i++) {
		if strat(interpretts,i) == ":" {
			var temp = ""
			i++
			for (var j = i; j <= len(interpretts)+1; j++) {
				if j > len(interpretts) {
					array_push(range,temp)
					break
				}
				if strat(interpretts,j) == "-" {
					array_push(range,temp)
					j++
					temp = ""
				}
				
				temp += strat(interpretts,j)
			}
			break
		}
		cmd += strat(interpretts,i)
	}
	sdm($"RANGE: {range}")	
	sdm($"CMD: {cmd}")
	var ri = irandom_range(0,len(range)-1)
	sdm(range[ri])
	cmd_hp_set(0,range[ri])
	global.hp[0] -= real(irandom_range(0,real(range[ri])))
} 
function item_givetp(amnt) {
	global.tp += amnt
	snd_play(snd_cardrive,1.2,1.2)
}
function item_settp(amnt) {
	global.tp = amnt
	snd_play(snd_cardrive,1.2,1.2)
}
function scr_item_parse(temp) {
	for (var i = 0; i < len(temp); i++) {
		
	}
}
function scr_item_function_stringify(ifunc) {
	var temp = script_get_name(ifunc)
	return temp
}
