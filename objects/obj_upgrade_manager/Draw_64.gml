if roulette==true{
	gpu_set_ztestenable(true);
	gpu_set_depth(-9999);
	roulette_spd=lerp(roulette_spd,0,0.005);
	yoffset+=roulette_spd;
	draw_sprite(spr_upgrade,-1,0,0);
	var arr_names=struct_get_names(upgrades);
	
	
	for (var i=0; i<array_length(arr_names); i++){
		
		
		var upgrade=struct_get(upgrades,arr_names[i]);
		
		//sine wave that determines the alpha of the text
		var completion = -(((wrap((360/array_length(arr_names)*i)+yoffset,0-string_height(upgrade.name),320) - 0) * (1 - 0)) / (0 - 180)) + 0
		var alpha=1*sin(pi*completion+0)
		
		
		
		var _y=wrap((360/array_length(arr_names)*i)+yoffset,0-string_height(upgrade.name),320);
		
		
			var _distance=point_distance(0,_y,0,180/2)
			if round(_distance)<=6{
			audio_play_sound(snd_roulette,10,false,1,0,random_range(0.7,1.3));	
			}
		
		if (floor(roulette_spd)==0){

			
			var distance=point_distance(0,_y,0,180/2)
			if distance<smallest_distance and chosen=false{
				smallest_distance=distance
				smallest_upgrade=upgrade
			}
			
			
		
		
		}
		else if (floor(roulette_spd)==1){
			alarm[0]=20;
			
		}
		

		
		
		//oof
		draw_text_ext_transformed_colour(320/3-(string_width(upgrade.name)/2)+10,_y,upgrade.name,30,string_width(upgrade.name)+1,1,alpha,0,c_black,c_black,c_black,c_black,alpha);
	}
	
}
else{
	chosen=false;	
}