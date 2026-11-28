if (!init){
    
    zombie_init();
    
    init = true;
    
    //Gameplay modifier
    
    var _prob = 50;
    
    _prob += control_obj.gameplay_modifier[9];
    _prob -= control_obj.gameplay_modifier[10];
    
    _prob += choose(-10, 10) * (control_obj.gameplay_modifier[9] && control_obj.gameplay_modifier[10]);

        
    if (_prob > 50){
        walkspeed /= 2;
        imagespeed2=-walkspeed//walk
        
        maxhp *= 2;
        vida = maxhp;
    } else if (_prob < 50){
        walkspeed *= 2;
        imagespeed2=-walkspeed//walk
        
        maxhp = floor(maxhp / 2);
        vida = maxhp;
    }
}

//GAME OVER
if (global.gameover==false){
    if x<=240{
        if control_obj.multijugador=false and room!=izombie_rm{
            audio_stop_all();
            game_over();
            
            gameover=true
            garlic_yy=zombispawn_obj.rows_arr[2]
            
        }else{
            audio_stop_all();
            audio_play_sound(prize_snd,1,false)
            instance_create(655,335,zombiswin2p_obj)
            global.nivelterminado=true
            global.zombieswin=true
        }
    }
}else{
    
    //Stop all zombies that didn't cause the game over
    if (!gameover){
        stop = true;
    }
    
    if (x<=140 and dogameover==false){

        timeline_index = game_over_tml
        timeline_position = 0;
        timeline_running = true
        
        dogameover=true
    }
    
    if (x <= 0){
        walkspeed = 0;
        x = 0;
    }
}

if (gameover){ //If the zombie caused the game over
    depth=-99999
    
    congelado = 0
    frozenstop = 0
    timecongelado = 0
    gooptime = 0
    stop = false
    timestop = 0
    
}else{ //Everyone else
    
    depth=-y-dpth;
}

if (control_obj.gameplay_modifier[14]==false){
    if (image_alpha<1) image_alpha+=0.05
}else{
    if (!gameover){
        image_alpha = 0;
        
    }else{
        
        if image_alpha<1 image_alpha+=0.05
    }
}

// Water gimmicks

if (canwater){
    water = is_zombie_on_water_tiles(water, image_xscale)
    
    if (canwateranim){
        if (water){
            if (y_wtr==29){
                create_dirt(1); 
                audio_sound_pitch(audio_play_sound(aguazom_snd,1,false),random_range(0.85,1.15))
            }
            if (y_wtr<30) y_wtr++;
        }else{
            if (y_wtr==29){
                create_dirt(1);
                audio_sound_pitch(audio_play_sound(aguazom_snd,1,false),random_range(0.85,1.15))
            }
            if (y_wtr > 0) y_wtr--;
        }
    }
}

// Colors || Image blend
image_blend = c_white

if (congelado) image_blend = multiply_colors(image_blend, c_frost);
    
if (fire) image_blend = multiply_colors(image_blend, make_colour_rgb(255, 153, 0));
    
if (hipno) image_blend = multiply_colors(image_blend, make_colour_rgb(198, 107, 198));
    
if (gooptime > 0 and canpoison) image_blend = multiply_colors(image_blend, make_colour_rgb(122, 71, 155));


//transformar si Vs
if (global.nivelterminado 
and instance_exists(zombiediana_obj)
and object_index!=zombiediana_obj
and global.zombieswin){
    with(instance_create(x,y-90,solmove_obj)){
        obj=menuzom_obj
        spr=zom_spr
        sprite_index=zom2_spr
        w=64
    }
    if (!audio_is_playing(sol_snd)){
        audio_sound_pitch(audio_play_sound(sol_snd,1,false),control_obj.sunpitch)
    }
    
    zombiedrop(false);
    instance_destroy();
}


