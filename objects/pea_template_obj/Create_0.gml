// Inherit the parent event
event_inherited();

type = 1;

col_partsys = control_obj.part;
col_part = control_obj.p4;
col_am = 4;


// Snow pea, Common pea, Fire pea
pea_basedmg = [12, 10, 15];
pea_sprites = [icepea_spr, pea_spr, fireball_spr];
pea_dist = 50;

on_collision = function(){
    
    var _dist = pea_dist;
    var _target = parentattack_obj;
    
    if (team == 1){
        _dist *= -1;
        _target = typeplant2_obj;
    }
    
    piercing_attack(x, y + 10, _dist, 5);
}

zombie_apply_effect = function(_id) {
    if (type == 0){
        
        var _stun_zom = 0.25;
        var _froze_zom = 8;
        
        if (!congelado and canfreeze) audio_play_sound(zombifrost_snd,1,false)
	
		if (timecongelado<60*_froze_zom) timecongelado=60*_froze_zom;
    }
}

plant_apply_effect = function(_id) {
    
    // TODO: Freeze plants
}