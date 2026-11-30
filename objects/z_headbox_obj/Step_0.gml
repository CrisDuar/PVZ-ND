event_inherited();

if vida<=170{if comiendo=false{sprite_index=carecaja1_spr}else{sprite_index=carecajaeat1_spr}}
if vida<=130{if comiendo=false{sprite_index=carecaja2_spr}else{sprite_index=carecajaeat2_spr}}
if vida<=100{if comiendo=false{sprite_index=zombie1_spr}else{sprite_index=zombieeat_spr}}
if vida<=30{if comiendo=false{sprite_index=zombie1sinmano_spr}else{sprite_index=zombieatsinbrazo_spr}}

if (vida<=100 or global.nivelterminado=true)
and soltarproteccion=false{
    maxhp = 100
    soltarproteccion=true
    
    drop(x-25*image_xscale,y-92+30*water, zombiebox_spr, 0, pophead_snd, image_blend, y, depth - 10, image_xscale)
}

