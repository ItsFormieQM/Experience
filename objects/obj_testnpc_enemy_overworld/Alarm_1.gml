//cmd_battle_start(5)
var clmp = clamp(instance_number(object_index)+1,1,9999)
repeat 1 {
	array_push(global.normalbattle_enemyinst,obj_susie_enemy)
	array_push(global.normalbattle_enemyinst,battle_object)
}

alarm[3] = 120
var truthy = false
if global.flag[Flag.Dream_World] {
	truthy = true
}
instance_create(0,0,obj_normal_battler,{samemus: truthy})
sdm(global.normalbattle_enemyinst)
sdm($"LEN: {len(global.normalbattle_enemyinst)}")
for (var i = 0; i < len(global.normalbattle_enemyinst); i++) {
	if object_exists(global.normalbattle_enemyinst[i]) {
		var enemier = instance_create(x,y,global.normalbattle_enemyinst[i])
		enemier.depth = obj_hero_kris.depth
		sdm($"SPAWNED: {enemier.stats.name}, {i+1}")
		global.normalbattle_enemyinst[i] = enemier
	}
}
with all {
	if point_in_rectangle(x,y,camx_ab,camy_ab,camw_ab+camx_ab,camh_ab+camy_ab) && object_index == obj_testnpc_enemy_overworld{
		instance_destroy()
	}
}
