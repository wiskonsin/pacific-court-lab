extends SceneTree
func _initialize():
 var lab=load("res://tiro.tscn").instantiate()
 root.add_child(lab)
 lab.set_process(false)
 assert(lab.points_at(0)==3)
 assert(lab.points_at(1)==2)
 var key=InputEventKey.new()
 key.keycode=KEY_SPACE
 key.pressed=true
 lab._input(key)
 lab._process(.82)
 key.pressed=false
 lab._input(key)
 lab._process(.9)
 assert(lab.score==3)
 key.keycode=KEY_P
 key.pressed=true
 lab._input(key)
 assert(lab.handler==1)
 key.keycode=KEY_SPACE
 lab._input(key)
 lab._process(.1)
 key.pressed=false
 lab._input(key)
 lab._process(.9)
 assert(lab.score==3 and lab.result=="FALLO")
 print("OK triple, pase, tiro de dos y fallo")
 quit()
