if y<yto{
	
	vsp+=0.5;
}
else{
	
	vsp=0;
	if run_once==false{
		audio_play_sound(snd_impact,10,false,1,0,random_range(0.7,1.3));	
		juice_camera_shake(8,30)
		run_once=true;
	}
}

y+=vsp;
y=clamp(y,-999,yto);