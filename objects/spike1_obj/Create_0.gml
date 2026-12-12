event_inherited();
spr = spike_spr
mask = spike_spr

rule_outside=true
rule_homing = true; 
homing_target = undefined;
n = 1;

spd=5
spd_max=5

broke=-1
particles = [];

if (instance_exists(gravedetect_obj)) homing_target=instance_nearest(x,y,gravedetect_obj)
if (instance_exists(eatfather_obj)) homing_target=instance_nearest(x,y,eatfather_obj)

if (instance_exists(obj) and control_obj.multijugador){
    if obj.object_index==zombiediana_obj and instance_exists(gravedetect_obj){
        obj=instance_nearest(x,y,gravedetect_obj)
    }
}

//Effect (freezing, poisoning, etc)
zombie_apply_effect = function(_id){
    
    with(_id){
        
        if (object_index == z_balloon_obj){
            vida = 0;
        }
    }
}



