if (global.gameover){
    
    spd=0
}else{
    
    if (rule_speed){

        if spd > spd_max{spd -= frct}
        if spd < spd_min{spd += acc}
    }
}

if (rule_dist_limit){
    
    if (point_distance(xstart, ystart, x, y) > dist){
        
        instance_destroy();
    }
}

if (rule_outside == false){
    
    if (!bbox_right || !bbox_bottom || bbox_left>=room_width || bbox_top>=room_height)
    
    if (bbox_right < 0 
        or bbox_left > room_width 
        or bbox_bottom < 0 
        or bbox_top > room_height
    ){
        
        instance_destroy();
    }
}

if image_alpha<1{image_alpha+=0.05}

if (bounce){
	if (bounce_t > 0) bounce_t--;
	
	if (y < control_obj.lim_top || y > control_obj.lim_bottom)
	|| ((x < control_obj.lim_left || x > control_obj.lim_right) && bounce_mode != 0){
		do_bounce();	
	}
}

speed = spd;

if (trail_haspar){
    part_particles_create(trail_partsys, x, y, trail_part, trail_am);
}