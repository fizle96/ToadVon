
/// Step
switch (state){
	case "IDLE":
	attack.current_attack=wrap(attack.current_attack,1,attack.attack_amt);
	weapon_dir=point_direction(x,y,mouse_x,mouse_y)+((attack.current_attack%2==0) ? 0 : 180);
	
	
	
	
	
	
	if mouse_check_button(attack_){
		if delay_cur<=0{
			instance_create_depth(x,y,depth-1,obj_slash);
			delay_cur=attack.delay;
			attack.current_attack++;
			juice_camera_shake(5,6);
		}
		delay_cur--;
	}
	
	if mouse_check_button_pressed(parry_){
		if !instance_exists(obj_tongue){
			instance_create_depth(x,y,depth-2,obj_tongue);	
		}
	}
	
	
	
	if sign(mouse_x-x)!=0{
	xscale=sign(mouse_x-x)
	}
	
	
	
	
	
	
	

	// move input
	var hinput = keyboard_check(right_) - keyboard_check(left_);
	var vinput = keyboard_check(down_) - keyboard_check(up_);

	if hinput != 0 {
		hspeed_ += hinput * acceleration_;
		hspeed_ = clamp(hspeed_, -max_speed_, max_speed_);
		
	} else {
		hspeed_ = lerp(hspeed_, 0, friction_);
	}


	if vinput != 0 {
		vspeed_ += vinput * acceleration_;
		vspeed_ = clamp(vspeed_, -max_speed_, max_speed_);
	} else {
		vspeed_ = lerp(vspeed_, 0, friction_);
	}
	
	
	
	if hinput!=0 or vinput!=0{
		t++;
		angle = 20*sin(0.5*t+0);
	}
	else{
		t=0
		angle=0;
	}
	
	
	

	
	if place_meeting(x,y,[obj_enemy_par,obj_bullet_par]){
		var inst = instance_place(x,y,[obj_enemy_par,obj_bullet_par])
		var dir= point_direction(x,y,inst.x,inst.y)+180;
		hspeed_=lengthdir_x(5,dir);
		vspeed_=lengthdir_y(5,dir);
		juice_camera_shake(5,10);
		hp-=inst.dmg;
		state="HURT";
	}
	/*
	if place_meeting(x,y,obj_bullet_par){
		var inst = instance_place(x,y,obj_bullet_par)
		var dir= point_direction(x,y,inst.x,inst.y);
		hspeed_=lengthdir_x(5,dir);
		vspeed_=lengthdir_y(5,dir);
		juice_camera_shake(5,10);
		hp-=inst.dmg;
		state="HURT";
	}
	*/
	
	
	

	// collision with solid on x axis
	if (place_meeting(x + hspeed_, y, wall_)) {
		while (!place_meeting(x + sign(hspeed_), y, wall_)) {
			x += sign(hspeed_);
		}
		hspeed_ = 0;
	}
	x += hspeed_;

	// collision with solid y axis
	if (place_meeting( x, y + vspeed_, wall_)){
		while (!place_meeting( x, y + sign(vspeed_), wall_)) {
			y += sign(vspeed_);
		}
		vspeed_ = 0;
	}
	y += vspeed_;
	
	
	
	
	break;
	
	case "HURT":
	angle=45;
	if sound_hurt==false{
	audio_play_sound(snd_hit,10,false,1,0,random_range(0.7,1.3));
	sound_hurt=true
	}
	hspeed_=lerp(hspeed_,0,0.2);
	vspeed_=lerp(vspeed_,0,0.2);
	
	
	if round(hspeed_)==0{
		state="IDLE"
		sound_hurt=false;
	}

	
	
	
	
	// collision with solid on x axis
	if (place_meeting(x + hspeed_, y, wall_)) {
		while (!place_meeting(x + sign(hspeed_), y, wall_)) {
			x += sign(hspeed_);
		}
		hspeed_ = 0;
	}
	x += hspeed_;

	// collision with solid y axis
	if (place_meeting( x, y + vspeed_, wall_)){
		while (!place_meeting( x, y + sign(vspeed_), wall_)) {
			y += sign(vspeed_);
		}
		vspeed_ = 0;
	}
	y += vspeed_;
	
	break;
	
	
	
	case "DEAD":
	
	hspeed_=lerp(hspeed_,0,0.2);
	vspeed_=lerp(vspeed_,0,0.2);
	
	angle=45;
	// collision with solid on x axis
	if (place_meeting(x + hspeed_, y, wall_)) {
		while (!place_meeting(x + sign(hspeed_), y, wall_)) {
			x += sign(hspeed_);
		}
		hspeed_ = 0;
	}
	x += hspeed_;

	// collision with solid y axis
	if (place_meeting( x, y + vspeed_, wall_)){
		while (!place_meeting( x, y + sign(vspeed_), wall_)) {
			y += sign(vspeed_);
		}
		vspeed_ = 0;
	}
	y += vspeed_;
	
	break;
	
	
	
}
show_debug_message(hp)

x=clamp(x,4,room_width-4);
y=clamp(y,4,room_height-4);

hp=clamp(hp,0,hp_max);
if hp<=0{
	state="DEAD"	
}