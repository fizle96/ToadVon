function cutscene_start(){
	obj_cutscene_manager.cutscene_running=true;
}
function cutscene_add(_func){
	array_push(obj_cutscene_manager.queue,_func)	
}
function cutscene_proceed(){
	array_delete(obj_cutscene_manager.queue,0,1)
}
function cutscene_draw_sprite_fade(_fadeduration,_sprite,_subimg,_x,_y,_xscale,_yscale,_angle,_color,_duration,key=id){
	static counters={};
	var _name=string(key);
	
	counters[$ _name] ??=0;
	counters[$ _name]++;
	
	//EEEEEEEEEEEWWWWWWWWWWW LOOK AT TS
	obj_cutscene_manager.drawing_sprite=true;
	if counters[$ _name]==1{
		obj_cutscene_manager.fade=true;
	}
	
	
	obj_cutscene_manager.fadeduration=_fadeduration
	obj_cutscene_manager.sprite=_sprite
	obj_cutscene_manager.sprite_subimg=_subimg
	obj_cutscene_manager.sprite_x=_x
	obj_cutscene_manager.sprite_y=_y
	obj_cutscene_manager.sprite_xscale=_xscale
	obj_cutscene_manager.sprite_yscale=_yscale
	obj_cutscene_manager.sprite_angle=_angle
	obj_cutscene_manager.sprite_color=_color
	
	
	
	
	if counters[$ _name]%_duration==0{
		obj_cutscene_manager.fade=false;
		obj_cutscene_manager.alarm[1]=_fadeduration;
			
	}
	counters[$ _name]=wrap(counters[$ _name],0,_duration+_fadeduration)
}


function cutscene_wait(_frames){
	obj_cutscene_manager.alarm[0]=_frames;
}
function cutscene_end(){
	obj_cutscene_manager.cutscene_running=true;
	obj_cutscene_manager.queue=[];
}