if (global.gameover==false){
    
    //viento
    if (canwind){
        if (control_obj.wind and !check_zombie_eat(tallnut_obj)){
            
            pushed = true;
            
            if object_index==z_balloon_obj{
                x -= 0.15
            }else{
                x -= clamp(0.5-(peso/10),0,10)
            }
            
            //if object_index=beachballdrop_obj{angle += clamp(0.5-(peso/10),0,10)}
        }else{
            pushed = false;
        }
    }
    
}

// Motivation
if (instance_exists(z_rally_obj) or control_obj.gameplay_modifier[4]){
    motivated = true;
}else{
    motivated = false;
}

//velocidad
speed_factor = (1 - 0.5*congelado + 0.5*motivated + 0.25*electro + 0.75 * fire)

if (stop or (global.gameover and !gameover)){
    
    hspeed=0; 
    image_speed=0
    
}else{
    if (canspeed){
        
        if comiendo=true{
            image_speed = imagespeed1 * speed_factor
            hspeed=0
        }else{
            image_speed = imagespeed2 * speed_factor
            hspeed = walkspeed * speed_factor;
            
            if (hipno) hspeed *= -1;
        }
        
    }
}


//GARLIC - Switch between rows
if (!stop){
    if y!=garlic_yy{
        jumpwater=0;
        comiendo=false;
        x += walkspeed;
    }
    repeat(2){
        if y<garlic_yy y+=abs(sign(walkspeed));
        if y>garlic_yy y-=abs(sign(walkspeed));
    }
}

//Se asegura de que no se quede congelado ni quieto
if timestop>0{
    timestop--; 
    stop=true
}else{
    timestop=0
}

// GET BURNED
if (canfire){
    
    if (firetime > 0){
        
        if (congelado){
            timecongelado = 0;
            frozenstop = 0;
            firetime = 0;
        }
        
        fire = true;
        
        if (firefreq_time < firefreq){
            firefreq_time++;
        }else{
            
            vida -= firedmg;
            firefreq_time = 0;
            image_alpha = 0.5
            //audio_play_sound(pea_impact_snd, 1, false);
            var _fire = audio_play_sound(fire_impact_snd, 1, false)
            audio_sound_pitch(_fire, random_range(0.8, 1.2));
            
            part_particles_create(control_obj.part, random_range(bbox_left, bbox_right), random_range(bbox_bottom, bbox_top), control_obj.p4, 10)
        }
        
        // Particles
        if (global.videoq > 1) part_particles_create(control_obj.part, random_range(bbox_left, bbox_right), random_range(bbox_bottom, bbox_top), control_obj.p4, 1)
        
    }else{
        
        fire = false;
        firefreq_time = 0;
    }
    
}else{
    firefreq_time = 0;
    fire = false;
}

//CONGELARSE
if (canfreeze){
    // Slow down
    if (timecongelado > 0){
        timecongelado--; 
        congelado=true
    }
    
    // Stop in place
    if (frozenstop > 0){
        frozenstop--
        congelado=true
    }
    
    // Unfreeze
    if (frozenstop<=0 and timecongelado<=0){
        congelado=false
    }
    
    if (dropice=true and frozenstop=false){
        dropice=false
        repeat(3){
            with(instance_create(x+random_range(-5,5),y+random_range(-5,5),peaparticle_obj)){
                sprite_index=choose(snpeaparticle_spr,snpeaparticle2_spr,snpeaparticle3_spr)
            }
        }
    }
}else{
    dropice = true;
    frozenstop=0
    timecongelado=0
    congelado=false
}

//Gooping
if (gooptime>0){
    if (canpoison){
        gooptime--
        goopstun--
        
        //DAMAGE BY POISON
        
        if (goopdmg>0){
            goopdmg -= 1 + random(0.25)
        }else{
            goopdmg=30
            part_particles_create(control_obj.part, x+random_range(-3,3), y-20+random_range(-3,3), control_obj.p5, 3);
            vida-=5;
            if control_obj.invisible==false image_alpha=0.5;
            audio_play_sound(choose(pea_impact_snd,pea_impact2_snd),1,false)
        }
        
    }else{
        gooptime=0
        goopstun=0
    }

}else{
    gooptime=0
    goopstun=0
    goopdmg = 30
}

