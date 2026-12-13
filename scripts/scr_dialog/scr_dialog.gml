function start_dialog(_texts,_face,proceed_=true){
obj_dialog_manager.texts=_texts;

obj_dialog_manager.face=_face;
obj_dialog_manager.dialog_active=true;
obj_dialog_manager.timed=false;
obj_dialog_manager.proceed=_proceed;
}
function start_dialog_timed(_texts,_face,_duration,_proceed){
obj_dialog_manager.texts=_texts;
if obj_dialog_manager.dialog_active==false{
	obj_dialog_manager.alarm[0]=_duration;
}
obj_dialog_manager.face=_face;
obj_dialog_manager.dialog_active=true;
obj_dialog_manager.timed=true;
obj_dialog_manager.duration=_duration;
obj_dialog_manager.proceed=_proceed;

}