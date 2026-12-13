
  if dialog_active=true{
	  	if char_current<string_width(texts[text_current]){
		char_current+=floor(text_spd);
		face_x=random_range(8-4,8+4);
		face_y=random_range(64-4,64+4);
		string_current+=string_char_at(texts[text_current],char_current);
		/*
		if string_char_at(texts[text_current],char_current)=="."{
			text_spd=0.2;	
		}
		else{
			text_spd=1;
		}
		*/
	}
if timed==false{
	if keyboard_check_pressed(vk_space){
		if text_current+1 < array_length(texts){
			char_current =0;
			string_current="";
			text_current+=1;
		}else{
			dialog_active=false;
			text_current=0
			char_current =0;
			string_current="";
			if obj_cutscene_manager.cutscene_running and proceed==true{
				cutscene_proceed();
			}
		}
	}
}
face_x=lerp(face_x,8,0.1);
face_y=lerp(face_y,64,0.1);
  }