state();

if collisions=true{
// collision with solid on x axis
	if (place_meeting(x + hsp, y, obj_player.wall_)) {
		while (!place_meeting(x + sign(hsp), y, obj_player.wall_)) {
			x += sign(hsp);
		}
		hsp = 0;
	}
	

	// collision with solid y axis
	if (place_meeting( x, y + vsp, obj_player.wall_)){
		while (!place_meeting( x, y + sign(vsp), obj_player.wall_)) {
			y += sign(vsp);
		}
		vsp = 0;
	}
	

}
if hsp!=0{
xscale=sign(hsp);	
}
x += hsp;
y += vsp;
x=clamp(x,0,room_width-8)
y=clamp(y,0,room_height-8)