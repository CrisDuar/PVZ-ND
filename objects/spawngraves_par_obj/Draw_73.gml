draw_set_font(f3_fnt)
draw_set_halign(fa_center)

draw_text(x,y-100, "t: " + string(floor(time/60)))
draw_text(x,y-120, "mT: " + string(floor(maxtime/60)))
draw_text(x,y-140, "gH: " + string(horde) + "/" + string(zombispawn_obj.h))
draw_text(x,y-160, "cN: " + string(can_necro))
draw_text(x,y-180, "Dg: " + string(distance_to_object(gravedetect_obj)))

