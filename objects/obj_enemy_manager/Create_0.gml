if instance_number(object_index)>1{
	instance_destroy();	
}
function create_enemy(_view_range,_attack_range,_modules,_sprites,_hp,_stun=true,_lightcol=c_white,_lightradius=0,_stacked=false) constructor{
	view_range=_view_range;
	attack_range=_attack_range;
	modules=_modules;
	sprites=_sprites;
	hp=_hp;
	stun=_stun;
	lightcol=_lightcol;
	lightradius=_lightradius;
	stacked=_stacked
}

global.enemies={
	
	test: new create_enemy(
	64,
	24,
	{
		chase: function(){return chase_mindless(2)},
		attacks: [function(){return attack_mindless(120,2,5,0.1)},function(){return attack_mindless(240,2,5,0.1)}],
		idle: function(){return idle_mindless()}
	},{
		chase: spr_placeholder,
		attacks: [spr_placeholder,spr_placeholder],
		idle: spr_placeholder
	},
	4,
	true
	),
	
	boss: new create_enemy(
	200,
	100,
	{
		chase: function(){return chase_boss(5,60)},
		attacks: [function(){return attack_mindless(50,10,7,0.1)},function(){return attack_laser(40)},function(){return attack_jump(60*3,10)},function(){return attack_mindless(30,5,3.5,0.1)}],
		idle: function(){return idle_boss(20,3)}
	},{
		chase: spr_boss,
		attacks: [spr_boss,spr_boss,spr_boss,spr_boss],
		idle: spr_boss
	},
	50,//temporary, normal is 60
	false,
	make_colour_rgb(111, 117, 28),
	640,
	true
	),
	firefly: new create_enemy(
	64,
	16,
	{
		chase: function(){return chase_firefly(1)},
		attacks: [function(){return attack_mindless(70,2,3,0.1)}],
		idle: function(){return idle_firefly()}
		
	},{
		chase: spr_enemy_firefly,
		attacks: [spr_enemy_firefly],
		idle: spr_enemy_firefly
	},
	2,
	true,
	make_colour_rgb(117, 114, 33),
	16
	),
	
	crocodile: new create_enemy(
	80,
	24,
	{
		chase: function(){return chase_crocodile(4,2)},
		attacks: [function(){return attack_mindless(140,5,5,0.1)}],
		idle: function(){return idle_crocodile()}
		
	},{
		chase: spr_enemy_crocodile,
		attacks: [spr_enemy_crocodile_attack],
		idle: spr_enemy_crocodile
	},
	8,
	true
	),
	
	jaguar: new create_enemy(
	70,
	40,
	{
		chase: function(){return chase_mindless(2)},
		attacks: [function(){return attack_mindless(100,3,4,0.1)},function(){return attack_scratch(60)}],
		idle: function(){return idle_jaguar()}
		
	},{
		chase: spr_enemy_jaguar,
		attacks: [spr_enemy_jaguar_bite,spr_enemy_jaguar_scratch],
		idle: spr_enemy_jaguar
	},
	6,
	true
	),
	
		
		
}