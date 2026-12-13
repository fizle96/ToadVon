if instance_number(object_index)>1{
	instance_destroy();	
}
function create_bullet(_dmg,_sprite,_func,_parryable,_destroy_onwall,_can_die=false,_life=infinity) constructor{
	dmg=_dmg;
	sprite=_sprite;
	func=_func;
	parryable=_parryable;
	destroy_onwall=_destroy_onwall
	can_die=_can_die;
	life=_life;
}



bullets={
	common: new create_bullet(1,spr_bullet_common, function(){bullet_common(5,2)},true,true),
	sunray: new create_bullet(5,spr_sun_ray, function(){bullet_sunray()},false,false,true,480),
	scratch: new create_bullet(2,spr_scratch, function(){bullet_scratch()},true,true),
	
}