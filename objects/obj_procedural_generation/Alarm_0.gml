for (var i = 0; i < 3; ++i) {
	if rooms[room_player[0]+dx[i],room_player[1]+dy[i]]==COMMON_ROOM{
		instance_create_depth(room_width/2,room_height/2,-1,obj_warp);
	}
}	