event_inherited();
spd=15 
spd_max=15
spr = powerpea_spr

// Snow pea, Common pea, Fire pea
pea_basedmg = [15, 40, 80];
pea_sprites = [icepea2_spr, powerpea_spr, lavapea_spr];
pea_dist = 50;

hit = ds_list_create();
maxhit = 1;

update_maxhit = false;

zombie_apply_effect = function(_id) {
    if (type == 0){
        
        var _stun_zom = 0.25;
        var _froze_zom = 8;
        
        with(_id){
            
            if (frozenstop<60*_stun_zom) frozenstop=60*_stun_zom;
                
            if (timecongelado<60*_froze_zom) timecongelado=60*_froze_zom;
                
            if (!congelado and canfreeze) audio_play_sound(zombifrost_snd,1,false)
        }
    }
}

plant_apply_effect = function(_id) {
    
    // TODO: Freeze plants
}