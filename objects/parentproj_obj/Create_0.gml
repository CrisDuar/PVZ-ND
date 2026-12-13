// Collision VFX

broke=peabroke_spr
particles = [peaparticle_spr]

snd = [pea_impact_snd, pea_impact2_snd];
snd_pitch_low = 0.8;
snd_pitch_high = 1.2;

drop_on_collision = false;

// Particles

trail_haspar = false;
trail_partsys = control_obj.part;
trail_part = control_obj.p20;
trail_am = 1;
trail_freq = 1;
trail_t = 0;

col_haspar = false;
col_partsys = control_obj.part;
col_part = control_obj.p20;
col_am = 4;

// Visuals

shadow_h = 50;  //Shadow height
yy=0            //Vertical offset
msk=proj_spr    //Mask
spr=pea_spr     //sprite
_xscale=1       //image_xscale
_yscale=1       //image_yscale
_angle=0        //image_angle
color=c_white   //image_blend

//Speed
spd = 9
spd_max=9
spd_min=0
acc = 0.5;
frct = 0.5;

direction = 0;

// Ruleset

rule_point_dir = false; // The sprite has the same angle as the direction?
rule_outside=false      // Can it go outside the room bounds?
rule_speed=true         // Applies the common speed?
tw_obj=noone            // Torchwood ID
rule_dist_limit = false // Self destroys after travel a certain distance
dist = 0;               // Distance limit
init_x = x;
init_y = y;
rule_homing = false;    // Is a homing projectile?
homing_target = undefined;
rule_ground = false;    // It is a ground projectile?

// Damage
dmg = 10;
dmg_multiplier = 1;
dmg_reduced = 5;
dmg_nerf = false
dmg_type = 0;

/* DMG TYPES:
 * 0: Normal
 * 1: Fire
 * 2: Electric
 */

// Multiple hit projectiles
hit = -1; //ds_list_create()
maxhit = 0;

//Bounce
bounce = false;
bounce_angle = 45
bounce_t = 0
bounce_tm = 45
bounce_mode = 0;

do_bounce = function(){
	if (bounce_t == 0){
		if (bounce_mode == 0){
			
			var _low_angle = 360 - bounce_angle;
			
			switch(direction){
                
		        case (_low_angle):
		            direction = bounce_angle
		        break
                
		        case bounce_angle:
		            direction = _low_angle;
		        break
				
				default:
					direction = choose(bounce_angle, _low_angle)
		    }
		}else if (bounce_mode == 1){
			
			direction += bounce_angle;
		}else if (bounce_mode == 2){
			
			direction = 180 - bounce_angle;
		}
	}else{
		bounce_t = bounce_tm;	
	}
}

// THESE ONLY APPLIES TO ZOMBIES.

// Piercing projectiles
pierce_obst = false;	//If it get destroyed with obstacles or shields or can pierce them
pierce_door = false;	//If the projectile can pass through a door and damage the zombie
pierce_grave = false;   //The projectile can pass through gravestones

// Functions

collide = function (_num){
    
    // Create particles
    if (col_haspar and global.videoq > 0){
		part_particles_create(col_partsys, x, y, col_part, 4);
		
		if (array_length(particles) > 0){
		    repeat(4){
		        with(instance_create_depth(x,y+yy, -y - yy,peaparticle_obj)){
                    sprite_index = other.particles[irandom_range(0, array_length(other.particles) - 1)];
                }
		    }
		}
	}
    
	var _snd = audio_play_sound(snd[irandom_range(0, array_length(snd) - 1)], 1, false)
    audio_sound_pitch(_snd, random_range(snd_pitch_low, snd_pitch_high));
    
    // Bounce
    if (bounce) do_bounce();
	on_collision();
    
    if (_num >= maxhit){
		
		if broke != -1{
		    with(instance_create(x,y+yy,globalbroke_obj)){sprite_index=other.broke}
		}
        
        if (drop_on_collision){
            drop(x,y,sprite_index,image_index,false,color,y+60,depth)
        }
		
		instance_destroy();
	}
    
}

// On collision do this (Explosions, for example)
on_collision = function(){}

// @description Apply an status effect (freezing, poisoning, etc).
zombie_apply_effect = function(_id) {};
plant_apply_effect = function(_id) {};

// Team
// 0: plants
// 1: zombies
team = 0;


mask_index = msk

get_sunk = function(){
	create_dirt(true)
	instance_destroy()	
}