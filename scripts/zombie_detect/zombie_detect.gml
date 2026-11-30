function collision_zombie_check(_zombies){
    
    var _result = false;
    
    for (var i = 0; i < ds_list_size(_zombies); i++){
                
        with(_zombies[| i]){
            
            if (object_is_ancestor(object_index, eatfather_obj)){
                
                if (hipno || ignore) continue;
            } 
            
            _result = true;
            break;
        }
    }
        
    return _result;
}

function collision_zombie_line(_x1, _y1, _x2, _y2){
    
    var _zombies = ds_list_create();
    var _result = false;
    collision_line_list(_x1, _y1, _x2, _y2, parentattack_obj, false, false, _zombies, false);
    
    _result = collision_zombie_check(_zombies);
    
    ds_list_destroy(_zombies)
    return _result
}

function collision_zombie_rectangle(_x1, _y1, _x2, _y2){
    
    var _zombies = ds_list_create();
    var _result = false;
    collision_rectangle_list(_x1, _y1, _x2, _y2, parentattack_obj, false, false, _zombies, false);
    
     _result = collision_zombie_check(_zombies);
    
    ds_list_destroy(_zombies)
    return _result
}

function detect_hypno_zombies(_hypno){
    
    
    var _result = false
    
    with(eatfather_obj){
        

        if (hipno == _hypno and canhipno == true){
        
            _result = true;
            break;
        }
    }
    
    return _result;
}