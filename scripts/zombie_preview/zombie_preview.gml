/// @description zombie_preview(zombie1_obj, amount)
/// @param zombie1_obj
/// @param  amount
function zombie_preview(_zombie_id, _amount) {
    
    if (typeof(_zombie_id) != "number"){
        
        show_debug_message($"ERROR: {_zombie_id} IS NOT A NUMBER");
        exit;
    }
    
    var _key = $"z{_zombie_id}";
    
    if (ds_map_exists(global.almanac_map, _key) == false){
        
        show_debug_message($"ERROR: {_key} DOESN'T EXISTS'");
        exit;
    }
        
    var _pos = global.almanac_map[? _key];
    var spr = global.zombies_packets[_zombie_id].sprite;
    var es = global.almanac_data[# almanac_data.NAME_ES, _pos];
    var en = global.almanac_data[# almanac_data.NAME_EN, _pos];
    
    repeat(_amount){
        
        var yy = irandom_range(160,630)
        var xx = irandom_range(1168,1328+yy/3.7)+irandom(32)
        
        with(instance_create_depth(xx, yy, -yy - 10, zombieprev_obj)){
            
            sprite_index = spr;
            name_esp = es;
            name_eng = en;
        }
    }
    /*
	for (i=0; i<argument1; i++){
	    
	    if instance_exists(inst){
	        spr=inst.waitsprite
	        es=inst.name_esp
	        en=inst.name_eng
	        with(inst){
	            instance_change(zombieprev_obj,true)
	            sprite_index=spr
	            hspeed=0
	            vspeed=0
	            speed=0
	            name_esp=es
	            name_eng=en
	            x = xx
	            y = yy
	            depth = -y-10
	        }
	    }
	}

*/


}
