//https://stackoverflow.com/questions/929103/convert-a-number-range-to-another-range-maintaining-ratio
gpu_set_ztestenable(true);
gpu_set_depth(-99);

var newhp = (((hp - 0) * (100 - 0)) / (hp_max - 0)) + 0
draw_healthbar(320-10,10,320-130-(hp_max-20),20,newhp,c_dkgray,c_red,c_red,1,true,false);