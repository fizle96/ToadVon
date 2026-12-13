
if surface_exists(lighting){
	surface_set_target(lighting);
	gpu_set_depth(-98);
	
	draw_set_color(c_black);
	draw_rectangle(0,0,camera_get_view_width(view_camera[0]),camera_get_view_height(view_camera[0]),false);
	draw_clear_alpha(c_black,1);
	gpu_set_blendmode(bm_add);
	with(obj_light) {
		draw_circle_colour(x-camera_get_view_x(view_camera[0]),y-camera_get_view_y(view_camera[0]),radius,col,c_black,false);
	}
	with(obj_roulette) {
		draw_circle_colour(x-camera_get_view_x(view_camera[0]),y-camera_get_view_y(view_camera[0]),radius,col,c_black,false);
	}
	with(obj_godray) {
		var height=sprite_get_height(sprite_index)
		var width=sprite_get_width(sprite_index)
		for (var i = 0; i < height; ++i) {
			
			draw_sprite_part_ext(sprite_index,image_index,0,i,width,1,x-sprite_xoffset-camera_get_view_x(view_camera[0]),(y-sprite_yoffset+i)-camera_get_view_y(view_camera[0]),image_xscale,image_yscale,image_blend,(1/height*i)-0.4);
		}
		
		
		draw_ellipse_colour(x-camera_get_view_x(view_camera[0])-(size+6),y-camera_get_view_y(view_camera[0])-6,x-camera_get_view_x(view_camera[0])+(size+6),y-camera_get_view_y(view_camera[0])+6,make_colour_rgb(196, 192, 102),c_black,false);
	}
	gpu_set_blendmode(bm_normal);
	
	surface_reset_target();
	

	shader_set(shd_lighting);

	var tex = surface_get_texture(lighting);
	var handle = shader_get_sampler_index(shd_lighting,"lighting");
	texture_set_stage(handle,tex);

	draw_surface(application_surface,0,0);

	shader_reset();
	draw_set_color(c_white);
}
else{
	lighting = surface_create(camera_get_view_width(view_camera[0]),camera_get_view_height(view_camera[0]));	
}
