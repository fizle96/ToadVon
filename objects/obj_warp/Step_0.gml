var cur_coord_key=string(obj_procedural_generation.room_player[0])+","+string(obj_procedural_generation.room_player[1]);
if obj_procedural_generation.room_data[$ cur_coord_key].completed==true{
	
	if place_meeting(x,y,obj_player) and can_warp==true{
		
	
	
		var coord_key=string(obj_procedural_generation.room_player[0]+dx)+","+string(obj_procedural_generation.room_player[1]+dy);
		var target_room=obj_procedural_generation.room_data[$ coord_key];
	
		obj_player.next_coords=[room_width/2-dx*250,room_height/2-dy*250]
		var nextroom=target_room.room_asset
		
		juice_transition(nextroom);
		warped=true;
		can_warp=false;
		
		
	
	
	
	
	}
	
}
if dx!= 40 and dy!=40{
	image_xscale=dy*80+(5*dx);
	image_yscale=dx*80+(5*dy)	
}