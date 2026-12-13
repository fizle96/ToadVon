hsp=0;
vsp=0;
enemy=global.enemies.test;
hp=enemy.hp;
alarm[0]=1;

attack_delay=1;
attack=-1;


attacking=false;

returned=[]


//laziest solution oat
decrease=0;
dmg=0;

hurt=false;

collisions=true;



col=enemy.lightcol;
radius=enemy.lightradius;
xscale=1;

tutorial=false;




last_slash=noone;
//states
function state_attack(){
	attack_delay--;
	
	if attack_delay==0{
		var attack_number=irandom_range(0,array_length(enemy.modules.attacks)-1)
		attack=method(self,enemy.modules.attacks[attack_number]);
		returned=attack();
		var delay=returned[0];
		
		attacking=false
		
		attack_delay=delay;
		//show_message(returned[1])
		sprite_index=enemy.sprites.attacks[attack_number];
	}
	returned[1]()
	attacking=true;
	
	
	
	
	
	
	if distance_to_object(obj_player)>enemy.view_range and attack_delay==1{
		state=state_idle;
		attack_delay=1;
	}
	if distance_to_object(obj_player)>enemy.attack_range and attack_delay==1{
		state=state_idle;
		attack_delay=1;
	}
	
	
	
	
}

function state_chase(){
	var chase = method(self,enemy.modules.chase)
	chase();
	
	
	if distance_to_object(obj_player)>enemy.view_range{
		state=state_idle;
	}
	if distance_to_object(obj_player)<enemy.attack_range{
		state=state_attack;
	}
	
	sprite_index=enemy.sprites.chase;
	
}
//67


function state_idle(){
	var idle= method(self,enemy.modules.idle)
	idle();
	
	
	
	
	if distance_to_object(obj_player)<enemy.view_range{
		state=state_chase;
	}
	if distance_to_object(obj_player)<enemy.attack_range{
		state=state_attack;
	}
	sprite_index=enemy.sprites.idle;
	
}

function state_hurt(){
	var knock_dir=point_direction(x,y,obj_player.x,obj_player.y)+180;
	
	if hurt==false{
		if last_slash!= instance_place(x,y,obj_slash){
			juice_hitstop(3);	
			hp-=obj_player.attack.damage;
			audio_play_sound(snd_hit,10,false,1,0,random_range(0.5,1.5));
		}
		if enemy.stun==true{
			hsp=lengthdir_x(8,knock_dir);
			vsp=lengthdir_y(8,knock_dir);
			
		}
		hurt=true;
		
		last_slash=instance_place(x,y,obj_slash);
	}
	hsp=lerp(hsp,0,0.1);
	vsp=lerp(vsp,0,0.1);
	
	
	if round(hsp)==0 and round(vsp)==0{
		if hp>0{
			state=state_idle;
			hurt=false;
		}
		else{
			juice_destroy();
			audio_play_sound(snd_death,10,false);
			var pickup=irandom_range(0,5);
			if pickup==2{
				instance_create_depth(x,y,depth,obj_health_pickup)	
			}
		}
	}
}


state=state_idle;












