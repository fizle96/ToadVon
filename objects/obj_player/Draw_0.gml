
if !place_meeting(x,y,water_){
	draw_sprite_ext(sprite_index,false,x,y,xscale,1,angle,c_white,1);
}
else{
	draw_sprite_part_ext(sprite_index,false,0,0,8,6,x-(4*xscale),y,xscale,1,c_white,1);
	
}



//draw stick
dir_cur=lerp(dir_cur,weapon_dir,0.4);
draw_sprite_ext(spr_stick,-1,x,y,1,1,dir_cur,c_white,1);




if instance_exists(obj_warp){
	draw_line(x,y,instance_nearest(x,y,obj_warp).x,instance_nearest(x,y,obj_warp).y)
}
//draw_rectangle_color(x,y,x+7,y+7,c_red,c_red,c_red,c_red,false)


if instance_exists(obj_procedural_generation){
	var coord_key=string(obj_procedural_generation.room_player[0])+","+string(obj_procedural_generation.room_player[1]);



	if obj_procedural_generation.room_data[$ coord_key].completed==true{
		if instance_exists(obj_roulette){
			var dir=point_direction(x,y,obj_roulette.x,obj_roulette.y);
			draw_sprite_ext(spr_arrow,-1,x,y,1,1,dir,c_white,1);
		}
	}
}



if instance_exists(obj_enemy_par){
	var dir=point_direction(x,y,instance_nearest(x,y,obj_enemy_par).x,instance_nearest(x,y,obj_enemy_par).y);
	draw_sprite_ext(spr_arrow_enemy,-1,x,y,1,1,dir,c_white,1);
}
show_debug_message("damage: "+string(attack.damage))