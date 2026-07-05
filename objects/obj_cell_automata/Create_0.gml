w = 64
h = 64
sqr_l = 16
sqr_padding = 2
var _spawn_rate = 0.25
var _create_limit = 5
var _destroy_limit = 3
mymap = new cell_automata(w,h,_spawn_rate,_create_limit,_destroy_limit)
mymap.iterate(10)