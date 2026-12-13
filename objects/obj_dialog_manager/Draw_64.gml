draw_set_font(fnt_dialog);
    if dialog_active=true{


draw_sprite(spr_dialog_background,image_index,0,100)
if face!=-1{
	draw_sprite(face,-1,face_x,face_y)
	text_x=100;
}
else{
	text_x=10;	
}
draw_text_ext(text_x,text_y,string_current,12,200);
	}