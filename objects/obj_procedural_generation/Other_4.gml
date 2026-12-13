run_once=false;
created_roulette=false;
rooms_max=round(room_amt_start*((1+stage)/2));
var coord_key=string(room_player[0])+","+string(room_player[1]);
random_set_seed(room_data[$ coord_key].seed);

if rooms[room_player[0],room_player[1]]!=START_ROOM{
	if room_data[$ coord_key].completed==false{
		repeat(irandom_range(15,20)){
			var arr_names=struct_get_names(global.enemies);
			array_delete(arr_names,array_get_index(arr_names,"boss"),1);
			array_delete(arr_names,array_get_index(arr_names,"test"),1);
			var i=irandom_range(0,array_length(arr_names)-1);
		
		
			var xpos=irandom_range(0,room_width-8);
			var ypos=irandom_range(0,room_height-8);
			var inst=instance_create_depth(xpos,ypos,depth,obj_enemy_par);
			inst.enemy=struct_get(global.enemies,arr_names[i]);
		}
	}
}





//props

	if room_data[$ coord_key].completed==false{
		repeat(irandom_range(60,65)){
			var arr_names=struct_get_names(obj_prop_manager.props);
			
			var i=irandom_range(0,array_length(arr_names)-1);
		
		
			var xpos=irandom_range(0,room_width-8);
			var ypos=irandom_range(0,room_height-8);
			var inst=instance_create_depth(xpos,ypos,depth,obj_prop_par);
			inst.prop=struct_get(obj_prop_manager.props,arr_names[i]);
		}
	}









if room==Room1{
	var _coord_key=string(start[0])+","+string(start[1]);
	randomize();
	room_data[$ coord_key]=new create_room([start[0],start[1]],random_get_seed(),false,room_assets[irandom_range(0,array_length(room_assets)-1)]); 
}