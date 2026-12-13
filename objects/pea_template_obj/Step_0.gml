event_inherited();

type = clamp(type, 0, 2)
dmg = pea_basedmg[type];
sprite = pea_sprites[type];

switch(type){
    case 0:
        snd = [pea_impact_snd, pea_impact2_snd];
        broke=icepeabroke_spr
        particles = [snpeaparticle_spr,snpeaparticle2_spr,snpeaparticle3_spr]
        
        trail_haspar = false;
        col_haspar = false;
        dmg_type = 0;
    break
    
    case 1:
        snd = [pea_impact_snd, pea_impact2_snd];
        broke=peabroke_spr
        particles=[peaparticle_spr]
        
        trail_haspar = false;
        col_haspar = false;
        dmg_type = 0;
    break
    
    case 2:
        snd = [fireimpact_snd];
        broke=firehit_spr
        particles=[fireparticle_spr]
        
        trail_haspar = true;
        col_haspar = true;
        dmg_type = 1;
    break
}