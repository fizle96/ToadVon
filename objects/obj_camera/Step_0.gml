if instance_exists(obj_player){
xto=((obj_player.x+mouse_x)/2)-camera_get_view_width(camera)/2;
yto=(obj_player.y+mouse_y)/2-camera_get_view_height(camera)/2;

xto=clamp(xto,0,room_width-camera_get_view_width(camera));
yto=clamp(yto,0,room_height-camera_get_view_height(camera));


if shaking{
	xto=irandom_range(xto-shake_strength,xto+shake_strength);
	yto=irandom_range(yto-shake_strength,yto+shake_strength);
}

lerp_x=lerp(lerp_x,xto,0.4)
lerp_y=lerp(lerp_y,yto,0.4)



camera_set_view_pos(camera,lerp_x,lerp_y);
}