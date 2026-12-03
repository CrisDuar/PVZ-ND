if (team == 0) exit;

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
	
	#region Plant collision
	
	var _dmg = dmg * dmg_multiplier;
	
	with(other){
        
		image_alpha = 0.5;
        vida -= _dmg
        
        show_debug_message($"vida: {vida}, dmg:{_dmg}")
		other.plant_apply_effect(id);
	}

	#endregion
    
    collide(_num_z);
}