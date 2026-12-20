using UnityEngine;
using UnityEngine.AI;
using System.Collections.Generic;


[DefaultExecutionOrder(100)]
public class DollHandling:MonoBehaviour {
 public DollLife sim;public bool Held {get;private set;}public bool Falling {get;private set;}public bool IsInMotion=>Held||Falling||landingTime>0;
 public float MaxSegmentError {get;private set;}public int CollisionCorrections {get;private set;}
 class Limb {public Transform upper,lower,end;public float a,b,side;public bool arm;public Vector3 mid,tip,oldMid,oldTip;}
 readonly List<Limb> limbs=new List<Limb>();
 internal bool Lifted=>Held&&sim.doll.position.y>safeGround.y+.15f;
 Vector3 target,velocity,safeGround,leftSeatFoot,rightSeatFoot; 
 Vector3 grabRight,grabForward;
 Vector2 lastPointer;
 float pixelsToWorld;bool overheadDrop;
 bool following,hasPointer;
 public bool Tossed {get;private set;}
 float armPhase,chargeBlend,throwSpeed;
 public bool Throw(float charge){
  if(!Held)return false;
  charge=Mathf.Clamp01(charge);
  Vector3 origin=sim.doll.position;
  Vector3 forward=Vector3.ProjectOnPlane(sim.view.transform.forward,Vector3.up);
  if(forward.sqrMagnitude<.04f)forward=grabForward;
  forward.Normalize();
  float distance=Mathf.Lerp(.65f,4.5f,charge);
  Vector3 start=new Vector3(origin.x,safeGround.y,origin.z);
  if(!NavMesh.SamplePosition(start,out var from,1.5f,NavMesh.AllAreas))
   if(!NavMesh.SamplePosition(safeGround,out from,1,NavMesh.AllAreas))return false;
  Vector3 destination=from.position+forward*distance;
  if(NavMesh.Raycast(from.position,destination,out var edge,NavMesh.AllAreas))
   destination=Vector3.MoveTowards(edge.position,from.position,.32f);
  if(!NavMesh.SamplePosition(destination,out var hit,.65f,NavMesh.AllAreas))hit=from;
  float lift=Mathf.Lerp(3.9f,6.8f,charge);
  float gravity=Mathf.Max(.01f,-Physics.gravity.y);
  float duration=(lift+Mathf.Sqrt(lift*lift+2*gravity*Mathf.Max(0,origin.y-hit.position.y)))/gravity;
  throwSpeed=Vector3.ProjectOnPlane(hit.position-origin,Vector3.up).magnitude/duration;
  landingPoint=hit.position;landingSurface=hit.position.y;
  Held=false;Tossed=Falling=true;launchTime=Time.unscaledTime;
  fallVelocity=Vector3.up*lift;velocity=Vector3.zero;overheadDrop=false;
  return true;
 }
 float flickAt=-10,flickSpeed,launchTime;
 public bool CanCatch=>Tossed&&Falling&&Time.unscaledTime-launchTime>.09f;
 public bool Catch(Vector2 point){
  if(!CanCatch)return false;
  Tossed=false;Falling=false;Held=true;
  target=sim.doll.position;

  velocity=Vector3.zero;
  BeginPointerGrab(point);sim.mood.Catch();sim.audioFx.HappyCatch();return true;
 }
 public void ReleasePointer(){
  float speed=Time.unscaledTime-flickAt<.125f?flickSpeed:0;
  if(!PutDown()||!Falling||speed<1.55f)return;
  Tossed=true;launchTime=Time.unscaledTime;
  fallVelocity.y=Mathf.Clamp(3.2f+speed*.31f,3.8f,5.2f);
 }
 ParkBench seat;
 Vector3 fallVelocity,landingPoint;float landingTime,landingSurface;Quaternion[] landingRotations;
 NavMeshAgent Agent=>sim.doll.GetComponent<NavMeshAgent>();
 public void Initialize(DollLife owner){sim=owner;foreach(var skin in sim.model.GetComponentsInChildren<SkinnedMeshRenderer>(true))if(skin.name=="WP"||skin.name=="Arti")skin.enabled=false;var m=sim.motion;Add(m.leftArm,m.leftForearm,m.leftHand,-1,true);Add(m.rightArm,m.rightForearm,m.rightHand,1,true);Add(m.leftThigh,m.leftCalf,m.leftFoot,-1,false);Add(m.rightThigh,m.rightCalf,m.rightFoot,1,false);}
 void Add(Transform u,Transform l,Transform e,float side,bool arm){limbs.Add(new Limb{upper=u,lower=l,end=e,a=Vector3.Distance(u.position,l.position),b=Vector3.Distance(l.position,e.position),side=side,arm=arm});}
 public bool PickUp(){
  if(Held||Tossed||Vector3.Distance(sim.view.transform.position,sim.doll.position+Vector3.up) >12)return false;
  if(sim.park.Seated)sim.park.Stand();sim.park.SetMode(CompanionMode.Wait);if(!IsInMotion)safeGround=sim.doll.position;
  if(Agent.enabled&&Agent.isOnNavMesh)Agent.ResetPath();Agent.enabled=false;Falling=false;landingTime=0;Held=true;seat=null;sim.motion.RestoreBind();
  var cam=sim.view;

  following=true;hasPointer=false;

  grabRight=Vector3.ProjectOnPlane(cam.transform.right,Vector3.up).normalized;
  grabForward=Vector3.Cross(grabRight,Vector3.up);

  float depth=Mathf.Clamp(cam.WorldToScreenPoint(sim.doll.position+Vector3.up*.9f).z,1.2f,8);
  pixelsToWorld=2*depth*Mathf.Tan(cam.fieldOfView*Mathf.Deg2Rad*.5f)/Mathf.Max(1,cam.pixelHeight);
  velocity=Vector3.zero;MoveTarget(sim.doll.position+Vector3.up*.8f);
  foreach(var l in limbs){Vector3 d=(-sim.doll.up+sim.doll.right*l.side*(l.arm?.25f:.04f)+sim.doll.forward*.08f).normalized;l.mid=l.oldMid=l.upper.position+d*l.a;l.tip=l.oldTip=l.mid+d*l.b;}
  return true;
 }
 public void BeginPointerGrab(Vector2 screen){lastPointer=screen;hasPointer=true;flickAt=-10;flickSpeed=0;}
 public void Drag(Vector2 screen){
  if(!Held)return;
  if(!hasPointer)BeginPointerGrab(screen);
  Vector2 delta=screen-lastPointer;
  lastPointer=screen;
  if(screen.y<=3&&delta.y<=0)delta.y-=2.5f*Time.unscaledDeltaTime/pixelsToWorld;
  DragDelta(delta);
 }
 public void DragDelta(Vector2 delta){
  if(!Held)return;
  float up=-delta.y*pixelsToWorld;
  if(up>.002f){flickSpeed=up/Mathf.Max(.006f,Time.unscaledDeltaTime);flickAt=Time.unscaledTime;}
  else if(up<-.002f)flickAt=-10;
  if(delta.sqrMagnitude<.0001f)return;

  MoveTarget(target+(grabRight*delta.x-Vector3.up*delta.y)*pixelsToWorld);
 }
 public void ScrollHeld(float ticks){
  if(!Held||ticks==0)return;
  Vector3 eye=sim.view.transform.position;
  float distance=Vector3.Dot(target-eye,grabForward);
  float next=Mathf.Max(0,distance+ticks*.24f);
  Vector3 desired=target+grabForward*(next-distance);
  if(ticks<0&&next<1.15f){

   desired.y=Mathf.Max(desired.y,eye.y+1.05f);
   if(next<.04f)desired=eye+Vector3.up*(desired.y-eye.y);
  }
  MoveTarget(desired);
 }
 void FollowGrab(){
  if(!following)return;
  var cam=sim.view.transform;
  
  Vector3 aim=sim.doll.position+Vector3.up*.92f-cam.position;
  Vector3 flat=Vector3.ProjectOnPlane(aim,Vector3.up);
  Vector3 heading=Vector3.Slerp(grabForward,flat.sqrMagnitude>.0001f?flat.normalized:grabForward,Mathf.SmoothStep(0,1,flat.magnitude/.55f));
  if(aim.sqrMagnitude>.0001f){
   var goal=Quaternion.LookRotation(aim,Vector3.Cross(aim,Vector3.Cross(Vector3.up,heading)));
   cam.rotation=Quaternion.Slerp(cam.rotation,goal,1-Mathf.Exp(-24*Time.unscaledDeltaTime));
  }
  if(!IsInMotion){

   var eye=cam.position;
   var final=flat.sqrMagnitude>.0001f?flat.normalized:heading;
   sim.player.rotation=Quaternion.LookRotation(final);
   cam.position=eye;
   cam.rotation=Quaternion.LookRotation(final)*Quaternion.Euler(Mathf.Atan2(-aim.y,flat.magnitude)*Mathf.Rad2Deg,0,0);
   sim.SyncViewPitch();following=false;
  }
 }
 public void MoveTarget(Vector3 world){if(!Held)return;Vector3 eye=sim.view.transform.position;
  Vector3 horizontal=Vector3.ProjectOnPlane(world-safeGround,Vector3.up);
  float range=Mathf.Max(4,Vector3.ProjectOnPlane(eye-safeGround,Vector3.up).magnitude+.5f);
  target=safeGround+Vector3.ClampMagnitude(horizontal,range);
  target.y=Mathf.Max(world.y,safeGround.y+.35f);
  if(Vector3.ProjectOnPlane(target-eye,Vector3.up).magnitude<.95f&&world.y>eye.y)
   target.y=Mathf.Max(target.y,eye.y+1.05f);}
 public bool PutDown(){
  if(!Held)return false;throwSpeed=0;NavMeshHit hit;Vector3 probe=sim.doll.position;probe.y=safeGround.y;
  Vector3 eye=sim.view.transform.position;
  overheadDrop=sim.doll.position.y>eye.y&&Vector3.ProjectOnPlane(probe-eye,Vector3.up).magnitude<1.1f;
  if(overheadDrop){probe=eye+grabForward*1.65f;probe.y=safeGround.y;}
  if(!NavMesh.SamplePosition(probe,out hit,2,NavMesh.AllAreas)&&!NavMesh.SamplePosition(safeGround,out hit,2,NavMesh.AllAreas))return false;
  var bench=sim.park.ReleaseBench(sim.doll.position);if(bench){Held=false;Falling=false;velocity=Vector3.zero;return sim.park.SitReleased(bench,hit.position);}Held=false;Falling=true;landingPoint=hit.position;landingSurface=hit.position.y;fallVelocity=new Vector3(velocity.x*.2f,Mathf.Min(velocity.y,0),velocity.z*.2f);velocity=Vector3.zero;return true;
 }
 public void BeginSeat(ParkBench bench){if(Held)PutDown();Falling=false;landingTime=0;seat=bench;Agent.enabled=false;sim.motion.RestoreBind();sim.doll.rotation=Quaternion.LookRotation(seat.Facing);leftSeatFoot=SeatFoot(-1);rightSeatFoot=SeatFoot(1);ApplySeat();}
 Vector3 SeatFoot(float side){
  Vector3 foot=seat.SeatPosition+seat.Facing*.43f+sim.doll.right*side*.095f;float ground=float.NegativeInfinity;


  foreach(float offset in new[]{-.06f,0,.14f})foreach(var hit in Physics.RaycastAll(foot+seat.Facing*offset+Vector3.up,Vector3.down,3,~0,QueryTriggerInteraction.Ignore))
   if(WorldHit(hit)&&hit.normal.y>.5f&&hit.point.y<seat.SeatPosition.y-.08f)ground=Mathf.Max(ground,hit.point.y);
  if(float.IsNegativeInfinity(ground))ground=seat.transform.position.y;
  foot.y=ground+Mathf.Max(.115f,side<0?sim.motion.leftFootHome.y:sim.motion.rightFootHome.y)+.012f;return foot;
 }
 public void EndSeat(Vector3 ground){seat=null;sim.doll.position=ground;Agent.enabled=true;Agent.Warp(ground);sim.motion.RestoreBind();}
 bool WorldHit(RaycastHit h)=>h.collider&&!h.collider.transform.IsChildOf(sim.doll)&&!h.collider.transform.IsChildOf(sim.player);
 Vector3 Sweep(Vector3 from,Vector3 to,float radius){Vector3 delta=to-from;if(delta.sqrMagnitude<.000001f)return to;float distance=delta.magnitude;foreach(var hit in Physics.SphereCastAll(from,radius,delta/distance,distance,~0,QueryTriggerInteraction.Ignore))if(WorldHit(hit))distance=Mathf.Min(distance,Mathf.Max(0,hit.distance-.012f));if(distance<delta.magnitude)CollisionCorrections++;return from+delta.normalized*distance;}


