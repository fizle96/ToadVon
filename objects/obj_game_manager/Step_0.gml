if room==rm_menu_main or room==rm_cutscene_start or room==rm_cutscene_end{
	instance_deactivate_object(obj_lighting_manager);
	instance_deactivate_object(obj_prop_manager);
	instance_deactivate_object(obj_player);
	instance_deactivate_object(obj_procedural_generation);
	if instance_exists(obj_prop_par){
	instance_destroy(obj_prop_par);
	}
	
}
else{
	instance_activate_object(obj_prop_manager);
	instance_activate_object(obj_lighting_manager);	
	instance_activate_object(obj_player);
	instance_activate_object(obj_procedural_generation);
}
