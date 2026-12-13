cutscene=function(){
cutscene_start();
cutscene_add(function(){
	cutscene_draw_sprite_fade(100,spr_cutscene_start_1,-1,0,0,1,1,0,c_white,300) 
	start_dialog_timed(["A long, long time ago, there was a frog. A very special one."],-1,400,false)
})
cutscene_add(function(){
	cutscene_draw_sprite_fade(100,spr_cutscene_start_2,-1,0,0,1,1,0,c_white,300)
	start_dialog_timed(["It had a very beautiful sparkle in its eyes."],-1,400,false)
})
cutscene_add(function(){
	cutscene_draw_sprite_fade(100,spr_cutscene_start_3,-1,0,0,1,1,0,c_white,300)
	start_dialog_timed(["Because it was EVIL!"],-1,400,false)
})
cutscene_add(function(){
	cutscene_draw_sprite_fade(100,spr_cutscene_start_4,-1,0,0,1,1,0,c_white,300)
	start_dialog_timed(["It wanted to eat the sun and become a god, but another frog had already done that."],-1,400,false)
})
cutscene_add(function(){
	cutscene_draw_sprite_fade(100,spr_cutscene_start_3,-1,0,0,1,1,0,c_white,300)
	start_dialog_timed(["And it was willing to do ANYTHING to take its place"],-1,400,false)
})
cutscene_add(function(){
	static run_once=true
	
	if run_once==true{
		juice_transition(Room1,400);
		run_once=false;
	}
})
cutscene_add(function(){
	cutscene_end();
})

	
}