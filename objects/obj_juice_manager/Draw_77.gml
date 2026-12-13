if paused{
	/*
	if run_once==false{
		
		pause_surf=surface_create(surface_get_width(application_surface),surface_get_height(application_surface));
		surface_copy(pause_surf,0,0,application_surface)
		
		if buffer_exists(pause_buffer){
		buffer_delete(pause_buffer);	
		}
		pause_buffer=buffer_create(surface_get_width(application_surface)*surface_get_height(application_surface)*4,buffer_fixed,1);
		buffer_get_surface(pause_buffer,pause_surf,0);
		
		instance_deactivate_all(true);
		instance_activate_object(obj_lighting_manager)
		run_once=true;	
	}
	
	
	surface_set_target(application_surface);
	if (surface_exists(pause_surf)){
		
		draw_surface(pause_surf,0,0);
	}
	else{
		pause_surf=surface_create(surface_get_width(application_surface),surface_get_height(application_surface));
		buffer_set_surface(pause_buffer,pause_surf,0);
		
	}
	surface_reset_target();
	
}
else{
	if run_once==true{
		if surface_exists(pause_surf){
			surface_free(pause_surf);	
		}
		if buffer_exists(pause_buffer){
			buffer_delete(pause_buffer);	
		}
		instance_activate_all();	
		run_once=false;
	}
	*/
}