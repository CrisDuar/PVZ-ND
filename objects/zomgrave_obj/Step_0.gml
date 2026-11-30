event_inherited();

if vida>200{
    spr_idle=tumbamulti1_spr
    spr_prod=tumbamulti2_spr
}else if vida>100{
    spr_idle=tumbamulti3_spr
    spr_prod=tumbamulti4_spr
}else{
    spr_idle=tumbamulti5_spr
    spr_prod=tumbamulti6_spr
}

image_speed=local_img

if (sun_producing){
    sprite_index = spr_prod;
    
    if (image_index>=sun_frame and sun == false){
        
        create_sun(x, y-20, zom_grave_obj, 25, 1);
        sun=true
    }
    
    if (floor(image_index) >= image_number - 1){
        
        sun_producing = false;
        image_index = 0;
        sun=false
    }
    
}else{
    sprite_index = spr_idle;
}


if (global.iniciogame and global.nivelterminado=false and global.gameover=false){
    
    // Produce Zoms
    if (room==izombie_rm or (control_obj.multijugador and global.vsgamemode!=2)){
        if t>0{
            t-=1
        }else{
            sun_producing = true;
            t=t_sun
        }
        
        canspawn = false;
    }
    
    // Spawn zombies
    if (global.vsgamemode==2 and control_obj.multijugador){
        if tvs>0{
            tvs--
        }else{
            tvs=irandom_range(30,60)*60
            
            spawnTime = spawnTimeMax;
            spawned = true;
        }
    }
}