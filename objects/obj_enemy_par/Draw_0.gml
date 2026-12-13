if instance_exists(obj_player){
var dir = point_direction(x,y,obj_player.x,obj_player.y);

if !place_meeting(x,y,obj_slash){
	if !place_meeting(x,y,obj_player.water_){
		if enemy.stacked==false{
			draw_sprite_ext(sprite_index,image_index,x,y,xscale,image_yscale,image_angle,image_blend,image_alpha)
		} else{
			
			draw_sprite_stacked(sprite_index,false,x,y,image_xscale,image_yscale,dir,image_blend,image_alpha)
		}
	}
	else{
		if enemy.stacked==false{
			draw_sprite_part_ext(sprite_index,-1,0,0,sprite_width,sprite_height*0.75,x-(sprite_xoffset*xscale),y-(sprite_yoffset*image_yscale),xscale,image_yscale,image_blend,image_alpha);	
		} else{
			draw_sprite_stacked_part(sprite_index,false,0,0,sprite_width,sprite_height*0.75,x-(sprite_xoffset*image_xscale),y-(sprite_yoffset*image_yscale),image_xscale,image_yscale,image_blend,image_alpha);	
		}
	}
}
else{
	juice_white_flash();
	
}
}
if tutorial==true{
	draw_set_font(fnt_interact)
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	juice_draw_text(x-string_width("Hit me with the left mouse button")/2,y-16,"Hit me with the left mouse button",8,300,1,1,-4,c_lime,c_lime,c_lime,c_lime,1,c_green,4);	
}