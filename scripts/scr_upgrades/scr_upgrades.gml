function upgrade_damage(){
	obj_player.attack.damage+=1;
}
function upgrade_joke(){
	obj_player.attack.damage+=0.1;
}
function upgrade_tongue(){
	obj_player.tongue_size+=0.2;
}
function upgrade_damage_mult(){
	obj_player.tongue_size*=1.5;
}
function upgrade_speed(){
	if obj_player.max_speed_<7{
		obj_player.max_speed_+=0.5;
	}
}
function upgrade_dps(){
	if obj_player.attack.delay>2{
		obj_player.attack.delay-=1;
	}
}
function upgrade_tung(){
	
	obj_player.sprite_index=spr_tung;
	
}
function upgrade_health_add(){
	obj_player.hp_max+=10;
	obj_player.hp=obj_player.hp_max;
}
function upgrade_health_mult(){
	obj_player.hp_max*=1.5;
	obj_player.hp=obj_player.hp_max;
}