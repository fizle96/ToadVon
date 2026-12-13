
camera=view_camera[0];

xto=lerp(camera_get_view_x(camera),(obj_player.x+mouse_x)/2,0.4)
yto=lerp(camera_get_view_y(camera),(obj_player.y+mouse_y)/2,0.4)
lerp_x=0;
lerp_y=0;






//screen shake
shake_strength=5;
shaking=false;