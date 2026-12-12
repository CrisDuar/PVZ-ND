// Inherit the parent event
event_inherited();

_angle += 5;
_xscale = scl;
_yscale = scl;

if scl<1.5{
    scl+=0.1
}else{
    desapareciendo=true
}

if (desapareciendo){
    scl-=(num/2)
    image_alpha-=num
    
    if num<0.2 num+=0.01
        
    if (image_alpha <= 0){
        instance_destroy();
    }
}