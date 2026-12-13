event_inherited();

//Subir y bajar
if up<360 up+=hspd else up=0
yy = 15*sin(degtorad(up))

var _index = floor(image_index);

spd = cotton_spd_list[_index];
dmg = cotton_dmg_list[_index];