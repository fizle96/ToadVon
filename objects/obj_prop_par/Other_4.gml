if place_meeting(x,y,obj_player.wall_) or place_meeting(x,y,obj_player.water_){
	instance_destroy()
}
var i=irandom_range(0,array_length(prop.sprites)-1)
sprite_index=prop.sprites[i]

x=round(x/16)*16
y=round(y/16)*16
