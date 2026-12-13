if parryable==true{
	juice_hitstop(3)
	juice_destroy();
	obj_player.hp+=2;
	var particles=part_system_create(ps_juice_parry);
	part_system_position(particles,x,y);
	part_system_angle(particles,point_direction(x,y,other.x,other.y));
	audio_play_sound(snd_parry,10,false,1,0,random_range(1,1.3));
	audio_play_sound(snd_hit,10,false,1,0,random_range(1,1.3));
	
}