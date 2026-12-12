event_inherited();

broke=sporebroke_spr
spr = goop_spr
particles = []

trail_haspar = true;
trail_am = 3;
trail_part = control_obj.p5;
trail_freq = 5;

dmg = 0;

plant_apply_effect = function (_id){
    
    var _goop_time = 600;
    
    with(_id){
        if (canpoison){
            if (poison<=0) audio_sound_pitch(audio_play_sound(poison1_snd,1,false),random_range(1,1.4));
            if (wall) poison = _goop_time*2 else poison = _goop_time;
            image_alpha=0.5
            
            // TODO: ADD PLANT STUN
        }
    }
}

//Effect (freezing, poisoning, etc)
zombie_apply_effect = function(_id){
    
    var _goop_time = 5;
    var _stun_time = 4
    
    with(_id){
        if (gooptime<60*_goop_time) gooptime=60*_goop_time;
            
        if (goopstun<60*_stun_time) goopstun=60*_stun_time;
    }
}
