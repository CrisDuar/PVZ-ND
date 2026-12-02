// Inherit the parent event
event_inherited();

if (!init){
    // Create grave spawners.
    control_obj.graves = 2; 
    control_obj.maxgraves = 5;
    
    if (global.battle_diff == 1){
        
        control_obj.graves = 3; 
        control_obj.maxgraves = 10;
        
        
    }else if (global.battle_diff == 2){
        
        control_obj.graves = 5; 
        control_obj.maxgraves = 15;
    }

    var _graves = global.tile_objects[tileobj_id.GRAVESTONE_SPAWNER];
    
    for (var i = 0; i < array_length(rows_arr); i++){
        
        for (var j = 6; j < 9; j++){
            
            var _inst = create_object(j, i, _graves.xx, _graves.yy, _graves.object, 0);
            
            with(_inst){
                
                type = 0
            }
        }
    }
    
    init = true;
}
