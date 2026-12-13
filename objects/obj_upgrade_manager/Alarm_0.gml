//show_message(smallest_upgrade)
chosen=true;
var card=instance_create_depth(0,0,-999,obj_card);
card.name=smallest_upgrade.name;
card.description=smallest_upgrade.description;
card.stats=smallest_upgrade.stattxt;
card.upgrade=smallest_upgrade.sprite;
smallest_upgrade.func();
roulette=false;