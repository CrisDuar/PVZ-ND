if (global.gameover){
    
    spd=0
}else{
    
    if (rule_speed){

        if spd > spd_max{spd -= frct}
        if spd < spd_min{spd += acc}
    }
}

if (rule_dist_limit){
    
    if (point_distance(init_x, init_y, x, y) > dist){
        
        show_debug_message($"{point_distance(init_x, init_y, x, y)}")
        instance_destroy();
    }
}

if (rule_homing && homing_target){
    
    var _target_pos = point_direction(x, y, homing_target.x, homing_target.y - 20);
    
    direction -= sin(degtorad(direction - _target_pos))* spd * 1.5;
}

if (rule_point_dir){
    
    _angle = direction;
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
    
    if (trail_t < trail_freq){
        
        trail_t++;
    }else{
        
        part_particles_create(trail_partsys, x, y, trail_part, trail_am);
        trail_t = 0;
    }
}

if (rule_ground){
    //Pool
    if (control_obj.stage == 3 
    && collision_rectangle(305,334,1055,403,self,false,false)
    && distance_to_object(nenufar_obj)>20){
    	get_sunk();	
    }
}