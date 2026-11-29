//Iluminar en la niebla
if glow<360{
    glow+=0.5
}else{
    glow=0
}

//Fuego
if (torch_fire){
    part_particles_create(part, x-random_range(55,65)*image_xscale, y-random_range(85,95), p1, 3);
    
    
    if (burn_timer < burn_timer_max){
        
        burn_timer++
    }else{
        
        burn_timer = 0;
        
        if (hipno){
        
            var _zombies = ds_list_create();
            collision_rectangle_list(x, y-30, x + 100, y+10, eatfather_obj, false, false, _zombies, false);
            
            for (var i = 0; i < ds_list_size(_zombies); i++){
                    
                with(_zombies[| i]){
                    
                    if (hipno == false){
                        zombie_burn(5);
                    }
                }
            }
            ds_list_destroy(_zombies)
        }else{
            
            var obj1 = collision_rectangle(x, y-30, x-70, y+10,typeplant2_obj, false, false)
            var obj2 = collision_rectangle(x, y-30, x-70, y+10,brain_obj, false, false)
            
            if (obj1){with(obj1){plant_burned(false)}}
            if (obj2){with(obj2){event_perform(ev_collision,firespawn_obj)}}
            
            // Burn hipno zombies
            var _zombies = ds_list_create();
            collision_rectangle_list(x, y-30, x - 70, y+10, eatfather_obj, false, false, _zombies, false);
            
            for (var i = 0; i < ds_list_size(_zombies); i++){
                    
                with(_zombies[| i]){
                    
                    if (hipno == true){
                        zombie_burn(5);
                    }
                }
            }
            ds_list_destroy(_zombies)
        }
    }
    
    
    
    
    if glow_alpha<1 glow_alpha+=0.05
    
}else{
    if glow_alpha>0 glow_alpha-=0.05
}

event_inherited();



if (water or control_obj.rain or instance_exists(stormctrl_obj) or congelado) torch_fire = false;
if (fire) torch_fire = true;

if vida>30{
    if comiendo=false{
        sprite_index=zomtorch3_spr
    }else{
        sprite_index=zomtorcheat1_spr
    }
}else{
    if comiendo=false{
        sprite_index=zomtorch4_spr
    }else{
        sprite_index=zomtorcheat2_spr
    }
}