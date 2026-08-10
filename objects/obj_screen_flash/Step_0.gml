alpha = scr_ease_out(alpha,0,.35);

if(alpha < .01){
	instance_destroy();
}