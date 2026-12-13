//if the enemy spawns in a wall it dies
if place_meeting(x,y,obj_player.wall_)or place_meeting(x,y,obj_player){
	instance_destroy();	
}