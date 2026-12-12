depth=-y-10;
image_index=random_range(0,image_number-1)

nerf_damage = false;

speed_factor = 1
surf=-1

vida = 100
puertavida=0

maxhp_door=0
maxhp = 100
hand_hp = 30;

name_esp="Zombi"
name_eng="Zombie"

alarm[4]=60*random_range(5,30)

horde_state=true//Aporta a la horda o no
horde_id=-1

water=false
y_wtr = 0
yy=0
shake=0
jumpwater=1

//Time where, if the zombie dies, spawns a mini morpho
morpho_t = 0
//Can become a morpho?
morpho_a = true

hipno=false
hipno_perma = false;
hipno_time = 0;

// Can plants detect this zombie?
ignore = false

damage=0
motivated=false
kelp=false
// Can the zombie drop money?
money=true
bite=false

garlic_yy=get_closest_row(y)
garlic_switch = false;
lph_mod = 1

gameover=false
dogameover=false
gameover_destroy = false
gameover_eat = false;

velocidaddeimagen=0.18
walkspeed=-0.25
imagespeed1=0.18//eat
imagespeed2=-walkspeed//walk

comiendo=false
soltarbrazo=false
soltarproteccion=false
caneat=true
eat_dmg = 15

hurtsnd = nada_snd
hurt2snd = nada_snd

//blover & cotton
peso=0

//CONGELADO
c_frost=make_colour_rgb(137,217,255)
congelado=false
timecongelado=0
stop=false
timestop=0
frozenstop=0
dropice=false

//goop time
canpoison=true
gooptime=0
goopdmg=30
goopstun = 0

//electrificado
electro=false
electroimg=0

// Burned
fire = false;
firetime = 0
firefreq_time = 0;
firefreq = 15
firedmg = 5;
canfire = true;

// Dying animation
headspr=0
headx = -25
heady = -92
bodyspr=zombieded_spr
handspr=0
handx = 0
handy = -30
waitsprite=choose(zombiequieto_spr,zombiequieto2_spr)

//Properties
eatgarlic=true
canmotivation = true;
canspeed=true
tradie=true
canhand=true
canfreeze=true
canwater=true
canwateranim=true
canhipno = true;
canfly = false;

// Can be pushed by the wind?
canwind = true;
// Is being pushed by the wind?
pushed = false;

isdoor=false

// Destroys piercing projectiles
blocks_pierce = false;

xmod = 1
dpth = 10;

sunmode = 0;
sun_t = 0;
sun_tm = 60;

init = false;

//When killed by an explosion
do_explode = false
explo_resistant = false
explo_dmg = 500

explo_spr = zombiequemado_spr;
explo_nohand_spr = zombiequemado2_spr;

zombie_init = function (){
    // Do something
}

zombie_explode = function(){
    
    if (explo_resistant and vida - explo_dmg > 0){
        
        vida -= explo_dmg;
        zombie_sunbean(sunmode, explo_dmg)
        exit;
    }
    
    var _spr = explo_spr;
    
    if (soltarbrazo) _spr = explo_nohand_spr
    
    with(instance_create(x,y,quemado_obj)){
        sprite_index = _spr;
        depth = other.depth;
        image_xscale = other.image_xscale
        water=other.water
    }
    
    zombie_sunbean(sunmode, vida + puertavida)
    
    zombiedrop(false);
    do_explode = true;
    vida = 0
}

zombie_freeze = function (_frozen_time = 10, _stop_time = 15, _dmg = 10){
    if (frozenstop<60*_frozen_time) frozenstop = 60*_frozen_time;
        
    if (timecongelado<60*_stop_time)timecongelado=60*_stop_time;
        
    if control_obj.invisible==false image_alpha=0.5
    vida -= _dmg
    
    zombie_sunbean(sunmode, _dmg)
}

zombie_burn = function (_time){
    
    if (firetime < 60 * _time) firetime = 60 * _time;
}

zombie_dead = function (){
        
    with(instance_create(x,y,zombieded_obj)){
        water=other.water
        image_blend=other.image_blend;
        sprite_index=other.bodyspr
        depth=other.depth-10
        image_xscale = other.image_xscale
        image_alpha = other.lph_mod;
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

zombie_pierce_dmg = function (_dmg){
    
    image_alpha = 0.5;
    vida -= _dmg;
    zombie_sunbean(sunmode, _dmg)
}


//Sunny zombies challenge
if (control_obj.gameplay_modifier[3]) sunmode = 1;

if object_index!=z_ghost_obj{
    if (point_in_rectangle(x,y,305,284,1100,423) and __background_get( e__BG.Index, 0 )=poolday_bg)
    or (collision_rectangle(x-40,y-10,x-10,y+30,charco_obj,false,false)){
        y_wtr=30
    }else{
        y_wtr=0
    }
}

