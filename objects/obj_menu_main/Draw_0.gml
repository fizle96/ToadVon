	roulette_spd=lerp(roulette_spd,0,0.005);
	yoffset+=roulette_spd;
	
	draw_sprite(spr_menu_main,-1,0,0);
	draw_set_font(fnt_menu_main);
	
	
	for (var i=0; i<array_length(options); i++){
		
		
		var option=options[i];
		
		//sine wave that determines the alpha of the text
		var completion = -(((wrap((360/array_length(options)*i)+yoffset,0-string_height(option),320) - 0) * (1 - 0)) / (0 - 180)) + 0
		var alpha=1*sin(pi*completion+0)
		
		
		
		var _y=wrap((360/array_length(options)*i)+yoffset,0-string_height(option),320);
		
		if round(roulette_spd)>0{
		var _distance=point_distance(0,_y,0,180/2)
			if round(_distance)<=6{
			audio_play_sound(snd_roulette,10,false,1,0,random_range(0.7,1.3));	
		}
		}

		
		
		//oof
		var color=c_gray;
		var _3dcol=c_dkgray;
		var selected=-1
		if mouse_x>320/3-(string_width(option)/2)*alpha+10 and mouse_x<320/3+(string_width(option)/2)*alpha+10 and mouse_y>_y and mouse_y<_y+((string_height(option))*alpha){
			color=c_lime;	
			_3dcol=c_green
			selected=options[i];
		}
		if mouse_check_button_pressed(mb_left){
			switch selected{
				case "PLAY":
					juice_transition(rm_cutscene_start,120);
			
					break;
				case "LEAVE:(":
					show_message("meanie:(");
					game_end();
					break;
			}
		}
		juice_draw_text(320/3-(string_width(option)/2)+10,_y,option,30,string_width(option)+1,1,alpha,0,color,color,color,color,alpha,_3dcol,5)
	}
