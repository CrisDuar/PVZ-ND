event_inherited();

//ataque
if time>0 and ataque=false and global.gameover=false and x<1115{
    time -= 1 + (motivated);
}

if (time<=0){
    
    var _proceed = false;
    
    if (hipno){
        
        if (collision_zombie_rectangle(x+10, y-15, x+100, y+5)) _proceed = true;
        
    }else{
        
        if (collision_rectangle(x-100, y-15, x-10, y+5,typeplant_obj, false, false)
        or collision_rectangle(x-100, y-45, x-10, y+5,pumpkin_obj, false, false)){
        
            _proceed = true;
        }else{
            
            // Looks for hypno zombies
            var _zombies = ds_list_create();
            collision_rectangle_list(x-100, y-15, x-10, y+5, eatfather_obj, false, false, _zombies, false)
            
            for (var i = 0; i < ds_list_size(_zombies); i++){
                
                with(_zombies[| i]){ //Checar si alguna planta pasa el filtro para que pueda disparar
                    
                    if (hipno and ignore == false){
                        _proceed = true;
                        break;
                    }
                }
            }
            ds_list_destroy(_zombies);
        }
    }

    if (_proceed){
        time=7*60
        ataque=true
        image_index=0
    }else{
        time=5*60
    }
}



if (ataque){
    hspeed=0
    caneat=false
    
    if (image_index >= 2 and shooted=false){
        
        var _audio = audio_play_sound(atomizer1_snd, 1, false);
        audio_sound_pitch(_audio, irandom_range(0.8, 1.2))
        
        with(instance_create(x-40*image_xscale,y-55, herbicida_obj)){
            if (other.hipno){
                team = 0;
                direction = 0;
            }
        }
        part_particles_create(control_obj.part, x-40*image_xscale, y-55, control_obj.p5, 5);
        shooted=true
    }
    
    if image_index>=11{
        ataque=false
        shooted=false
    }
}
else{
    caneat=true
}


//Sprites
if vida>140{
    if ataque=true{sprite_index=gardshoot1_spr}
    else if comiendo=true {sprite_index=gardeat1_spr}
    else {sprite_index=gardwalk1_spr}
}else if vida>100{
    if ataque=true{sprite_index=gardshoot2_spr}
    else if comiendo=true{sprite_index=gardeat2_spr}
    else {sprite_index=gardwalk2_spr}
}else if vida>30{
    if ataque=true{sprite_index=gardshoot3_spr}
    else if comiendo=true {sprite_index=gardeat3_spr}
    else {sprite_index=gardwalk3_spr}
}else{
    if ataque=true{sprite_index=gardshoot4_spr}
    else if comiendo=true {sprite_index=gardeat4_spr}
    else {sprite_index=gardwalk4_spr}
}

if (vida<=100 and soltarproteccion=false) or (global.nivelterminado==true){
    maxhp = 100
    soltarproteccion=true
    drop(x-27*image_xscale,y-105+30*water,gorra_spr,0,true,image_blend,y,depth-10)
}

