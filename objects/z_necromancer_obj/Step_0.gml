event_inherited();

// TODO: Improve the non hpynotized zombies detection.

if global.gameover=false{
    if atackcall<1200{
        if stop=false and x<=1115{
            atackcall++
        }
    }else{
        atackcall=0;
        if (hipno == false and instance_exists(typeplant_obj)) || (hipno == true and instance_number(eatfather_obj) - instance_number(zombiediana_obj) > 1){
            image_index=0
            state=1
        }
    }
}

//velocidad
switch(state){
    case 0://WALKING
        if comiendo=false{sprite_index=sectario1walk_spr}else{sprite_index=sectario1eat_spr}
        walkspeed=-0.18
        caneat=true
    break

    case 1://ATTACK
        sprite_index=sectario1atack_spr
        walkspeed=0
        caneat=false
        
        if image_index>=11{
            
            if atack=false{
                
                audio_play_sound(spell_snd, 1, false);
                
                if (hipno){
                    if instance_number(eatfather_obj) - instance_number(zombiediana_obj) > 1{
                        with(instance_create(x+20,y-60,sectatomb_hipno_obj)){
                            obj = instance_nth_nearest(x,y,eatfather_obj, 2)
                            origin = other.id;
                        }
                    }
                }else{
                    if instance_exists(typeplant_obj){
                        with(instance_create(x-20,y-60,sectatomb_obj)){
                            obj = instance_nearest(x,y,typeplant_obj)
                        }
                    }
                }
                atack=true
            }
            state=2
            tiempo=60
        }
    break
    
    case 2://REST
        sprite_index=sectario1quiet_spr
        walkspeed=0
        caneat=false
        
        if stop=false tiempo--
        
        if tiempo<=0{
            state=0;
            tiempo=60
            atack=false
            caneat = true;
        }
    break
}

//morir
if vida <= 0 or global.nivelterminado=true{
    with(instance_create(x,y,zombieded_obj)){sprite_index=sectario1ded_spr; image_blend=other.image_blend; water=other.water}
    zombiedrop(money)
    instance_destroy();
}

