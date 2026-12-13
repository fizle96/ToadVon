function chase_mindless(spd){
	var dir=point_direction(x,y,obj_player.x,obj_player.y);
	hsp=lengthdir_x(spd,dir);
	vsp=lengthdir_y(spd,dir);
	image_speed=1;
}

function attack_mindless(delay,dmg,strength,_decrease){
	image_speed=1;
	var dir=point_direction(x,y,obj_player.x,obj_player.y);
	hsp=lengthdir_x(strength,dir);
	vsp=lengthdir_y(strength,dir);
	
	obj_enemy_par.decrease=_decrease
	obj_enemy_par.dmg=dmg
	//god forgive me for this but every attack should have one of these even if its empty
	var secondary_action=function(){
		hsp=lerp(hsp,0,decrease);
		vsp=lerp(vsp,0,decrease);
	}
	return [delay,secondary_action];//ew
}

function idle_mindless(){
	hsp=0;
	vsp=0;
}

function chase_boss(spd,delay,key=id){
	
	static counters={};
	var _name=string(key);
	
	counters[$ _name] ??=0;
	counters[$ _name]++;
	
	if counters[$ _name]%delay==0{
		var dir=point_direction(x,y,obj_player.x,obj_player.y);
		hsp=lengthdir_x(spd,dir);
		vsp=lengthdir_y(spd,dir);
	}
	hsp=lerp(hsp,0,0.1);
	vsp=lerp(vsp,0,0.1);
}

function idle_boss(bullet_amt,bullet_speed,key=id){
	hsp=0;
	vsp=0;
	//this is honestly a very neat way to have a per instance counter on a function but its extremely ugly ngl
	static counters={};
	var _name=string(key);
	
	counters[$ _name] ??=0;
	counters[$ _name]++;
	
	if counters[$ _name]%20==0{
		for (var i = 0; i < bullet_amt; ++i) {
			var inst=instance_create_depth(x,y,depth-1,obj_bullet_par);
			var dir=(360/bullet_amt)*i+(counters[$ _name]/20*5)
			inst.bullet=obj_bullet_manager.bullets.common;
			inst.hsp=lengthdir_x(bullet_speed,dir);
			inst.vsp=lengthdir_y(bullet_speed,dir);
		}
	}
}

function attack_laser(delay,key=id){
	
	var angle=0;
	
	
	var	inst=instance_create_depth(x,y,depth-1,obj_bullet_par);
	inst.bullet=obj_bullet_manager.bullets.sunray;
	inst.caller=self;
	inst.image_angle=point_direction(x,y,obj_player.x,obj_player.y)+choose(-30,30);
	
	var secondary_action=function(){
		hsp=0;
		vsp=0;
	}
	return [delay,secondary_action];//ew
}


function attack_jump(delay,jump_strength){
		vsp=-jump_strength
		
		collisions=false;
	var secondary_action=function(){
		var dir=point_direction(x,y,obj_player.x,obj_player.y);
		var ypos=obj_player.y;
		if y<=ypos and collisions==false{
		hsp=lengthdir_x(3,dir);
		vsp+=0.3;
		
		}
		
		
		if y>=ypos-20 and collisions==false{
			
			vsp=0;	
			hsp=0;
			collisions=true;
			audio_play_sound(snd_impact,10,false,1,0,random_range(0.7,1.3));
		}
		
		if collisions=false{
			y=clamp(y,-9999,ypos-20);
		}
		
	}
	return [delay,secondary_action];//ew
}
function chase_firefly(spd){
	var dir=point_direction(x,y,obj_player.x,obj_player.y)+180;
	hsp=lengthdir_x(spd,dir);
	vsp=lengthdir_y(spd,dir);
}
function idle_firefly(key=id){
	static counters={};
	var _name=string(key);
	
	counters[$ _name] ??=0;
	counters[$ _name]++;
	if counters[$ _name]%60==0{
	var dir=point_direction(x,y,x+irandom_range(-30,30),y+irandom_range(-30,30));
	hsp=lengthdir_x(1,dir);
	vsp=lengthdir_y(1,dir);
	}
}


function chase_crocodile(waterspd,landspd){
	var dir=point_direction(x,y,obj_player.x,obj_player.y);
	if place_meeting(x,y,obj_player.water_){
		hsp=lengthdir_x(waterspd,dir);
		vsp=lengthdir_y(waterspd,dir);
	}
	else{
		hsp=lengthdir_x(landspd,dir);
		vsp=lengthdir_y(landspd,dir);
	}
}
function idle_crocodile(key=id){
	
	
	
	static counters={};
	var _name=string(key);
	
	counters[$ _name] ??=0;
	counters[$ _name]++;
	if counters[$ _name]%60==0{
		var water_layer=layer_get_id("tiles_water")
		var water_tilemap=layer_tilemap_get_id(water_layer);
		
	
		var _x=irandom(tilemap_get_width(water_tilemap)-1)
		var _y=irandom(tilemap_get_height(water_tilemap)-1)
	
		var xto=tilemap_get_x(water_tilemap)+(_x*tilemap_get_width(water_tilemap));
		var yto=tilemap_get_y(water_tilemap)+(_y*tilemap_get_height(water_tilemap));
		
		
		var dir=point_direction(x,y,xto,yto);
		hsp=lengthdir_x(1,dir);
		vsp=lengthdir_y(1,dir);
	}
}

function attack_scratch(delay,key=id){
	
	var secondary_action=function(){
		
	}
	return [delay,secondary_action];//ew
}
function idle_jaguar(key=id){
	
	static counters={};
	var _name=string(key);
	
	counters[$ _name] ??=0;
	counters[$ _name]++;
	if counters[$ _name]%240==0{
	var angle=0;
	image_speed=1;
	
	var	inst=instance_create_depth(x,y,depth-1,obj_bullet_par);
	inst.bullet=obj_bullet_manager.bullets.scratch;
	inst.caller=self;
	var dir=point_direction(x,y,obj_player.x,obj_player.y)
	inst.hsp=lengthdir_x(4.5,dir);
	inst.vsp=lengthdir_y(4.5,dir);
	inst.image_angle=dir;
	}
}