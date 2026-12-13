event_inherited();
spr=electro_spr
msk=electro_spr

dmg = 25;
dmg_type = 2;

hit = ds_list_create();
spd=15
spd_max=15

rule_dist_limit = true;
dist = 200;

image_speed=0.32

on_collision = function(){
    
    var _am = irandom_range(2, 4);
    
    repeat(_am){
        part_particles_create(control_obj.part, x, y-irandom(60), control_obj.p19, 2)
    }
}