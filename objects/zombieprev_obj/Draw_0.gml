var _blend = c_white;
var _lph = 1;

if (control_obj.gameplay_modifier[4]) _blend = c_orange;
    
if (control_obj.gameplay_modifier[brain_busters.INVISIGHOUL]) _lph = 0.5;

draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle, _blend, image_alpha * _lph)
