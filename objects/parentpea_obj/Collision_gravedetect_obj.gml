var _check = (hit_zom != -1);
var _ev = -1;
var _num_z = 0;

if (_check){
	_ev = ds_list_find_index(hit_zom, other.id);
	_num_z = ds_list_size(hit_zom);
}

if (bounce && bounce_t > 0) exit;

if (_ev == -1){
	
	if (_check) {
		ds_list_add(hit_zom, other.id)
		_num_z++;
    }
	
	#region Grave collision
	
	var _dmg = dmg_zom;
    
    if (dmg_nerf){
        
        if (other.nerf_damage) _dmg = dmg_zom_reduced;
    }
    
	if (bounce) do_bounce();
	on_collision();
	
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
	
	if (!pierce_grave && !bounce) _num_z = maxhit_zom;
	
	collide(_num_z);
}