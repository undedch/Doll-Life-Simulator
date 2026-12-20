using UnityEngine;
using UnityEngine.AI;
using System.Collections.Generic;

internal sealed partial class ParkRoutine {
 internal enum Stop { Walk, Blossoms, Hands, Tower, Bench, Visit }
 internal Stop Current {get;private set;}
 internal bool Arrived {get;private set;}
 readonly DollLife s;
 readonly ParkActivities park;
 readonly NavMeshAgent agent;
 readonly ParkBench[] benches;
 readonly List<Renderer> trees=new();
 readonly NavMeshPath route=new();
 Renderer tower;
 readonly List<ParticleSystem> petals=new();
 readonly ParticleSystem.Particle[] particles=new ParticleSystem.Particle[256];
 ParticleSystem tracking;
 uint seed;
 float seek;
 bool left;
 internal int Tracked {get;private set;}
 bool FollowPetal(Vector3 eye,out Vector3 result){
  result=Vector3.zero;
  if(!tracking&&elapsed<seek)return false;
  seek=elapsed+.35f;
  float closest=8;
  ParticleSystem chosen=null;
  uint chosenSeed=0;
  foreach(var system in petals){
   if(!system||!system.isPlaying||(tracking&&tracking!=system))continue;
   var main=system.main;
   Transform local=main.simulationSpace==ParticleSystemSimulationSpace.World?null:
    main.simulationSpace==ParticleSystemSimulationSpace.Local?system.transform:main.customSimulationSpace;
   int count=system.GetParticles(particles);
   for(int i=0;i<count;i++){
    var item=particles[i];
    if(tracking&&item.randomSeed!=seed)continue;
    Vector3 world=local?local.TransformPoint(item.position):item.position;
    var delta=world-eye;
    float distance=delta.magnitude;
    if(distance<.5f||distance>=closest||Vector3.Dot(delta.normalized,s.doll.forward)<.75f||
       delta.y<-.75f||(!tracking&&(delta.y<.15f||item.remainingLifetime<.8f)))continue;
    chosen=system;chosenSeed=item.randomSeed;closest=distance;result=world;
   }
  }
  if(chosen&&!tracking)Tracked++;
  tracking=chosen;seed=chosenSeed;
  return chosen!=null;
 }
 ParkBench bench;
 Vector3 point,goal,look;
 float elapsed,travel,limit,inspect,still,nextVisit;
 int index;
 internal int idleStage;
 int handledStage;
 float retrySeat;
 void IdlePlan(){
  if(idleStage==0){handledStage=0;retrySeat=0;return;}
  int stage=Mathf.Min(3,idleStage);
  if(stage==handledStage&&!(stage==3&&!active&&Time.time>=retrySeat))return;
  if(ownSeat){
   if(stage==3||s.playerSeat.Seated){handledStage=stage;return;}
   park.Stand();
  }
  handledStage=stage;
  active=Arrived=false;
  if(stage==3)retrySeat=Time.time+15;
  if(stage==2)nextVisit=0;
  index=System.Array.IndexOf(order,stage==1?Stop.Hands:stage==2?Stop.Visit:Stop.Bench);
 }
 bool active,ownSeat,looking;
 static readonly Stop[] order={Stop.Blossoms,Stop.Hands,Stop.Tower,Stop.Bench,Stop.Visit,Stop.Walk};
 bool Night=>s.state.hour>=19||s.state.hour<5;
 public ParkRoutine(DollLife sim,NavMeshAgent nav,ParkBench[] seats){
  s=sim;park=s.park;agent=nav;benches=seats;
  foreach(var r in Object.FindObjectsByType<MeshRenderer>(FindObjectsSortMode.None)){
   if(r.name.Contains("Tokyotower"))tower=r;
   if(r.name.Contains("Sakuraleaf"))trees.Add(r);
  }
  foreach(var ps in Object.FindObjectsByType<ParticleSystem>(FindObjectsInactive.Include,FindObjectsSortMode.None)){
   for(var t=ps.transform;t;t=t.parent)
    if(t.name.ToLowerInvariant().Contains("sakura")){petals.Add(ps);break;}
  }
  s.motion.routine=this;
 }
 public void Cancel(){
  active=ownSeat=looking=Arrived=false;inspect=0;
 }
 bool Path(Vector3 target,float tolerance){
  if(!NavMesh.SamplePosition(target,out var hit,tolerance,agent.areaMask)||
     !agent.CalculatePath(hit.position,route)||route.status!=NavMeshPathStatus.PathComplete)return false;
  goal=hit.position;
  return agent.SetPath(route);
 }
 bool Plan(int phase){
  Current=order[index++%order.Length];
  elapsed=travel=still=0;Arrived=false;
  var pos=s.doll.position;
  agent.isStopped=false;agent.updateRotation=true;agent.stoppingDistance=.12f;
  switch(Current){
   case Stop.Blossoms:
    tracking=null;seek=0;
    float best=float.PositiveInfinity;
    foreach(var tree in trees){
     if(!tree||!tree.enabled||!tree.gameObject.activeInHierarchy)continue;
     var center=tree.bounds.center;
     float d=Vector3.Distance(pos,center);
     if(d<best&&d>1){point=center;best=d;}
    }
    if(float.IsInfinity(best))return false;
    Vector3 dir=Vector3.ProjectOnPlane(point-pos,Vector3.up);
    limit=Random.Range(13f,22f);
    return Path(pos+dir.normalized*Mathf.Clamp(dir.magnitude-3,0,7),2)||Path(pos,1);
   case Stop.Hands:left=!left;limit=10;return Path(pos,1);
   case Stop.Tower:
    if(!Night||!tower)return false;
    point=tower.bounds.center+Vector3.up*tower.bounds.extents.y*.54f;
    limit=Random.Range(15f,25f);return Path(s.destinations[2],2);
   case Stop.Bench:
    bench=null;float nearest=idleStage>=3?float.PositiveInfinity:22;
    foreach(var b in benches){
     if(!b||!b.isActiveAndEnabled||s.playerSeat.Bench==b)continue;
     var approach=b.SeatPosition+b.Facing*.65f;
     float d=Vector3.Distance(pos,approach);
     if(d>=nearest||!Path(approach,1.15f))continue;
     nearest=d;bench=b;
    }
    limit=Random.Range(65f,91f);return bench!=null;
   case Stop.Visit:
    if(Time.time<nextVisit||(idleStage!=2&&Vector3.Distance(s.player.position,pos)>26))return false;
    limit=Random.Range(14f,23f);agent.stoppingDistance=1.65f;
    return Path(s.player.position,1.5f);
   default:limit=Random.Range(10f,20f);return Path(s.destinations[phase],2);
  }
 }
 public void Tick(int phase){
  looking=false;
  if(park.Seated&&!ownSeat)return;
  if(s.handling.IsInMotion||(!park.Seated&&(!agent.enabled||!agent.isOnNavMesh)))return;
  bool pause=s.ControlsBlocked||s.patting.IsActive;
  if(!park.Seated){agent.isStopped=pause||Arrived;agent.updateRotation=!pause&&!Arrived;}
  if(pause)return;
  IdlePlan();
  if(!active){
   for(int i=0;i<order.Length&&!active;i++)active=Plan(phase);
   if(!active)return;
  }
  float dt=Time.deltaTime;
  var pos=s.doll.position;
  if(Current==Stop.Tower&&!Night){active=false;return;}
  if(!Arrived){
   travel+=dt;
   if(agent.pathPending)return;
   if(Current==Stop.Visit&&(goal-s.player.position).sqrMagnitude>1&&!Path(s.player.position,1.5f)){active=false;return;}
   float remaining=Vector3.ProjectOnPlane(goal-pos,Vector3.up).magnitude;
   if(remaining>agent.stoppingDistance+.18f){
    still=agent.velocity.sqrMagnitude<.0025f?still+dt:0;
    if(still>3||travel>36||agent.pathStatus!=NavMeshPathStatus.PathComplete)active=false;
    return;
   }
   agent.isStopped=true;agent.ResetPath();agent.updateRotation=false;
   if(Current==Stop.Bench){
    if(!bench||s.playerSeat.Bench==bench||Vector3.Distance(bench.SeatPosition,pos)>1.6f){active=false;return;}
    ownSeat=park.SitReleased(bench,pos);
    if(!ownSeat){active=false;return;}
   }
   if(Current==Stop.Visit)nextVisit=Time.time+180;
   Arrived=true;
  }
  if(!ownSeat||idleStage<3)elapsed+=dt;
  if(elapsed>=limit&&!(ownSeat&&s.playerSeat.Seated&&s.playerSeat.Bench==bench)){
   active=Arrived=false;
   if(ownSeat){ownSeat=false;park.Stand();}
   return;
  }
  var head=s.motion.head.position;
  Vector3 facing=Vector3.zero;
  switch(Current){
   case Stop.Blossoms:
    s.activity="Watching falling blossoms";
    facing=point-pos;
    if(FollowPetal(head,out look))break;
    float fall=Mathf.Repeat(elapsed/4.8f,1);
    look=head+Vector3.ProjectOnPlane(facing,Vector3.up).normalized*2.4f+
      Vector3.up*Mathf.Lerp(1.9f,-.8f,Mathf.SmoothStep(0,1,fall))+s.doll.right*.52f*Mathf.Sin(elapsed*1.4f);
    break;
   case Stop.Tower:s.activity="Looking at the tower";facing=point-pos;look=head+(point-head).normalized*5;break;
   case Stop.Bench:
    s.activity="Observing the park";
    if(idleStage==4){look=head+bench.Facing-Vector3.up*.85f;break;}
    look=head+bench.Facing*4+s.doll.right*2.6f*Mathf.Sin(elapsed*.31f)+Vector3.up*.4f*Mathf.Sin(elapsed*.46f);break;
   case Stop.Visit:s.activity="Keeping you company";look=s.view.transform.position;facing=look-pos;break;
   case Stop.Hands:s.activity="Inspecting her wrist";look=s.motion.rightHand.position;break;
   default:return;
  }
  looking=true;facing.y=0;
  if(facing.sqrMagnitude>.01f)s.doll.rotation=Quaternion.RotateTowards(s.doll.rotation,Quaternion.LookRotation(facing),dt*72);
 }
 internal bool Gaze(out Vector3 target){target=look;return looking&&!s.ControlsBlocked&&!s.patting.IsActive;}
 internal void Pose(float dt){
  var m=s.motion;
  float target=looking&&Current==Stop.Hands&&elapsed<limit-1.1f?1:0;
  inspect=Mathf.MoveTowards(inspect,target,dt*1.2f);
  if(inspect<=0||!m.rightHand||!m.rightForearm||!m.rightArm)return;
  float weight=Mathf.SmoothStep(0,1,inspect);
  var upper=left?m.leftArm:m.rightArm;var lower=left?m.leftForearm:m.rightForearm;var hand=left?m.leftHand:m.rightHand;
  if(!upper||!lower||!hand)return;
  Vector3 start=upper.position,forward=s.doll.forward,right=s.doll.right*(left?-1:1);
  float a=Vector3.Distance(start,lower.position),b=Vector3.Distance(lower.position,hand.position);
  float roll=Mathf.Sin(elapsed*1.6f);
  Vector3 end=start+forward*(a+b)*.66f-right*.065f+Vector3.up*(-.035f+.025f*roll);
  Vector3 direction=(end-start).normalized;
  float d=Mathf.Clamp(Vector3.Distance(start,end),.01f,a+b-.001f);
  float along=(a*a-b*b+d*d)/(2*d);
  Vector3 elbow=start+direction*along+Vector3.ProjectOnPlane(Vector3.down+right*.36f,direction).normalized*Mathf.Sqrt(Mathf.Max(0,a*a-along*along));
  Quaternion u=upper.localRotation,l=lower.localRotation;
  upper.rotation=Quaternion.FromToRotation(lower.position-start,elbow-start)*upper.rotation;
  lower.rotation=Quaternion.FromToRotation(hand.position-elbow,end-elbow)*lower.rotation;
  upper.localRotation=Quaternion.Slerp(u,upper.localRotation,weight);
  lower.localRotation=Quaternion.Slerp(l,lower.localRotation,weight);
  hand.Rotate((hand.position-lower.position).normalized,roll*32*weight*(left?-1:1),Space.World);
  if(target>0)look=hand.position;
 }
}
