if instance_exists(obj_player){
x=obj_player.x;
y=obj_player.y;

image_yscale=obj_player.attack.current_attack%2==0 ? 1 : -1;
image_angle=point_direction(x,y,mouse_x,mouse_y)
}