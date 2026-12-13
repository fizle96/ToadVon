cutscene=function(){
cutscene_start();
cutscene_add(function(){
	cutscene_draw_sprite_fade(100,spr_cutscene_end,-1,0,0,1,1,0,c_white,300) 
	start_dialog_timed(["You did it. you are Toad Von, the Doom frog."],-1,400,false)
})
cutscene_add(function(){
	static run_once=true
	
	if run_once==true{
		juice_transition(rm_menu_main);
		run_once=false;
	}
})
cutscene_add(function(){
	cutscene_end();
})

	
}