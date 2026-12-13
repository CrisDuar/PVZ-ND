if (team == 0){
    
    if (other.hipno) exit;
    
}else if (team == 1){
    
    if (other.hipno == false) exit;
}

if (other.ignore) exit;
    
if (other.canfly && rule_ground) exit;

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
	
	#region Zombie collision
	
	var _is_shield = false;
	var _dmg = dmg;
    
    if (dmg_nerf){
        
        if (other.nerf_damage) _dmg = dmg_reduced;
    }
    
    _dmg *= dmg_multiplier;
	
	with(other){
		
		zombie_sunbean(sunmode, _dmg);
		image_alpha = 0.5;
		
        if (blocks_pierce) _is_shield = true
		
		if (other.pierce_door){
			
			puertavida -= _dmg;
			vida -= _dmg;
			other.zombie_apply_effect(id);
			
		}else{
			if (puertavida > 0) _is_shield = true;	
			
			if (puertavida > 0 and other.x < x){
	    
			    puertavida -= _dmg;
				_is_shield = true;
			}else{
		
			    vida -= _dmg;
				other.zombie_apply_effect(id);
			}
		}
		
		if soltarproteccion=false audio_play_sound(choose(hurtsnd,hurt2snd),1,false);
            
        
        if (vida <= 0){
            
            switch (other.dmg_type) {
            	
                case 1: // Fire dmg
                    zombie_explode()
                    part_particles_create(control_obj.part, random_range(bbox_left, bbox_right), random_range(bbox_bottom, bbox_top), control_obj.p4, 10)
                    
                    break;
                
                case 2: // Electric
                    zombie_explode()
                    audio_sound_pitch(audio_play_sound(electricded_snd,1,false), random_range(0.8,1.2))
                    instance_create(x,y-60+30*water,destroygrave_obj)
                    repeat(15){part_particles_create(control_obj.part, x, y-irandom(60), control_obj.p19, 2)} 
                    
                    break;
            }
        }
	}
	if (_is_shield and pierce_obst == false and bounce == false) _num_z = maxhit;
	
	#endregion
    
    collide(_num_z);
}