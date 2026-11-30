event_inherited();
imgshot=snowshooting_spr
imgidle=snowpea_spr

dmg = 12

plant_burned = function (_molotov = false){
    
    if (_molotov){
        
        if (in_danger){
            audio_play_sound(escudo_snd, 1, false)
            exit;
        }else{
            with(instance_create_depth(x,y, depth,peashooter_obj)){image_alpha=0}
        }
    }
    
    with(instance_nearest(x,y,pastoinv_obj)){
        instance_create(x,y+30-offset,fuego_obj)
        instance_create(x,y-offset,destroygrave_obj)
    }
    
    vida = 0;
}
