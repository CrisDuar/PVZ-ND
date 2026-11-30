event_inherited();


if (vida > 200){
    
    if (comiendo) sprite_index=conoeat1_spr else sprite_index=cono1_spr;

}else if (vida > 150){
    
    if (comiendo) sprite_index=conoeat2_spr else sprite_index=cono2_spr;
    
}else if (vida > 100){
    
    if (comiendo) sprite_index=conoeat3_spr else sprite_index=cono3_spr;
    
}else if (vida > hand_hp){
    
    if (comiendo) sprite_index=zombieeat_spr else sprite_index=zombie1_spr;
}else{
    
    if (comiendo) sprite_index=zombieatsinbrazo_spr else sprite_index=zombie1sinmano_spr;
}

if (vida<=100 or global.nivelterminado=true) and soltarproteccion=false{
    maxhp = 100
    soltarproteccion=true
    
    drop(x-25*image_xscale,y-92+30*water, cono_spr, 0, pophead_snd, image_blend, y, depth - 10, image_xscale)
}

