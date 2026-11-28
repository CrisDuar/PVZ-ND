event_inherited();

if vida<=600{if comiendo=false{sprite_index=cubo1_spr}else{sprite_index=cuboeat1_spr}}
if vida<=400{if comiendo=false{sprite_index=cubo2_spr}else{sprite_index=cuboeat2_spr}}
if vida<=240{if comiendo=false{sprite_index=cubo3_spr}else{sprite_index=cuboeat3_spr}}
if vida<=100{if comiendo=false{sprite_index=cubo4_spr}else{sprite_index=cuboeat4_spr}}
if vida<=30{if comiendo=false{sprite_index=cubo5_spr}else{sprite_index=cuboeat5_spr}}

if (vida<=100 or global.nivelterminado=true)
and soltarproteccion=false{
    maxhp = 100
    soltarproteccion=true
    
    drop(x-25*image_xscale,y-92+30*water, cubo_spr, 0, pophead_snd, image_blend, y, depth - 10, image_xscale)
}