 bool CarryHit(Vector3 root,Vector3 move,out RaycastHit nearest){
  nearest=default;
  float length=move.magnitude;
  if(length<.00001f)return false;
  Vector3 dir=move/length;
  float best=float.PositiveInfinity;
  foreach(var hit in Physics.CapsuleCastAll(root+Vector3.up*.65f,root+Vector3.up*1.3f,.60f,
                                            dir,length+.012f,~0,QueryTriggerInteraction.Ignore)){
   if(!WorldHit(hit)||hit.distance>=best)continue;


   var contact=hit;
   if(hit.distance<=.00001f){
    Vector3 sample=root+Vector3.up*.65f;
    var shape=hit.collider;
    if(shape is MeshCollider mesh&&!mesh.convex)continue;
    if(!(shape is BoxCollider||shape is CapsuleCollider||shape is SphereCollider||shape is MeshCollider))continue;
    float min=float.PositiveInfinity;
    for(int k=0;k<3;k++){
     Vector3 at=sample+Vector3.up*(k*.325f);
     Vector3 away=at-shape.ClosestPoint(at);
     if(away.sqrMagnitude<min){min=away.sqrMagnitude;contact.normal=away.normalized;}
    }
   }
   if(Vector3.Dot(dir,contact.normal)>=-.0001f)continue;
   best=hit.distance;nearest=contact;
  }
  return best<float.PositiveInfinity;
 }
 Vector3 SlideCarry(Vector3 root,Vector3 move,float dt){
  Vector3 pos=root;
  for(int i=0;i<4 && move.sqrMagnitude>.00000001f;i++){
   if(!CarryHit(pos,move,out var hit)){pos+=move;break;}
   CollisionCorrections++;
   Vector3 advance=move.normalized*Mathf.Max(0,hit.distance-.012f);
   pos+=advance;move-=advance;
   Vector3 normal=hit.normal;

   if(i==0 && normal.y>=0 && normal.y<.85f && move.y<=.001f){
    Vector3 flat=Vector3.ProjectOnPlane(move,Vector3.up);
    float lift=hit.collider.bounds.max.y-pos.y+.045f;
    if(flat.sqrMagnitude>.000001f && lift>0 && lift<.55f &&
       !CarryHit(pos,Vector3.up*lift,out _) &&
       !CarryHit(pos+Vector3.up*lift,flat.normalized*.18f,out _)){
     pos+=Vector3.up*Mathf.Min(lift,dt*2.4f);
     move=flat;
    }
   }
   move=Vector3.ProjectOnPlane(move,normal);
   if(Vector3.Dot(velocity,normal)<0)velocity=Vector3.ProjectOnPlane(velocity,normal);
  }
  return pos-root;
 }
 Vector3 ClearBody(Vector3 p,Limb l){if(!l.arm&&(Falling||landingTime>0))p.y=Mathf.Max(p.y,landingSurface+Mathf.Max(.115f,l.side<0?sim.motion.leftFootHome.y:sim.motion.rightFootHome.y)+.012f);Vector3 q=sim.doll.InverseTransformPoint(p);if(l.arm&&q.y>.55f&&q.y<1.4f){float radius=.21f;float r=new Vector2(q.x,q.z).magnitude;if(r<radius){Vector2 n=new Vector2(q.x,q.z);if(n.sqrMagnitude<.001f)n=new Vector2(l.side,0);n=n.normalized*radius;q.x=n.x;q.z=n.y;CollisionCorrections++;}}if(!l.arm&&q.x*l.side<.055f)q.x=.055f*l.side;return sim.doll.TransformPoint(q);}
 void LateUpdate(){if(!sim)return;if(!Held&&!Falling&&landingTime<=0)FollowGrab();if(seat){sim.motion.RestoreBind();ApplySeat();sim.motion.ApplyAttention(Time.deltaTime);if(sim.motion.hair)sim.motion.hair.Simulate(Time.deltaTime);return;}if(landingTime>0){RecoverLanding();FollowGrab();return;}if(!Held&&!Falling)return;
  float dt=Mathf.Min(Time.deltaTime,.033f);Vector3 towardViewer=sim.view.transform.position-sim.doll.position;towardViewer.y=0;if(Held&&towardViewer.sqrMagnitude>.01f)sim.doll.rotation=Quaternion.RotateTowards(sim.doll.rotation,Quaternion.LookRotation(towardViewer),300*dt);sim.motion.RestoreBind();Vector3 root=sim.doll.position,proposed;
  if(Falling){fallVelocity+=Physics.gravity*dt;proposed=root+fallVelocity*dt;Vector3 horizontal=Vector3.MoveTowards(new Vector3(root.x,0,root.z),new Vector3(landingPoint.x,0,landingPoint.z),(throwSpeed>0?throwSpeed:overheadDrop?(fallVelocity.y>0?0:4.5f):1.5f)*dt);proposed.x=horizontal.x;proposed.z=horizontal.z;}else{
   Vector3 waypoint=target;
   Vector3 eye=sim.view.transform.position;
   if(target.y>eye.y&&Vector3.ProjectOnPlane(target-eye,Vector3.up).magnitude<1.15f&&root.y<eye.y+.48f)
    waypoint=new Vector3(root.x,target.y,root.z);
   else if(sim.wheel&&sim.wheel.ChargingThrow){

    Vector3 chest=target+Vector3.up*.92f;
    float distance=Vector3.Distance(eye,chest);
    float pull=Mathf.Min(.85f,Mathf.Max(0,distance-1.65f),distance*.26f);
    waypoint+=Vector3.MoveTowards(chest,eye,pull*Mathf.SmoothStep(0,1,sim.wheel.ThrowCharge))-chest;
   }
   proposed=Vector3.SmoothDamp(root,waypoint,ref velocity,.105f,6.25f,dt);
  }

  Vector3 allowed=proposed-root;if(Held)allowed=SlideCarry(root,allowed,dt);else foreach(float y in new[]{.65f,1f,1.3f}){Vector3 clear=Sweep(root+Vector3.up*y,root+Vector3.up*y+allowed,.20f);allowed=clear-(root+Vector3.up*y);}if(Falling){
   float floor=landingPoint.y;foreach(var hit in Physics.RaycastAll(root+Vector3.up*.15f,Vector3.down,Mathf.Max(.3f,root.y-landingPoint.y+.3f),~0,QueryTriggerInteraction.Ignore))if(WorldHit(hit)&&hit.normal.y>.5f)floor=Mathf.Max(floor,hit.point.y);
   if(Tossed&&fallVelocity.y>0&&allowed.y<proposed.y-root.y-.001f)fallVelocity.y=0;
   landingSurface=floor;if(proposed.y<=floor+.012f&&fallVelocity.y<=0){allowed.y=floor+.012f-root.y;if(Tossed)sim.mood.Miss();Tossed=false;Falling=false;landingTime=.28f;if(sim.audioFx)sim.audioFx.Land(Mathf.Abs(fallVelocity.y));}
  }sim.doll.position=root+allowed;FollowGrab();
  bool charging=Held&&sim.wheel&&sim.wheel.ChargingThrow;
  chargeBlend=charging?Mathf.MoveTowards(chargeBlend,1,dt*5):0;
  armPhase=charging?Mathf.Repeat(armPhase+dt*9,Mathf.PI*2):0;
  MaxSegmentError=0;
  foreach(var l in limbs){
   Vector3 mid=l.mid,tip=l.tip;l.mid+=(l.mid-l.oldMid)*Mathf.Exp(-5*dt)+Physics.gravity*(dt*dt);l.tip+=(l.tip-l.oldTip)*Mathf.Exp(-4*dt)+Physics.gravity*(dt*dt);l.oldMid=mid;l.oldTip=tip;
   Vector3 anchor=l.upper.position;
   for(int iteration=0;iteration<12;iteration++){

    Vector3 down=(-Vector3.up+sim.doll.right*l.side*(l.arm?.2f:.06f)).normalized;
    Vector3 direction=Vector3.RotateTowards(down,(l.mid-anchor).normalized,55*Mathf.Deg2Rad,0);l.mid=anchor+direction*l.a;
    l.tip=l.mid+(l.tip-l.mid).normalized*l.b;
    l.mid=ClearBody(l.mid,l);l.tip=ClearBody(l.tip,l);
    l.mid=Sweep(mid,l.mid,.055f);l.tip=Sweep(tip,l.tip,.065f);

   }
   Vector3 end=l.tip;float reach=l.a+l.b-(l.arm?.0015f:.012f);Vector3 hanging=(-Vector3.up+sim.doll.right*l.side*.1f).normalized;Vector3 sway=Vector3.RotateTowards(hanging,(end-anchor).normalized,(l.arm?20:25)*Mathf.Deg2Rad,0);end=anchor+sway*Mathf.Min((end-anchor).magnitude,reach);
   Vector3 bend=sim.doll.forward;
   if(l.arm){

    Vector3 outside=sim.doll.right*l.side;
    float phase=armPhase+l.side*1.17f;

    float lag=Mathf.Clamp(-Vector3.Dot(allowed,outside)/Mathf.Max(.001f,dt)*.034f,0,.085f);
    float spread=.318f+lag+chargeBlend*(.066f+.059f*Mathf.Sin(phase));
    float lateral=Mathf.Max(spread-Vector3.Dot(anchor-sim.doll.position,outside),Vector3.Dot(end-anchor,outside));
    float front=Mathf.Lerp(Vector3.Dot(end-anchor,sim.doll.forward),
      .032f+.070f*chargeBlend*Mathf.Cos(phase),1-Mathf.Exp(-12*dt));
    var offset=Vector3.ClampMagnitude(outside*lateral+sim.doll.forward*front,reach*.72f);
    Vector3 wrist=anchor+offset-Vector3.up*Mathf.Sqrt(Mathf.Max(0,reach*reach-offset.sqrMagnitude));
    end=Sweep(tip,wrist,.085f);
    bend=-sim.doll.forward+outside*.14f;
   }
   if (!l.arm && sim.state.outfit == 0 && landingTime<=0 && (!Falling || anchor.y-landingSurface>reach+.12f)){

    Vector3 d=end-anchor;
    float extent=Mathf.Clamp(d.magnitude,reach-.008f,reach);
    end=anchor+Vector3.RotateTowards(Vector3.down,d.normalized,16*Mathf.Deg2Rad,0)*extent;
   }
   Solve(l,end,bend);l.mid=l.lower.position;l.tip=l.end.position;
   MaxSegmentError=Mathf.Max(MaxSegmentError,Mathf.Abs(Vector3.Distance(l.upper.position,l.lower.position)-l.a),Mathf.Abs(Vector3.Distance(l.lower.position,l.end.position)-l.b));
  }
  sim.motion.ApplyAttention(dt);if(sim.motion.hair)sim.motion.hair.Simulate(dt);
  if(!Falling&&landingTime>0){landingRotations=new Quaternion[sim.motion.bones.Length];for(int i=0;i<landingRotations.Length;i++)landingRotations[i]=sim.motion.bones[i].localRotation;}

 }
 void RecoverLanding(){
  landingTime=Mathf.Max(0,landingTime-Time.deltaTime);float t=Mathf.SmoothStep(0,1,1-landingTime/.28f);sim.motion.RestoreBind();if(sim.motion.idleClip)sim.motion.idleClip.SampleAnimation(sim.model.gameObject,0);
  if(landingRotations!=null)for(int i=0;i<landingRotations.Length;i++)sim.motion.bones[i].localRotation=Quaternion.Slerp(landingRotations[i],sim.motion.bones[i].localRotation,t);
  sim.motion.ApplyAttention(Time.deltaTime);if(sim.motion.hair)sim.motion.hair.Simulate(Time.deltaTime);
  if(landingTime<=0){NavMeshHit hit;if(NavMesh.SamplePosition(sim.doll.position,out hit,1,NavMesh.AllAreas)){sim.doll.position=hit.position;Agent.enabled=true;Agent.Warp(hit.position);}else{Agent.enabled=true;Agent.Warp(safeGround);}sim.park.SetMode(sim.park.Mode);}
 }
 void Solve(Limb l,Vector3 end,Vector3 bend){Vector3 start=l.upper.position,d=end-start;float distance=Mathf.Clamp(d.magnitude,.025f,l.a+l.b-(l.arm&&!seat?.0015f:.005f));d.Normalize();float along=(l.a*l.a+distance*distance-l.b*l.b)/(2*distance),height=Mathf.Sqrt(Mathf.Max(0,l.a*l.a-along*along));Vector3 side=Vector3.ProjectOnPlane(bend,d).normalized;Vector3 knee=start+d*along+side*height;l.upper.rotation=Quaternion.FromToRotation(l.lower.position-start,knee-start)*l.upper.rotation;l.lower.rotation=Quaternion.FromToRotation(l.end.position-l.lower.position,end-l.lower.position)*l.lower.rotation;}
 void ApplySeat(){
  sim.doll.rotation=Quaternion.LookRotation(seat.Facing);Vector3 pelvis=seat.SeatPosition+Vector3.up*.10f+seat.Facing*.03f;sim.doll.position+=pelvis-sim.motion.hips.position;
  foreach(var l in limbs){Vector3 end;if(l.arm)end=pelvis+seat.Facing*.22f+sim.doll.right*l.side*.085f+Vector3.up*.10f;else end=l.side<0?leftSeatFoot:rightSeatFoot;
   Solve(l,end,l.arm?sim.doll.right*l.side:seat.Facing);
   if(!l.arm){l.end.rotation=sim.doll.rotation*(l.side<0?sim.motion.leftFootRotation:sim.motion.rightFootRotation);}
  }
 }
}


