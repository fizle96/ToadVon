if text_current+1 < array_length(texts)-1{
	char_current =0;
	string_current="";
	alarm[0]=duration;
	text_current+=1;
	
}else{
	dialog_active=false;
	text_current=0
	char_current =0;
	string_current="";
	duration=-1;
	if obj_cutscene_manager.cutscene_running and proceed==true{
		cutscene_proceed();
		
	}
}