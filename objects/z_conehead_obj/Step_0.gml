event_inherited();

if vida<=300{if comiendo=false{sprite_index=cono1_spr}else{sprite_index=conoeat1_spr}}
if vida<=200{if comiendo=false{sprite_index=cono2_spr}else{sprite_index=conoeat2_spr}}
if vida<=150{if comiendo=false{sprite_index=cono3_spr}else{sprite_index=conoeat3_spr}}
if vida<=100{if comiendo=false{sprite_index=zombie1_spr}else{sprite_index=zombieeat_spr}}
if vida<=30{if comiendo=false{sprite_index=zombie1sinmano_spr}else{sprite_index=zombieatsinbrazo_spr}}

if (vida<=100 or global.nivelterminado=true)
and soltarproteccion=false{
    maxhp = 100
    soltarproteccion=true
    
    drop(x-25*image_xscale,y-92+30*water, zombiebox_spr, 0, cono_spr, image_blend, y, depth - 10, image_xscale)
}

