if room!=rm_boss{
	if completed_amount==rooms_max{
	room_amt_start=round(2*((1+stage)/2));
	show_message(stage)
	}
if room_count<rooms_max{
	do {
	
		dir=irandom_range(0,3);

		newx=room_cur[0]+dx[dir];
		newy=room_cur[1]+dy[dir];
	
		//show_debug_message(room_count)
	
	
	
	} until (rooms[newx,newy]==EMPTY);
}
if rooms[newx,newy]==EMPTY{
	room_cur=[newx,newy];
	rooms[newx,newy]=COMMON_ROOM;
	
	
	//create an actual room assigned to the created room's coordinate
	var coord_key=string(newx)+","+string(newy);
	randomize();
	room_data[$ coord_key]=new create_room([newx,newy],random_get_seed(),false,room_assets[irandom_range(0,array_length(room_assets)-1)]); 
	
	
	
	
	room_count++;	
}
rooms[15,15]=START_ROOM;


var coord_key=string(room_player[0])+","+string(room_player[1]);
if !instance_exists(obj_enemy_par){
	
	
	if created_roulette==false and room_data[$ coord_key].completed=false{
		//create roulette in the correct spot
		var _x = obj_roulette_spot.x;
		var _y = obj_roulette_spot.y;
		var inst=instance_create_depth(_x,_y-720,obj_player.depth,obj_roulette);
		inst.yto=_y;
		
		created_roulette=true;	
		
		completed_amount++;
	}
	
	
	room_data[$ coord_key].completed=true;
	
	
}
else{
	//room_data[$ coord_key].completed=false;
}




//creat warps to surrounding rooms. everything on step bc no time
if room_count==rooms_max and run_once==false{
	
	for (var i = 0; i < 4; ++i) {
		if rooms[room_player[0]+dx[i],room_player[1]+dy[i]]==COMMON_ROOM or rooms[room_player[0]+dx[i],room_player[1]+dy[i]]==START_ROOM{
			
			
			var warp=instance_create_depth(room_width/2+dx[i]*300,room_height/2+dy[i]*300,-1,obj_warp);
			warp.dx=dx[i];
			warp.dy=dy[i];
			
			
		}
	}	
	run_once=true;
}

map_x=lerp(map_x,room_player[0],0.1);
map_y=lerp(map_y,room_player[1],0.1);
map_center=[map_x,map_y];




}








//reinitialization when finishing a stage
if completed_amount==rooms_max{
	
	
	if room!=rm_boss{
		xsize=30;
		ysize=30;
		rooms=array_create(xsize,EMPTY);
		for (var i = xsize-1; i >= 0; --i) {
		    rooms[i] = array_create(ysize, EMPTY);
		}


		start=[15,15];
		rooms[15,15]=START_ROOM;

		room_cur=[15,15]//starting room
	
	
		
		room_count=1;


		dir=irandom_range(0,3);

		newx=room_cur[0]+dx[dir];
		newy=room_cur[1]+dy[dir];
	
		newpos=[newx,newy];
	
	
	
		room_data={};
		room_player=start;
		run_once=false;



		var _coord_key=string(start[0])+","+string(start[1]);
		randomize();
		room_data[$ _coord_key]=new create_room([start[0],start[1]],random_get_seed(),false,room_assets[irandom_range(0,array_length(room_assets)-1)]); 

		map_x=0;
		map_y=0;
		map_center=[map_x,map_y]


		created_roulette=false;

		completed_amount=0;
	}
	obj_player.x=room_width/2;
	obj_player.y=room_height/2;
	if stage!=3{
		if room!=rm_boss{
			stage++;
			juice_transition(rm_start,120);
			
		}
	}
	else{
		if room!=rm_boss{
			juice_transition(rm_boss,120);
			
		}
	}

	
}
