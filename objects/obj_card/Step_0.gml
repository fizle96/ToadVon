y=camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])/2;
if animation==true{
	x=lerp(x,camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])/2,0.2);
}
else{
	x=lerp(x,camera_get_view_x(view_camera[0])-sprite_width,0.2);	
	if round(x)==camera_get_view_x(view_camera[0])-sprite_width{
		

		instance_destroy();
		
	}
}
