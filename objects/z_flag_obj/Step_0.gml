if vida <= 0 or global.nivelterminado=true{
    
    drop(x-62*image_xscale,y-67+30*water, bandera_spr, 0, pophead_snd, image_blend, y, depth - 10, image_xscale)
}

event_inherited();
if vida>30{if comiendo=false{sprite_index=abanderado_spr}else{sprite_index=abanderadoeat_spr}}
if vida<=30{if comiendo=false{sprite_index=abanderadobrazo_spr}else{sprite_index=abanderadoeatbrazo_spr}}