if (goopstun<=0 and timestop<=0 and frozenstop<=0){
    stop=false
}else{
    stop=true
}

//Sun bean
if (sunmode > 0){
	sun_tm = max(15, 60 - 15 * sunmode);

	if (sun_t > 0){
		sun_t--;
	}else{
		sun_t = sun_tm;
		part_particles_create(control_obj.part, random_range(bbox_left, bbox_right), random_range(bbox_bottom, bbox_top - 20), control_obj.p28, sunmode);
	}
}
//Dying

if (!gameover){
    //Morpho spawning
    if (morpho_a){
        
        if (morpho_t > 0){
        
            morpho_t--;
            if (vida <= 0) create_upgraded_puffshroom();
        }
    }
    
    if (vida <= 0 or global.nivelterminado){
        
        if (control_obj.gameplay_modifier[11]){
            part_particles_create(control_obj.part, x-random_range(-10,12), y-40, control_obj.p1, 40);
            
            create_explosion(x,y,1,3,2.6,machineexplosion_obj)
            
            zombie_explode()
        }
        
        if (tradie){
            
            if (do_explode == false){
                with(instance_create(x,y,zombieded_obj)){
                    water=other.water
                    image_blend=other.image_blend;
                    sprite_index=other.bodyspr
                    depth=other.depth-10
                    image_xscale = other.image_xscale
                }
                zombiedrop(money);
                
                if (control_obj.gameplay_modifier[1] and hipno == false){
                    with(instance_create_layer(x, y, "Instances", bowlinghead_obj)){
                        image_blend = other.image_blend;
                        
                    }
                }else{
                    drop(x + headx*image_xscale, y + heady + 30*water, zombiehead_spr, headspr, true, image_blend, y, depth-10, image_xscale)
                }
            }
            
            instance_destroy();
        }
    }
}

//SOLTAR EL BRAZO

if (vida>hand_hp) soltarbrazo=false

if (canhand and do_explode == false){
    if (vida<=hand_hp or global.nivelterminado) and soltarbrazo==false{
        soltarbrazo=true
        drop(x + handx*image_xscale, y + handy + 30*water, brazo_spr, handspr, true, image_blend, y, depth-10, image_xscale)
    }
}

if (caneat and y==garlic_yy and !stop){
    
    if (hipno){
        if check_zombie_eat(eatfather_obj){zombie_eat(eatfather_obj)}
        else if check_zombie_eat(zomgrave_obj){zombie_eat(zomgrave_obj)}
        else {comiendo=false}
    }else{
        
        if (!control_obj.gameplay_modifier[2]){
            if check_zombie_eat(garlicdrone_obj) and eatgarlic=true and water=false{zombie_eat(garlicdrone_obj)}
            else if check_zombie_eat(pumpkin_obj){zombie_eat(pumpkin_obj)}
            else if check_zombie_eat(brain_obj){zombie_eat(brain_obj)}
            else if check_zombie_eat(typeplant_obj){zombie_eat(typeplant_obj)}
            else if check_zombie_eat(gravebuster_obj){zombie_eat(gravebuster_obj)}
            else if check_zombie_eat(nenufar_obj){zombie_eat(nenufar_obj)}
            else if check_zombie_eat(eatfather_obj){zombie_eat(eatfather_obj)}
            else {comiendo=false}
        }
    }
}

if (gameover_eat) comiendo = true;

if vida>maxhp vida=maxhp

electroimg+=electro*0.16
if electroimg>5 electroimg=0
    
if (hipno){
    
    if (x > 1140) instance_destroy();
        
    if (hipno_perma == false){
        hipno_time--
        if (hipno_time <= 0){
            remove_hipno();
        }
    }
}