event_inherited();
image_speed=0
spr=cotton_spr
cotton_dmg_list = [5, 10, 20];
cotton_spd_list = [10, 8, 5]
cotton_knockback_list = [20, 20, 40];
up=0
particles = [];
broke = -1;

snd = [cotton_snd];

if (sprite_index == cotton2_spr) {
    snd = [cottonsheep_snd]
    snd_pitch_high = 1.5;
    snd_pitch_low = 1;
}

zombie_apply_effect = function (id){
    
    var _index = floor(image_index);
    var _dmg = cotton_knockback_list[_index];
    
    with(id){
        cotton_dmg(_dmg)
    }
}

on_collision = function (){
    
    var _push_zombies = function (_dmg, _x1, _y1, _x2, _y2){
        var _zombies = ds_list_create();
        var _z = collision_rectangle_list(_x1, _y1, _x2, _y2, eatfather_obj, false, false, _zombies, false);
        
        for (var i = 0; i < _z; i++) {
            
            with(_zombies[| i]){
                
                if (hipno || ignore) continue;
                
                cotton_dmg(_dmg);
            }
        }
        
        ds_list_destroy(_zombies);
    }
    
    switch(image_index){
        default:
            part_particles_create(control_obj.part, x, y, control_obj.p12, 1);
        break
    
        case 1:
            part_particles_create(control_obj.part, x, y+random_range(-10,10), control_obj.p12, 1)
            part_particles_create(control_obj.part, x+83, y+random_range(-10,10), control_obj.p12, 1)
            part_particles_create(control_obj.part, x+166, y+random_range(-10,10), control_obj.p12, 1)
            
            _push_zombies(20, x, y-30, x+166, y+30)
        break
    
        case 2:
            part_particles_create(control_obj.part, x, y, control_obj.p16, 1)
            
            _push_zombies(20, x-100, y-130, x+100, y+120);
        break
    }
    
}