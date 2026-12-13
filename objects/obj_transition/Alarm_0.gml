fade=false;
if instance_exists(obj_cutscene_manager){
	if obj_cutscene_manager.cutscene_running{
		cutscene_proceed();	
	}
}
room_goto(room_to)
