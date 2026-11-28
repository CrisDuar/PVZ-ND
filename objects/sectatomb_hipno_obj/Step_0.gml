event_inherited();

//Recuperar el target
if !instance_exists(obj){
    
    instance_destroy();
} else{
    
    if (obj == origin || obj.hipno == true || obj.canhipno == false){
        
        obj = instance_nth_nearest(x,y,eatfather_obj, tries);
        x1 = x
        y1 = y
        t=0
        tries++;
        
        if (tries > instance_number(eatfather_obj)) instance_destroy();
    }
}
direction = point_direction(x,y,x3,y3)

