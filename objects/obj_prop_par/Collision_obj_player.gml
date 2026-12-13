if prop.particles==true{
	var particles=part_system_create(prop.part_syst);
	part_system_position(particles,x,y);
	instance_destroy();
	audio_play_sound(snd_leafs,10,false,1,0,random_range(0.7,1.3));
}