for(var width=0;width<w;width++){
    for(var height=0;height<h;height++){
        var _x1 = width*(sqr_l+sqr_padding)
        var _x2 = _x1 + sqr_l
        var _y1 = height*(sqr_l+sqr_padding)
        var _y2 = _y1+ sqr_l 
        if(mymap[width][height]){
            draw_set_colour(c_black)
        }else{
            draw_set_colour(c_white)
        }
        draw_rectangle(_x1,_y1,_x2,_y2,false)
    }    
}