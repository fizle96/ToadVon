if instance_number(object_index)>1{
	instance_destroy();	
}
randomize();
function create_upgrade(_func,_name,_description,_sprite,_stattxt) constructor {
	func=_func;
	name=_name;
	description=_description;
	sprite=_sprite;
	stattxt=_stattxt;
};

upgrades={
damage : new create_upgrade(upgrade_damage,"The One Punch Man","Legends say he was able to destroy entire galaxies by punching vacuum",spr_upgrade_damage,"+1 dmg"),
joke : new create_upgrade(upgrade_joke,"Demon Annihilator","The strongest of them all.",spr_upgrade_joke,"+0.1 dmg lol"),
tongue_size : new create_upgrade(upgrade_tongue,"Frogwolf","A guy came from another universe and left this one here",spr_upgrade_tongue,"Increased tongue size."),	
damage_mult : new create_upgrade(upgrade_damage_mult,"DoomToad","Run.",spr_upgrade_damage_mult,"x1.5 dmg"),
spd : new create_upgrade(upgrade_speed,"Sonic Toad","Gotta go fast!",spr_upgrade_speed,"+0.5 max spd"),
dps : new create_upgrade(upgrade_dps,"Quick slash","Some guy said it was made from nails?? ew",spr_upgrade_dps,"-1 attack delay"),
tung : new create_upgrade(upgrade_tung,"tung","tung.",spr_upgrade_tung,"+67 tung"),
health_add : new create_upgrade(upgrade_health_add,"Princess Toadstool","How do you think she survives being kidnapped??",spr_upgrade_health_add,"+10 max hp"),
health_mult : new create_upgrade(upgrade_health_mult,"Chicken Wing","The ultimate food.",spr_upgrade_health_mult,"x1.5 max hp")

}


function upgrade_choose(){
	roulette=true;
	roulette_spd=irandom_range(20,30);
}

roulette=false;
yoffset=0;
roulette_spd=5;

smallest_distance=320;
smallest_upgrade=-1;
chosen=false;