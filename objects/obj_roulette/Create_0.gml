angle=irandom_range(0,360-45);
clicked=false;
func=function(){
	if clicked==false{
	obj_upgrade_manager.upgrade_choose();
	alarm[0]=40;
	clicked=true;
	}
}
vsp=3;
yto=0;
run_once=false;
col = make_color_rgb(79, 76, 9);
radius=24;