sprite_index=bullet.sprite;
x+=hsp;
y+=vsp;
if instance_exists(obj_player){
	if place_meeting(x,y,obj_player.wall_) and bullet.destroy_onwall==true{
		juice_destroy();
		audio_play_sound(snd_bulletwall,10,false,1,0,random_range(0.7,1.3));
	}
}
bullet_func();