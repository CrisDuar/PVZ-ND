if (!global.gameover and !hipno){
    if control_obj.invisible==false image_alpha=0.5
    money=false
    vida -= 10000
    instance_create_depth(x,y-60, depth - 50,destroygrave_obj)
}

