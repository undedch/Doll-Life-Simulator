using UnityEngine;
using System.Collections.Generic;

[DefaultExecutionOrder(150)]
public class DollHeadPat:MonoBehaviour {
 public DollLife sim;public bool ExternalPointerInput;
 public float Intensity {get;private set;}public float PatRate {get;private set;}=1.1f;
 public int PatCount {get;private set;}public float PoseAngle {get;private set;}
 public Quaternion PoseDelta {get;private set;}=Quaternion.identity;
 public bool IsActive=>Intensity>.12f;public bool IsRubbing {get;private set;}
 public int LiveSparkles=>sparkles.Count;
 class Spark {public Vector2 offset,velocity;public float age,life,size,angle;}
 readonly List<Spark> sparkles=new List<Spark>();readonly System.Random random=new System.Random(1741);
 SkinnedMeshRenderer face;int eye=-1,smile=-1;Material sparkleMaterial;
 Vector3 headCenter;Vector2 previous;bool previousValid;float filteredSpeed,travel,still,phase,lastDirection,strokeGrace;
 public Vector2 HeadPoint {get{Vector3 p=sim.view.WorldToScreenPoint(sim.motion.head.TransformPoint(headCenter));return new Vector2(p.x,Screen.height-p.y);}}
 public Vector2 HeadRadius {get{Vector3 c=sim.motion.head.TransformPoint(headCenter),p=sim.view.WorldToScreenPoint(c),x=sim.view.WorldToScreenPoint(c+sim.view.transform.right*.15f),y=sim.view.WorldToScreenPoint(c+sim.view.transform.up*.105f);return new Vector2(Mathf.Max(12,Mathf.Abs(x.x-p.x)),Mathf.Max(10,Mathf.Abs(y.y-p.y)));}}
 public void Initialize(DollLife owner){
  sim=owner;foreach(var skin in sim.model.GetComponentsInChildren<SkinnedMeshRenderer>(true))if(skin.name=="Face")face=skin;
  if(face){eye=face.sharedMesh.GetBlendShapeIndex("Eye_Close");smile=face.sharedMesh.GetBlendShapeIndex("Mouth_Smile01");var mesh=new Mesh();face.BakeMesh(mesh);Bounds b=new Bounds();bool first=true;foreach(var vertex in mesh.vertices){var world=face.transform.TransformPoint(vertex);if(first){b=new Bounds(world,Vector3.zero);first=false;}else b.Encapsulate(world);}Vector3 center=b.center-sim.doll.up*.075f;headCenter=sim.motion.head.InverseTransformPoint(center);Destroy(mesh);}
  sim.motion.patting=this;sim.motion.ConfigurePettingPose();var shader=Resources.Load<Shader>("HeadPatSparkleAdditive");if(shader)sparkleMaterial=new Material(shader);var binding=sim.model.GetComponent<DollCharacterRenderer>();if(binding)binding.patting=this;
 }
 bool HeadAvailable(Vector2 point){
  if(!sim||!sim.motion.head||sim.rps&&sim.rps.Gesturing||sim.ControlsBlocked||Input.touchCount>0||point.x<0||point.y<0||point.x>Screen.width||point.y>Screen.height)return false;
  Vector3 center=sim.motion.head.TransformPoint(headCenter);if(Vector3.Distance(sim.view.transform.position,center)>6.5f||sim.view.WorldToScreenPoint(center).z<=0)return false;
  foreach(var h in Physics.RaycastAll(sim.view.transform.position,(center-sim.view.transform.position).normalized,Vector3.Distance(sim.view.transform.position,center)-.12f,~0,QueryTriggerInteraction.Ignore))if(!h.transform.IsChildOf(sim.doll)&&!h.transform.IsChildOf(sim.player))return false;
  return true;
 }
 float nextLeg,legTravel;
 Vector2 legStart;
 bool touchingLeg;
 internal bool HitsLeg(Vector2 mouse){
  var m=sim.motion;
  if(!m.HasLegBones||sim.ControlsBlocked||sim.commands.PlayerVisible)return false;
  bool Segment(Transform knee,Transform foot){
   var cam=sim.view;
   Vector3 a=cam.WorldToScreenPoint(knee.position),b=cam.WorldToScreenPoint(foot.position);
   if(a.z<=0||b.z<=0||a.z>6.5f)return false;
   Vector2 d=b-a;
   float t=Mathf.Clamp01(Vector2.Dot(mouse-(Vector2)a,d)/Mathf.Max(1,d.sqrMagnitude));
   var world=Vector3.Lerp(knee.position,foot.position,t);
   float radius=Vector3.Distance(cam.WorldToScreenPoint(world+cam.transform.right*.055f),cam.WorldToScreenPoint(world));
   if(Vector2.Distance(mouse,(Vector2)a+t*d)>radius)return false;
   var ray=cam.ScreenPointToRay(mouse);
   foreach(var hit in Physics.RaycastAll(ray,Mathf.Max(0,Vector3.Distance(world,ray.origin)-.09f),~0,QueryTriggerInteraction.Ignore))
    if(!hit.transform.IsChildOf(sim.doll)&&!hit.transform.IsChildOf(sim.player))return false;
   return true;
  }
  return Segment(m.leftCalf,m.leftFoot)||Segment(m.rightCalf,m.rightFoot);
 }
 void LegInput(){
  Vector2 p=Input.mousePosition;
  if(Input.GetMouseButtonDown(0)){legStart=p;touchingLeg=HitsLeg(p);}
  bool tap=Input.GetMouseButtonUp(0)&&touchingLeg&&Vector2.Distance(p,legStart)<12*PortraitUI.Scale;
  if(Input.GetMouseButtonUp(0))touchingLeg=false;
  float dist=Vector2.Distance(previous,new Vector2(p.x,Screen.height-p.y));
  if(Time.unscaledTime<nextLeg||(!tap&&(Input.GetMouseButton(0)||Input.GetMouseButton(1)||!previousValid||dist<.1f||dist>55*PortraitUI.Scale))||!HitsLeg(p)){
   if(dist>.1f)legTravel=0;return;
  }
  legTravel+=dist;
  if(tap||legTravel>55*PortraitUI.Scale){
   legTravel=0;
   if(sim.remarks)sim.remarks.Interact();
   if(sim.audioFx.Cue(DollAudio.Leg))nextLeg=Time.unscaledTime+18;
  }
 }
 void Update(){if(!sim)return;if(!ExternalPointerInput)LegInput();if(!ExternalPointerInput)SamplePointer(new Vector2(Input.mousePosition.x,Screen.height-Input.mousePosition.y),Mathf.Min(Time.unscaledDeltaTime,.05f),Input.GetMouseButton(0)||Input.GetMouseButton(1));
  for(int i=sparkles.Count-1;i>=0;i--){var s=sparkles[i];s.age+=Time.unscaledDeltaTime;s.offset+=s.velocity*Time.unscaledDeltaTime;if(s.age>=s.life)sparkles.RemoveAt(i);}
 }
 bool CrossesHead(Vector2 a,Vector2 b){Vector2 c=HeadPoint,r=HeadRadius*1.15f;Vector2 start=new Vector2((a.x-c.x)/r.x,(a.y-c.y)/r.y),end=new Vector2((b.x-c.x)/r.x,(b.y-c.y)/r.y),d=end-start;float t=d.sqrMagnitude>.00001f?Mathf.Clamp01(-Vector2.Dot(start,d)/d.sqrMagnitude):0;return (start+d*t).sqrMagnitude<=1;}
 public void SamplePointer(Vector2 point,float dt,bool pressed){
  if(!sim||dt<=0)return;bool eligible=!pressed&&HeadAvailable(point);Vector2 delta=point-previous;float distance=delta.magnitude;
  bool stroke=eligible&&previousValid&&distance>.15f&&distance<new Vector2(Screen.width,Screen.height).magnitude*.8f&&CrossesHead(previous,point);
  float speed=stroke?distance/(Mathf.Max(16,HeadRadius.x)*2*dt):0;
  if(stroke){travel+=distance;still=0;strokeGrace=.18f;}else{still+=dt;strokeGrace=Mathf.Max(0,strokeGrace-dt);}
  if(pressed||!eligible){strokeGrace=0;travel=0;}if(still>.24f)travel=0;
  filteredSpeed=Mathf.Lerp(filteredSpeed,speed,1-Mathf.Exp(-12*dt));bool rubbing=eligible&&strokeGrace>0&&travel>Mathf.Clamp(HeadRadius.x*.08f,3,8);
  IsRubbing=rubbing;float amount=rubbing?1:0;Intensity=Mathf.Lerp(Intensity,amount,1-Mathf.Exp(-(amount>Intensity?12:5)*dt));if(Intensity<.002f)Intensity=0;
  PatRate=Mathf.Lerp(1.1f,5.5f,Mathf.InverseLerp(.2f,4.5f,filteredSpeed));if(stroke&&Mathf.Abs(delta.x)>.1f)lastDirection=Mathf.Lerp(lastDirection,Mathf.Sign(delta.x),1-Mathf.Exp(-14*dt));
  if(rubbing&&Intensity>.15f){float next=phase+PatRate*dt;if(Mathf.FloorToInt(next)>Mathf.FloorToInt(phase)){PatCount++;Spawn();}phase=next;}
  previous=point;previousValid=eligible;
 }
 void Spawn(){for(int i=0;i<4&&sparkles.Count<40;i++){float a=(float)random.NextDouble()*Mathf.PI*2;float radius=Mathf.Lerp(.65f,1.35f,(float)random.NextDouble());sparkles.Add(new Spark{offset=new Vector2(Mathf.Cos(a),Mathf.Sin(a))*radius,velocity=new Vector2((float)random.NextDouble()-.5f,-.2f)*.45f,life=Mathf.Lerp(.35f,.65f,(float)random.NextDouble()),size=Mathf.Lerp(9,21,(float)random.NextDouble()),angle=(float)random.NextDouble()*50-25});}}
 void LateUpdate(){
  if(!sim||!face)return;float pulse=Mathf.Sin(phase*Mathf.PI*2),roll=(pulse*3.5f+lastDirection*1.5f)*Intensity,nod=(1-Mathf.Cos(phase*Mathf.PI*2))*1.8f*Intensity;
  if(sim.ControlsBlocked){roll=nod=0;}
  PoseDelta=Quaternion.AngleAxis(roll,sim.doll.forward)*Quaternion.AngleAxis(nod,sim.doll.right);PoseAngle=Quaternion.Angle(Quaternion.identity,PoseDelta);
  sim.motion.head.rotation=PoseDelta*sim.motion.head.rotation;
  if(eye>=0)face.SetBlendShapeWeight(eye,Intensity*98);if(smile>=0)face.SetBlendShapeWeight(smile,Intensity*23);
  if(Intensity>.01f&&sim.motion.hair)sim.motion.hair.Simulate(Time.deltaTime);
 }
 void OnApplicationFocus(bool focused){if(!focused){previousValid=false;travel=0;strokeGrace=0;IsRubbing=false;}}
 void OnDestroy(){if(sparkleMaterial)Destroy(sparkleMaterial);}
 void OnDisable(){if(face){if(eye>=0)face.SetBlendShapeWeight(eye,0);if(smile>=0)face.SetBlendShapeWeight(smile,0);}}
 void Stroke(Vector2 a,Vector2 b,Color color,float width){Matrix4x4 m=GUI.matrix;Color c=GUI.color;GUI.color=color;GUI.matrix=m*Matrix4x4.TRS(a,Quaternion.Euler(0,0,Mathf.Atan2(b.y-a.y,b.x-a.x)*Mathf.Rad2Deg),Vector3.one);GUI.DrawTexture(new Rect(0,-width*.5f,(b-a).magnitude,width),Texture2D.whiteTexture);GUI.matrix=m;GUI.color=c;}
 void OnGUI(){
  if(!sim||sim.ControlsBlocked||Intensity<.015f)return;int depth=GUI.depth;GUI.depth=-15;Vector2 center=HeadPoint,r=HeadRadius;
  float alpha=Intensity*.4f;Vector2 last=Vector2.zero;for(int i=0;i<=20;i++){float a=(-150+i*6+Mathf.Sin(phase*Mathf.PI*2)*14)*Mathf.Deg2Rad;Vector2 p=center+new Vector2(Mathf.Cos(a)*r.x*1.35f,Mathf.Sin(a)*r.y*.85f);if(i>0)Stroke(last,p,new Color(.92f,.98f,1,alpha*Mathf.Sin(i/21f*Mathf.PI)),1.3f);last=p;}
  foreach(var s in sparkles){float t=s.age/s.life,envelope=Mathf.Sin(Mathf.PI*t);Vector2 p=center+Vector2.Scale(s.offset,r);float size=s.size*Mathf.Clamp(r.x/30,.6f,1.7f)*(.5f+envelope*.5f);Color old=GUI.color;Matrix4x4 matrix=GUI.matrix;GUI.color=new Color(.92f,.98f,1,envelope*Intensity);GUI.matrix=matrix*Matrix4x4.TRS(p,Quaternion.Euler(0,0,s.angle),Vector3.one)*Matrix4x4.Translate(-p);if(sparkleMaterial){if(Event.current.type==EventType.Repaint)Graphics.DrawTexture(new Rect(p.x-size/2,p.y-size/2,size,size),Texture2D.whiteTexture,new Rect(0,0,1,1),0,0,0,0,new Color(.92f,.98f,1,envelope*Intensity),sparkleMaterial);}else{GUI.DrawTexture(new Rect(p.x-1,p.y-size/2,2,size),Texture2D.whiteTexture);GUI.DrawTexture(new Rect(p.x-size/2,p.y-1,size,2),Texture2D.whiteTexture);}GUI.matrix=matrix;GUI.color=old;}
  GUI.depth=depth;
 }
}

