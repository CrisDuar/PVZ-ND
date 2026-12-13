event_inherited();
spd=15 
spd_max=15
spr = powerpea_spr

// Snow pea, Common pea, Fire pea
pea_basedmg = [15, 40, 80];
pea_sprites = [icepea2_spr, powerpea_spr, lavapea_spr];
pea_dist = 50;

hit = ds_list_create();
maxhit = 1;

update_maxhit = false;

pea_stun = 0.25;
pea_froze = 8;
pea_burn = 2;