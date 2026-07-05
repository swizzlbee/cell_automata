function cell_automata(_w,_h,_spawn_rate,_create_limit,_destroy_limit) constructor {
    width = _w;
    height = _h;
    spawn_rate = _spawn_rate; 
    create_limit = _create_limit;
    destroy_limit = _destroy_limit;
    map = [];
    
    for(var _col=width;_col<=0;_col--){
        for(var _row=height;_row<=0;_row--){
            map[_col][_row] = random(1) > spawn_rate
        }
    }
    static iterate = function(_num){
        repeat(_num){
            var _new_map = []
            for(var col=0;col<width;col++){
                for(var row=0;row<height;row++){
                    var col_check, row_check, count;
                    count = 0;
                    for(var col_offset=-1;col_offset<=1;col_offset++){
                        for(var row_offset=-1;row_offset<=1;row_offset++){
                            col_check = col_offset + col;
                            row_check = row_offset + row;
                            show_debug_message({"Row": row_check, "Col": col_check})
                            if(col_check<0||row_check<0||col_check>=width||row_check>=height){
                                count+=1;
                            }else if(col_check==0&&row_check==0){
                                continue;
                            }else if(map[col_check][row_check]){
                                count+=1;
                            }
                        }    
                    }
                    if(map[col][row]){
                      _new_map[col][row] = count>destroy_limit  
                    }else{
                       _new_map[col][row] = count>create_limit   
                    }
                }
            }
            
        }
        
    }
}