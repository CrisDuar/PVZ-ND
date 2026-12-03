event_inherited();
spd=7
spd_max=7

// Snow pea, Common pea, Fire pea
pea_basedmg = [0, 5, 10];
pea_sprites = [icepea2_spr, powerpea_spr, lavapea_spr];
pea_dist = 15;

zombie_apply_effect = function(_id) {
    if (type == 0){
        
        var _froze_zom = 4;
        
        if (!congelado and canfreeze) audio_play_sound(zombifrost_snd,1,false)
	
		if (timecongelado<60*_froze_zom) timecongelado=60*_froze_zom;
    }
}


plant_apply_effect = function(_id) {
    
    // TODO: Freeze plants
}
