//https://www.reddit.com/r/gamemaker/comments/6s2wni/arithmetic_wrap/
function wrap(value,_min,_max){
var range = _max - _min + 1; // + 1 is because max bound is inclusive

return (((value - _min) % range) + range) % range + _min;
}

/**
 * @function game_reset
 * @description this function resets the game FOR REAL
 
 */
function game_reset(){
	with (obj_procedural_generation){
		xsize=30;
		ysize=30;
		rooms=array_create(xsize,EMPTY);
		for (var i = xsize-1; i >= 0; --i) {
		    rooms[i] = array_create(ysize, EMPTY);
		}


		start=[15,15];
		rooms[15,15]=START_ROOM;

		room_cur=[15,15]//starting room


		dx=[1,-1,0,0]
		dy=[0,0,1,-1]

		room_count=1;


		dir=irandom_range(0,3);

		newx=room_cur[0]+dx[dir];
		newy=room_cur[1]+dy[dir];
	
		newpos=[newx,newy];










		room_assets=[rm_roomgen_1,rm_roomgen_2,rm_roomgen_3,rm_roomgen_4,rm_roomgen_5,rm_roomgen_6,rm_roomgen_7,rm_roomgen_8,rm_roomgen_9,rm_roomgen_10,rm_roomgen_11,rm_roomgen_12,rm_roomgen_13,rm_roomgen_14,rm_roomgen_15,rm_roomgen_16];
	
	
		room_data={};
		room_player=start;
		run_once=false;


		map_x=0;
		map_y=0;
		map_center=[map_x,map_y]


		created_roulette=false;

		completed_amount=0;
		stage=1;

		room_amt_start=2;
		rooms_max=room_amt_start;
	}
	with (obj_player){
		angle=0;

		next_coords=[room_width/2,room_height/2];
		x=next_coords[0];
		y=next_coords[1];
		//https://gist.github.com/pixelage/8cc62f804b1ed2f5c99036e50641a30f whoever u are ily <3
		/// Create
		// editable variables

		acceleration_	= 0.5;
		jump_height_	= 14;
		friction_		= 0.3;
		hp_max			= 20;
		
		// control input
		left_			= vk_left;
		right_			= vk_right;
		jump_			= vk_space;
		down_			= vk_down;
		up_				= vk_up;
		attack_			= mb_left;
		parry_			= mb_right;


		// DO NOT CHANGE!
		tongue_size		= 1;
		t				= 0;
		xscale			= 1;
		hspeed_			= 0;
		vspeed_			= 0;
		gravity_		= 1;
		max_speed_		= 3.5;
		hp				= hp_max;
		var wallslayid = layer_get_id("tiles_walls");
		var wallsmapid = layer_tilemap_get_id(wallslayid);

		wall_			= [obj_wall,wallsmapid];

		var layid = layer_get_id("tiles_water");
		var mapid = layer_tilemap_get_id(layid);
		water_=mapid;


		col = make_color_rgb(31, 148, 173);
		radius = 32;



		

		// keyboard map
		keyboard_set_map(ord("D"), right_);
		keyboard_set_map(ord("A"), left_);
		keyboard_set_map(ord("W"), up_);
		keyboard_set_map(ord("S"), down_);

		z=0;

		attack={
		current_attack: 1,
		delay: 15,
		attack_amt: 2,
		damage: 1,
		}
		dir_cur=0;
		weapon_dir=point_direction(x,y,mouse_x,mouse_y)+((attack.current_attack%2==0) ? 0 : 180);
		delay_cur=0;
		state="IDLE";

		range=64;
	
	}
	
	
}

game_reset()