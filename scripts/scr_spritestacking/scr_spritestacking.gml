function draw_sprite_stacked(sprite,fog,_x,_y,_xscale,_yscale,_angle,_color,_alpha){
	
	//makes the sprite not animated so its frames are used as layers instead
	sprite_set_speed(sprite,0,spritespeed_framespersecond);
	
	
	
	for (var i = 0; i < sprite_get_number(sprite); ++i) {
		
		if fog==false{
			draw_sprite_ext(sprite,i,_x,_y-i,_xscale,_yscale,_angle,_color,_alpha);	
		}
		else{
			draw_sprite_ext(sprite,i,_x,_y-i,_xscale,_yscale,_angle,_color,1*(1/i));
			
		}
	}
	

}

function draw_sprite_stacked_part(sprite,fog,_left,_top,_width,_height,_x,_y,_xscale,_yscale,_color,_alpha){
	
	//makes the sprite not animated so its frames are used as layers instead
	sprite_set_speed(sprite,0,spritespeed_framespersecond);
	
	
	
	for (var i = 0; i < sprite_get_number(sprite); ++i) {
		
		if fog==false{
			draw_sprite_part_ext(sprite,i,_left,_top,_width,_height,_x,_y-i,_xscale,_yscale,_color,_alpha);	
		}
		else{
			draw_sprite_part_ext(sprite,i,_left,_top,_width,_height,_x,_y-i,_xscale,_yscale,_color,1*(1/i));
			
		}
	}
	

}