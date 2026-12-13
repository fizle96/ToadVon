gpu_set_ztestenable(true);
gpu_set_alphatestenable(true)
draw_set_font(fnt_interact);
draw_set_halign(fa_center);
var last_depth=gpu_get_depth();
gpu_set_depth(depth-1);
if instance_exists(obj_player){
	if distance_to_object(obj_player)<obj_player.range{
		draw_text_color(x,bbox_top-10,"Click to interact",c_lime,c_lime,c_lime,c_lime,1);
	}
}
draw_set_halign(fa_left);
gpu_set_depth(last_depth);
