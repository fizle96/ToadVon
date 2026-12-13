if instance_number(object_index)>1{
	instance_destroy();	
}
//https://www.reddit.com/r/gamemaker/comments/91v8xv/vibrant_lighting_through_a_super_simple_shader/
lighting = surface_create(camera_get_view_width(view_camera[0]),camera_get_view_height(view_camera[0]));