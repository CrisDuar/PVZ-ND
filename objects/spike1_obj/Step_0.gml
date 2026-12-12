event_inherited();

if (!instance_exists(homing_target)) rule_homing = false else rule_homing = true;

// Look for another target
if (object_is_ancestor(homing_target.object_index, eatfather_obj)){
    
    if (homing_target.ignore){
        n++
        homing_target = instance_nth_nearest(x,y,eatfather_obj,n);
    }
    
}

