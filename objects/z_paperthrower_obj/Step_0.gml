event_inherited();

if vida>115{
    if comiendo=false{
        if disparando=false{sprite_index=papsho1_spr}else{sprite_index=papshooting1_spr}
    }else{
        sprite_index=papshoeat1_spr
    }
}else if vida>100{
    if comiendo=false{
        if disparando=false{sprite_index=papsho2_spr}else{sprite_index=papshooting2_spr}
    }else{
        sprite_index=papshoeat2_spr}
}else if vida>30{
    if comiendo=false{
        if disparando=false{sprite_index=papsho3_spr}else{sprite_index=papshooting3_spr}
    }else{
        sprite_index=papshoeat3_spr
    }
}else{
    if comiendo=false{
        if disparando=false{sprite_index=papsho4_spr}else{sprite_index=papshooting4_spr}
    }else{
        sprite_index=papshoeat4_spr
    }
}


if (vida<=100 or global.nivelterminado=true) and soltarproteccion=false{
    maxhp = 100
    soltarproteccion=true
    drop(x-17*image_xscale, y-118+30*water, paperboat_spr, 0, true, image_blend, y, depth-10)
}

if x<distancia and comiendo=false and global.gameover=false{
    
    if (timer < timer_max){
        timer++;
    }else{
        timer = 0;
        
        var proceed = false;
        
        if (hipno){
            
            // Look for no hypno zombies
            if (collision_zombie_rectangle(x + 25, y-45, 1100, y+20)) proceed = true;
        }else{
            
            if (collision_rectangle(x-25, y-45, 256, y+20,pumpkin_obj, false, false)){
                proceed = true;
            }else{
                var _plants = ds_list_create();
                collision_rectangle_list(x-25, y-20, 256, y+20, typeplant_obj, false, false, _plants, false)
        
                for (var i = 0; i < ds_list_size(_plants); i++){
                    
                    with(_plants[| i]){ //Checar si alguna planta pasa el filtro para que pueda disparar
                        
                        if (canhit){
                            proceed = true;
                            break;
                        }
                    }
                }
                
                ds_list_destroy(_plants);
            }
            
            // Looks for hypno zombies
            var _zombies = ds_list_create();
            collision_rectangle_list(x-25, y-20, 256, y+20, eatfather_obj, false, false, _zombies, false)
    
            for (var i = 0; i < ds_list_size(_zombies); i++){
                
                with(_zombies[| i]){ //Checar si alguna planta pasa el filtro para que pueda disparar
                    
                    if (hipno and ignore == false){
                        proceed = true;
                        break;
                    }
                }
            }
            
            ds_list_destroy(_zombies);
        }
        
        
        if (proceed){
            disparando = true;
        }else{
            disparando = false;
            shooted = false;
        }
                
        
    }
    
    if (disparando){
        
        hspeed = 0;
        
        if (stop==false and gameover==false){
            image_speed = 0.16 * speed_factor;
        }
        
        if (image_index>=10 and image_index<=12){
            
            if (!shooted){
                shooted=true;
                with(instance_create_depth(x-65*image_xscale,y-55, depth - 1, papel_obj)){
                
                    color = other.image_blend;
                    
                    if (other.hipno){
                        team = 0;
                        direction = 0;
                    }
                } 
            }
            
        }else{
            shooted = false;
        }
        
        if image_index>=0 and image_index<=2{shooted=false}
    }
}else{
    shooted=false;
    disparando=false;
}