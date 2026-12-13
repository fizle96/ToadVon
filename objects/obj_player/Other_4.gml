x=next_coords[0];
y=next_coords[1];

var wallslayid = layer_get_id("tiles_walls");
var wallsmapid = layer_tilemap_get_id(wallslayid);

wall_			= [obj_wall,wallsmapid];

var layid = layer_get_id("tiles_water");
var mapid = layer_tilemap_get_id(layid);
water_=mapid;

if room==rm_boss{
	obj_player.x=room_width/2;
	obj_player.y=room_height/2;	
}