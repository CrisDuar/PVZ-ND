function is_zombie_on_water_tiles(_offset, _dir = 1){
    if (point_in_rectangle(x,y, 290, 300, 1075, 427) and control_obj.stage == 3)
    or (collision_rectangle(x + 20,y-10,x-20,y+30,charco_obj,false,false) and object_index!=z_zomboni_obj){
        
        return true;
    }
    
    return false;
}