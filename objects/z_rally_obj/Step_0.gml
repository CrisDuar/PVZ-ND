if vida <= 0 or global.nivelterminado=true{
    
    drop(x-62*image_xscale,y-67+30*water, bandera_spr, 1, pophead_snd, image_blend, y, depth - 10, image_xscale)
}

event_inherited();
if vida>30{if comiendo=false{sprite_index=rallywalk1_spr}else{sprite_index=rallyeat1_spr}}
if vida<=30{if comiendo=false{sprite_index=rallywalk2_spr}else{sprite_index=rallyeat2_spr}}

