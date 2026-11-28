image_index=irandom_range(0,image_number)
//mod
xmod = 1

//battles
dmg = 0
//sine movement
yy=0
up=0
shake=0
lph_mod = 1

//Endangered plants
in_danger=false
lph_dngr = 1

//costumes
disfraz=0

plant_cost=0
tilexx=0
tileyy=0

vida=100
maxhp=vida
vidaDif = vida;
img=0.16

water=false
candrown=true

canpoison=true
poison=false
poisontime=0
particle=0

sleep=false
cancoffee=false

canhit = true//Para saber si puede ser detectado por los zombis que disparan

c_frost=make_colour_rgb(137,217,255)
freeze=false
timefreeze=0

wall=false
wallbroken=false
wall_id=-1

tile_plant=0
aquatic=0
shovel=true
costume_img = -1
obj_danger = noone

overlay = 0//cuando se aplasta
overlay_cos = 0//cuando se aplasta
burned_sprite = noone//cuando se aplasta
//aquatic: 0 ground and lilypad; 1 aquatic; 2 both (can be on lilypad); 3 only ground; 4 both (cannot be on lilypad), 5 for pumpkin (other plants and lilypads, but not pumpkins);

inmo = false

if (global.nivelterminado == false){
    logros_obj.healthy_garden_start = true;
}

init = false;

plant_explode = function (){
    if (inmo == false){
        with(instance_create_depth(x,y, depth,burnedplant_obj)){
            
            if (other.burned_sprite == noone){
                sprite_index=other.sprite_index
            }else{
                sprite_index=other.burned_sprite
            }
            image_index=other.image_index
            depth=other.depth;
        }
        
        vida=0
    }
}

plant_burned = function (_molotov = false){
    
    if (_molotov and in_danger){
        
        audio_play_sound(escudo_snd, 1, false)
        exit;
    }

    with(instance_nearest(x,y,pastoinv_obj)){
        instance_create(x,y+30-offset,fuego_obj)
        instance_create(x,y-offset,destroygrave_obj)
    }
    
    vida = 0;
}