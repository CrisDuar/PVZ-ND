event_inherited();
spd=13
spd_max=13
msk = pea_spr;

pea_basedmg = [30, 25, 50];

_xscale = 1.15;
_yscale = 1.15;

zombie_apply_effect = function(id){
    
    with(id){
        if (vida <= 0){
            audio_play_sound(gw_points_snd,1,false)
            control_obj.soles+=choose(15,25,50)
            instance_create(x,y-40,solmove_obj)
        }
    }
    
}

