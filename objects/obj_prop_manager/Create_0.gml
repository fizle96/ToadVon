if instance_number(object_index)>1{
	//instance_destroy();	
}
function create_prop(_sprites,_particles=false,_part_syst=-1) constructor{
	sprites=_sprites;
	particles=_particles;
	part_syst=_part_syst;
}

props={
	grass: new create_prop([spr_prop_grass_1,spr_prop_grass_2]),
	bush: new create_prop([spr_prop_bush_1],true,ps_juice_leafs),
}