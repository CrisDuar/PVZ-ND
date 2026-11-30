/// @description drop(x, y, sprite_index, image_index, sfx?, image_blend, point, depth)
/// @param x
/// @param  y
/// @param  sprite_index
/// @param  image_index
/// @param  sfx?
/// @param  image_blend
/// @param  point
/// @param  depth
function drop(xx, yy, sprite, image, sfx, blend, p, _depth, xscale = 1) {

	var ret_obj = instance_create(xx,yy,popdrop_obj)

	with(ret_obj){
	    if sfx audio_play_sound(pophead_snd,1,false);
	    image_blend = blend
	    image_index = image
	    sprite_index = sprite
	    point = p
	    depth = _depth
        image_xscale = xscale
	}

	return ret_obj;



}
