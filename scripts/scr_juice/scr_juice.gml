function juice_destroy(instance=self){
	instance_destroy(instance);
	var particles=part_system_create(ps_juice_destroy);
	part_system_position(particles,instance.x,instance.y);
}
function juice_camera_shake(strength,duration){
	if instance_exists(obj_camera){
	obj_camera.shaking=true;
	obj_camera.alarm[0]=duration;
	obj_camera.shake_strength=strength;
	}
}
function juice_draw_text(_x,_y,_string,_sep,_w,_xscale,_yscale,_angle,_c1,_c2,_c3,_c4,_alpha,_3dcol,_3ddepth,key=id){
	for (var i = 0;i<_3ddepth;i++){
	draw_text_ext_transformed_colour(_x,_y+i,_string,_sep,_w,_xscale,_yscale,_angle,_3dcol,_3dcol,_3dcol,_3dcol,_alpha);
	}
	draw_text_ext_transformed_colour(_x,_y,_string,_sep,_w,_xscale,_yscale,_angle,_c1,_c2,_c3,_c4,_alpha);
	
	//game_restart()
}
function juice_transition(room_,duration=30){
	obj_transition.alarm[0]=duration;
	obj_transition.room_to=room_;
	obj_transition.fade=true;
}

function juice_white_flash(inst=self){
	gpu_set_fog(true,c_white,0,0);
	draw_sprite_stacked(inst.sprite_index,inst.image_index,inst.x,inst.y,inst.image_xscale,inst.image_yscale,inst.image_angle,inst.image_blend,inst.image_alpha);
	gpu_set_fog(false,c_white,0,0);
}

function juice_hitstop(duration){
	obj_juice_manager.paused=true;
	obj_juice_manager.alarm[0]=duration;
}