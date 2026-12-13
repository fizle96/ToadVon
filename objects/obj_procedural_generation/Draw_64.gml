//full of magic numbers but all they do is draw a small map

if room!=rm_boss{
	gpu_set_ztestenable(true);
	gpu_set_depth(-999)
for (var i = 0; i < array_length(rooms); ++i) {
    for (var j = 0; j < array_length(rooms[i]); ++j) {
	    var val=rooms[i,j];
		var color=c_white;
		var alpha=1;
		switch val{
		case COMMON_ROOM:
		color=c_white;
		alpha=1;
		break;
		
		case START_ROOM:
		color=c_aqua;
		alpha=1;
		break;
		
		case EMPTY:
		color=c_gray;
		alpha=0;
		break;
		
		case CURRENT_ROOM:
		color=c_red;
		break;
		
		}
		
		if i==room_player[0] and j==room_player[1]{
		color=c_red;
		}
		
		draw_set_colour(color)
		draw_set_alpha(alpha)
		
		
		
		//https://pikuma.com/blog/isometric-projection-in-games
		//this line is the single reason i lost an entire day
		draw_sprite_stacked(spr_map_cell,false,(j*8+i*(8))-(map_center[1]*8+map_center[0]*(8)),(j*8-i*(8))+32-(map_center[1]*8-map_center[0]*8),1,1,45,color,alpha);
		//draw_rectangle(0+i*4,0+j*4,(0+i*4)+4,(0+j*4)+4,false)
		draw_set_alpha(1)
		draw_set_colour(c_white)
	}
}
}