if cutscene_running==true and array_length(queue)!=0{
queue[0]();	
}
if fade==true{
	fadealpha+=1/fadeduration;	
}
else{
	fadealpha-=1/fadeduration;
}
fadealpha=clamp(fadealpha,0,1);
