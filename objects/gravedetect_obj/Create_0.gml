zominventory = [z_imp_obj,z_zombie_obj,z_headbox_obj,z_conehead_obj,z_buckethead_obj]
image_speed=0
maxVida = 700;
vida = maxVida;
canspawn=true
spawned=false
melon=0
water=false

drop_part = true

useDegradeSprites = true;

spawnTimeMax = 60 * random_range(0.5, 2.5);
spawnTime = spawnTimeMax;

nerf_damage = false;

grave_explode = function (){
    vida=0
}