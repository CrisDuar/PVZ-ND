// Inherit the parent event
event_inherited();

if (type == 0){
    
    if (!update_maxhit){
        
        update_maxhit = true;
        maxhit = ds_list_size(hit) + 4;
    }
}else{
    
    update_maxhit = false;
}

