function get_level_id(){
    
    if (!instance_exists(zombispawn_obj)) return "_";
        
    var _lvl_id = string(zombispawn_obj.lvl_type) + "_" + string(zombispawn_obj.lvl_id);
    
    return _lvl_id;
}