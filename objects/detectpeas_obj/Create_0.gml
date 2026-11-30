event_inherited();
time=60*random_range(1.3,1.75)
cadencia=1
maxdistance=1115
disparando=false

dmg = 10;
imgshot = undefined;
imgidle = undefined;

detect_zombies = function (){
    
    if collision_zombie_line(x + (10*xmod), y, maxdistance, y){
        
        return true;
    }
    
    return false;
}