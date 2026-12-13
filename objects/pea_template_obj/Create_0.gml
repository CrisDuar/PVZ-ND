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

pea_stun = 0;
pea_froze = 8;
pea_burn = 0;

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
        
        var _stun_zom = pea_stun * 60;
        var _froze_zom = pea_froze * 60;
        
        with(id){
            if (!congelado and canfreeze) audio_play_sound(zombifrost_snd,1,false);
                
            if (timecongelado<_froze_zom) timecongelado=_froze_zom;
                
            if (frozenstop<_stun_zom) frozenstop=_stun_zom;
        }
    }
    
    if (type == 1){
        var _burn_zom = pea_burn * 60;
        
        with(id){
                
            if (firetime<_burn_zom) firetime=_burn_zom;
        }
    }
}

plant_apply_effect = function(_id) {
    
    // TODO: Freeze plants
}