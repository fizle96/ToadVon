if instance_number(object_index)>1{
	instance_destroy();	
}
#macro EMPTY 0
#macro COMMON_ROOM 1
#macro START_ROOM 2
#macro CURRENT_ROOM 3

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


function create_room(_coord_key,_seed,_completed,_room_asset) constructor{
	coord_key=_coord_key;
	seed=_seed;
	completed=_completed;
	room_asset=_room_asset;
}




room_data={};
room_player=start;
run_once=false;



var coord_key=string(start[0])+","+string(start[1]);
randomize();
room_data[$ coord_key]=new create_room([start[0],start[1]],random_get_seed(),false,room_assets[irandom_range(0,array_length(room_assets)-1)]); 

map_x=0;
map_y=0;
map_center=[map_x,map_y]


created_roulette=false;

completed_amount=0;
stage=1;

room_amt_start=5;
rooms_max=room_amt_start;