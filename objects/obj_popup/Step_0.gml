life--;

var progress = 1 - (life / life_max);

progress = clamp(progress,0,1);

if(progress < .15){

    alpha = scr_damp(alpha,1,.35);

    scale = scr_damp(
        scale,
        1,
        .35
    );

    offset_y = scr_damp(
        offset_y,
        0,
        .30
    );

}else if(progress > .80){

	alpha = scr_damp(alpha,0,.15);

}else{

	alpha = 1;

}

if(life <= 0){

   instance_destroy();

}