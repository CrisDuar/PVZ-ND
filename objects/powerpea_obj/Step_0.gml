// Inherit the parent event
event_inherited();

if (type == 0){
    
    if (!update_maxhit){
        
        update_maxhit = true;
        maxhit = ds_list_size(hit) + 4;
    }
}else{
    
    update_maxhit = false;
}

// Inherit the parent event
event_inherited();

type = clamp(type, 0, 2)

switch(type){
    case 0:
        snd = [pea_impact_snd, pea_impact2_snd];
        sprite=icepea_spr
        broke=icepeabroke_spr
        particles = [snpeaparticle_spr,snpeaparticle2_spr,snpeaparticle3_spr]
        
        trail_haspar = false;
        col_haspar = false;
        dmg = 12;
    break
    
    case 1:
        snd = [pea_impact_snd, pea_impact2_snd];
        sprite=pea_spr
        broke=peabroke_spr
        particles=[peaparticle_spr]
        
        trail_haspar = false;
        col_haspar = false;
        dmg = 10;
    break
    
    case 2:
        snd = [fireimpact_snd];
        broke=firehit_spr
        particles=[fireparticle_spr]
        
        trail_haspar = true;
        col_haspar = true;
        dmg = 10
    break
}

