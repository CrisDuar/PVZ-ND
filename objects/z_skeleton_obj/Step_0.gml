event_inherited();

if vida>100{
    
    pila = false
    caneat=true
    walkspeed=-0.30
    pilatime=420
    
    if comiendo=false{sprite_index=skeleton2_spr}else{sprite_index=skeleton3_spr}
    
}else{
    
    sprite_index=skeleton4_spr
    caneat=false
    walkspeed=0
    
    
    //Efecto de romperse
    if (pila == false){
        pila = true;
        
        instance_create_depth(x,y-60, depth - 10,destroygrave_obj)
        with(instance_create_depth(x,y-60, depth - 9,luzcafe_obj)){sprite_index=skeletonpolvo_spr}
        audio_play_sound(skeleton1_snd,1,false)
        image_alpha=0
    }
    
    //Tiempo en que está en forma de pila
    if pilatime>0{
    
        pilatime-=1
        
    }else{
        
        //Tiempo concluido
        
        vida=maxhp
        
        instance_create_depth(x,y-60, depth - 10,destroygrave_obj)
        with(instance_create_depth(x,y-60, depth - 9,luzcafe_obj)){sprite_index=skeletonpolvo_spr}
        audio_play_sound(skeleton2_snd,1,false)
        image_alpha=0
        caneat=true
        sunmode = 0;
    }
}

