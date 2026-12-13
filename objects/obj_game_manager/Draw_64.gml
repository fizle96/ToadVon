if room==rm_boss and instance_exists(obj_enemy_par){
	//https://stackoverflow.com/questions/929103/convert-a-number-range-to-another-range-maintaining-ratio
	var life=(((obj_enemy_par.hp - 0) * (100 - 0)) / (obj_enemy_par.enemy.hp - 0)) + 0
	draw_healthbar(48,161,271,166,life,c_gray,c_red,c_red,0,true,false);
	draw_sprite_ext(spr_boss_healthbar,-1,0,0,1,1,0,c_white,1);
	run_once=false;
}




if room==rm_boss and !instance_exists(obj_enemy_par){
	if run_once=false{
		juice_transition(rm_cutscene_end,120);
		alarm[0]=120;
		
		run_once=true
	}
}






if instance_exists(obj_player){
	if obj_player.state="DEAD"{
		if dead=false{
			alarm[1]=120;
			dead=true;
		}
		draw_set_halign(fa_center);
		var _x=320/2;
		var _y=10;
		var color=c_dkgray;
		draw_set_font(fnt_dead);
		juice_draw_text(_x,_y,"YOU DIED",120,500,3,3,10,color,color,color,color,1,c_black,20);
		draw_set_halign(fa_left);
	}
}

/*
if instance_exists(obj_player){
	
	
	
	
	
	if obj_player.hp<=0{
		var _x=320/2;
		var _y=10;
		
		draw_set_halign(fa_center);

		var color=c_black;
		draw_set_font(fnt_dead);
		draw_text_ext_transformed_colour(_x,_y,"YOU DIED",120,500,dead_scale,dead_scale,10,color,color,color,color,1);
		
		

		dead_scale=lerp(dead_scale,3.2,0.05);
		
	}
	else{
		if dead_scale!=4{
			dead_scale=4;	
		}
	}
	
	
	
	
	
}
*/