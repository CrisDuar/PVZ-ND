event_inherited();

broke= -1;
spr = bubble_spr;
particles = [];
snd = [pop_snd];
snd_pitch_low = 1.9;
snd_pitch_high = 2.3;

spd=0
spd_max=7
spd_min=7

_yscale=0
_xscale=0

dmg = 0;

plant_apply_effect = function (_id){
    
    // TODO: ADD STUN TO PLANTS
}

//Effect (freezing, poisoning, etc)
zombie_apply_effect = function(_id){
    
    var _stun_time = 1.5;
    
    with(_id){
        
        var _stun = _stun_time * 60;
        
        if (timestop < _stun) timestop = _stun;
    }
}