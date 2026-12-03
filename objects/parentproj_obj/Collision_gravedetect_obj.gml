if (team == 1) exit;

if (bounce && bounce_t > 0) exit;

var _check = (hit != -1);
var _ev = -1;
var _num_z = 0;

if (_check){
	_ev = ds_list_find_index(hit, other.id);
	_num_z = ds_list_size(hit);
}

if (_ev == -1){
	
	if (_check) {
		ds_list_add(hit, other.id)
		_num_z++;
    }
	
	#region Grave collision
	
	var _dmg = dmg * dmg_multiplier;
    
    if (dmg_nerf){
        
        if (other.nerf_damage) _dmg = dmg_reduced;
    }
	
	with(other){
		
		if (drop_part and global.videoq > 0){
		    repeat(3){
		        with(instance_create(x,y-48,nutparticle_obj)){
		            sprite_index=zomgravepart_spr
		        }
		    }
		}
		image_alpha=0.5
		vida -= _dmg
	}
	
	if (!pierce_grave && !bounce) _num_z = maxhit;
	
	collide(_num_z);
}