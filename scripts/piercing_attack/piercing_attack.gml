function piercing_attack(_x, _y, _dist, _dmg, _target = parentattack_obj){
    
    
    var _enemies = ds_list_create();
    var _amount = collision_line_list(_x, _y, _x + _dist, _y, _target, false, true, _enemies, false)
    
    for (var i = 0; i < _amount; i++){
        
        with(_enemies[| i]){
           
            // Zombies
            if (object_is_ancestor(object_index, eatfather_obj)){
                    
                if (hipno || ignore) continue;
                    
                zombie_pierce_dmg(_dmg);
            }else{
                
                
                image_alpha = 0.5;
                vida -= _dmg;
            }
        }
    }
}