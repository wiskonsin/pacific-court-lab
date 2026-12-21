extends Node2D

# Laboratorio de tiro · Pacific Court
const PAINT=Vector2(72./94.,40./50.)
const S=24.
const ROW=6.5
const R=41.75*PAINT.x
var zoom=1.
var focus=20.
var p=[Vector2(12,0),Vector2(20,12),Vector2(17,0),Vector2(25,12)]
var names=["Bubba","Brisa","Faro","Duna"]
var handler=0
var green_locked=-1.
var release_at=0.
var timer=0.
var windup=1.
var charging=false
var flight=-1.
var score=0
var result=""

# Funciones del proyecto. La demo simplifica el alcance y la reacción.
func depth(z):return 1.+z*.004
func project(v):
 return Vector2(640+(v.x-focus)*S*depth(v.y)*zoom,478+v.y*ROW*zoom)
func hoop(side):return project(Vector2(side*R,0))-Vector2(0,10*S*zoom)
func side_of(i):return 1 if i<2 else -1
func basket(i):return Vector2(side_of(i)*R,0)
func mate(i):return i^1
func points_at(i):
 var line=(p[i]-basket(i))/PAINT
 return 3 if line.length()>=23.75 or abs(line.y)>=22. else 2
func green_width():
 if green_locked>=0.:return green_locked
 var distance=p[handler].distance_to(basket(handler))
 var range_factor=1.-smoothstep(14.,35.,distance)
 var pressure_factor=1.
 for i in [2,3]:
  var offset=p[i]-p[handler]
  var contest=(1.-smoothstep(2.,8.,offset.length()))*smoothstep(-4.,.5,offset.x)
  pressure_factor=minf(pressure_factor,1.-contest*.82)
 var width=.30*range_factor*pressure_factor
 return width if width>=.025 else 0.
func lock_release():
 green_locked=green_width()
 release_at=clampf(timer/windup,0.,1.)
func in_green():
 var width=green_width()
 return width>0. and absf(release_at-.82)<=width*.5+.000001

func _input(e):
 if not e is InputEventKey or e.echo or flight>=0:return
 if e.keycode==KEY_P and e.pressed and not charging:
  handler=mate(handler)
 if e.keycode==KEY_SPACE:
  if e.pressed:
   timer=0.
   charging=true
   result=""
  elif charging:
   lock_release()
   charging=false
   flight=0.

func _process(dt):
 if flight>=0:
  flight+=dt/.8
  if flight>=1:
   result="FALLO"
   if in_green():
    score+=points_at(handler)
    result="+"+str(points_at(handler))
   green_locked=-1.
   flight=-1.
   timer=0.
 elif charging:
  timer=minf(timer+dt,windup)
 else:
  var dir=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
  p[handler]=(p[handler]+dir*dt*14).clamp(Vector2(2,-17),Vector2(32,18))
 queue_redraw()

func label_at(s,x,y,size,color=Color.WHITE):
 draw_string(ThemeDB.fallback_font,Vector2(x,y),s,HORIZONTAL_ALIGNMENT_LEFT,-1,size,color)

func _draw():
 var gold=Color("ffcf39")
 draw_rect(Rect2(0,0,1280,720),Color("101025"))
 label_at("PACIFIC COURT    /    LAB DE TIRO",55,62,32,gold)
 label_at("PUNTOS   "+str(score),990,62,32)
 label_at("Flechas   Mover       P   Pasar       Espacio   Mantén y suelta en verde",55,111,23)
 draw_colored_polygon(PackedVector2Array([project(Vector2(0,-20)),project(Vector2(36,-20)),project(Vector2(36,20)),project(Vector2(0,20))]),Color("243e59"))
 var arc=PackedVector2Array()
 for i in range(121):
  var y=-22.+44.*i/120.
  arc.append(project(basket(0)+Vector2(-sqrt(23.75**2-y*y),y)*PAINT))
 for sign_x in [-1,1]:
  var tip=arc[0] if sign_x<0 else arc[-1]
  draw_line(tip,project(Vector2(36,sign_x*22*PAINT.y)),Color.WHITE,2)
 draw_polyline(arc,Color.WHITE,2,true)
 var rim=hoop(1)
 draw_line(rim+Vector2(35,0),rim+Vector2(35,240),Color("799ab8"),6)
 draw_line(rim-Vector2(35,0),rim+Vector2(35,0),Color.CORAL,9)
 for i in range(4):
  var loc=project(p[i])
  draw_circle(loc,24,gold if i<2 else Color("ea776f"))
  if i==handler:draw_circle(loc,31,Color.WHITE,false,3)
  label_at(names[i],loc.x-24,loc.y+60,19)
 var ball=project(p[handler])+Vector2(22,-30)
 if flight>=0:
  var q=flight
  var target=rim if in_green() else rim-Vector2(90,0)
  ball=ball.lerp(target,q)-Vector2(0,4*q*(1-q)*130*zoom)
 draw_circle(ball,15,Color.ORANGE)
 draw_rect(Rect2(350,645,580,22),Color("505574"))
 draw_rect(Rect2(350+580*(.82-green_width()/2),645,580*green_width(),22),Color("49ed9e"))
 draw_rect(Rect2(347+580*timer/windup,638,6,36),Color.WHITE)
 label_at(str(points_at(handler))+" PTS",190,667,26,gold)
 label_at(result,982,667,26,gold)
