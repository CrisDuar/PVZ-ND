event_inherited();
_angle -= 10;

//logro
if (ds_exists(hit, ds_type_list)){
    if (ds_list_size(hit) >= 5){
        with(logros_obj){strike = true}
    }
}

