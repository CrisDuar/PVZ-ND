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
	
	#region Bush collision
	
    other.move = 30
    other.part_t = 1
    
	if (!pierce_obst && !bounce) _num_z = maxhit;
	
	#endregion
    
    collide(_num_z);
}



