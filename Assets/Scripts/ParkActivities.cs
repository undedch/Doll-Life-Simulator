using UnityEngine;
using UnityEngine.AI;

public enum CompanionMode { Routine, Follow, Wait }

public partial class ParkActivities : MonoBehaviour {
 public DollLife sim;
 public CompanionMode Mode {get;private set;}
 public bool Seated {get;private set;}
 public Vector3 StandPosition {get;private set;}
 public Vector3 SpawnPosition {get;private set;}
 internal ParkRoutine routine;
 NavMeshAgent agent;
 ParkBench[] benches;
 float pathTimer,messageUntil;
 string message="";
 CompanionMode previousMode;
 public float GaitBlend=>sim.motion?sim.motion.WalkBlend:0;
 public bool HasLegBones=>sim.motion&&sim.motion.HasLegBones;

 void Start(){agent=sim.doll.GetComponent<NavMeshAgent>();benches=FindObjectsByType<ParkBench>(FindObjectsSortMode.None);routine=new ParkRoutine(sim,agent,benches);SpawnPosition=new Vector3(0,.1f,5.8f);NavMeshHit hit;if(NavMesh.SamplePosition(sim.doll.position,out hit,3,NavMesh.AllAreas)){sim.doll.position=hit.position;agent.enabled=true;agent.Warp(hit.position);}else Debug.LogError("No navigation surface near Doll's spawn.");}
 public bool Tick(int phase){
  if(sim.rps&&sim.rps.Gesturing){
   if(agent&&agent.enabled&&agent.isOnNavMesh)agent.isStopped=true;
   return false;
  }
  if(Mode==CompanionMode.Routine&&routine!=null){routine.Tick(phase);return !Seated&&agent.enabled&&agent.velocity.sqrMagnitude>.015f;}
  if(Seated||(sim.handling&&sim.handling.IsInMotion)||!agent||!agent.enabled||!agent.isOnNavMesh)return false;
  bool nearbyRest=Seated&&Vector3.Distance(sim.player.position,sim.doll.position)<5;
  bool pause=(sim.patting&&sim.patting.IsActive)||sim.ControlsBlocked||nearbyRest||Mode==CompanionMode.Wait;agent.isStopped=pause;agent.updateRotation=!sim.ControlsBlocked&&!(sim.patting&&sim.patting.IsActive);
  if(!pause){
   Vector3 target=Mode==CompanionMode.Follow?sim.player.position:sim.destinations[phase];agent.stoppingDistance=Mode==CompanionMode.Follow?1.7f:.12f;
   pathTimer-=Time.deltaTime;
   if(pathTimer<=0){pathTimer=.4f;NavMeshHit hit;if(NavMesh.SamplePosition(target,out hit,2,NavMesh.AllAreas))agent.SetDestination(hit.position);}
  }
  if(nearbyRest)sim.activity="Keeping you company";else if(Mode==CompanionMode.Follow)sim.activity="Walking with you";else if(Mode==CompanionMode.Wait)sim.activity="Waiting here";
  return agent.velocity.sqrMagnitude>.015f;
 }
 public void SetMode(CompanionMode mode){if(sim.handling&&sim.handling.Held&&!sim.handling.PutDown())return;if(Seated)Stand();routine?.Cancel();Mode=mode;pathTimer=0;if(agent&&agent.enabled&&agent.isOnNavMesh){agent.ResetPath();agent.isStopped=mode==CompanionMode.Wait;}Tell(mode==CompanionMode.Follow?"Doll will walk with you.":mode==CompanionMode.Wait?"Doll will wait here.":"Doll is returning to her routine.");}
 void Update(){
  if(sim.ControlsBlocked)return;
  if(Input.GetKeyDown(KeyCode.F)&&Vector3.Distance(sim.player.position,sim.doll.position)<4)SetMode(Mode==CompanionMode.Follow?CompanionMode.Routine:CompanionMode.Follow);
  if(Input.GetKeyDown(KeyCode.B)){if(Seated)Stand();else{var bench=NearestBench(3.2f);if(!Sit(bench))Tell("Find a nearby bench to rest.");}}
  if(Input.GetKeyDown(KeyCode.R)||sim.player.position.y<-5)ReturnToPath();
 }
 public ParkBench NearestBench(float range){ParkBench nearest=null;float best=range;if(benches==null)return null;foreach(var bench in benches){float d=Vector3.Distance(sim.player.position,bench.transform.position);if(d<best){best=d;nearest=bench;}}return nearest;}
 public bool LookingAtBench(){var b=NearestBench(3.2f);return b&&Vector3.Dot(sim.view.transform.forward,(b.SeatPosition-sim.view.transform.position).normalized)>.5f;}
 public ParkBench CurrentBench {get;private set;}
 public bool Sit(ParkBench bench){
  if(Seated||!bench||Vector3.Distance(sim.player.position,bench.transform.position)>3.2f||Vector3.Distance(sim.doll.position,bench.SeatPosition)>5)return false;
  if(sim.handling.Held)sim.handling.PutDown();previousMode=Mode;StandPosition=sim.doll.position;CurrentBench=bench;Seated=true;
  sim.handling.BeginSeat(bench);sim.state.sharedRests++;Tell("Doll is sitting. You can move around her.");sim.Save();return true;
 }
 public bool SitReleased(ParkBench bench,Vector3 stand){if(Seated||!bench)return false;previousMode=Mode;StandPosition=stand;CurrentBench=bench;Seated=true;sim.handling.BeginSeat(bench);sim.Save();return true;}
 public ParkBench ReleaseBench(Vector3 position){if(benches==null)return null;ParkBench nearest=null;float best=1.1f;foreach(var b in benches){Vector3 delta=position-b.SeatPosition;float distance=new Vector2(delta.x,delta.z).magnitude;if(distance<best&&delta.y>-.65f&&delta.y<1.8f&&Vector3.Dot(delta,b.Facing)>-.2f){nearest=b;best=distance;}}return nearest;}
 public void Stand(){if(!Seated)return;Seated=false;CurrentBench=null;sim.handling.EndSeat(StandPosition);SetMode(previousMode);}
 public void ReturnToPath(){if(sim.playerSeat&&sim.playerSeat.Seated)sim.playerSeat.Stand();if(sim.handling&&sim.handling.Held)sim.handling.PutDown();if(Seated)Stand();var cc=sim.player.GetComponent<CharacterController>();cc.enabled=false;sim.player.position=SpawnPosition;sim.player.rotation=Quaternion.identity;sim.ResetLook();cc.enabled=true;Tell("Returned to the park entrance.");}
 void Tell(string text){message=text;messageUntil=Time.time+4;}
 void OnGUI(){
  if(sim.wheel)return;
  GUI.skin.label.fontSize=18;
  if(Time.time<messageUntil)GUI.Label(new Rect(25,115,Screen.width-50,45),message);
  if(!sim.Talking){string prompt=Seated?"E / B · Stand up":LookingAtBench()?"E / B · Rest on bench":sim.CanTalk()?"E · Talk to Doll     F · Walk together":"";GUI.Label(new Rect(Screen.width/2-200,Screen.height*.75f,500,35),prompt);}
  else{float x=Screen.width*.18f,w=Screen.width*.64f,y=Screen.height*.57f-70;GUI.Box(new Rect(x-20,y-10,w+40,65),"");string[] labels={"Walk with me","Wait here","Return to routine"};for(int i=0;i<3;i++)if(GUI.Button(new Rect(x+i*w/3,y,w/3-5,40),labels[i])){SetMode((CompanionMode)new[]{1,2,0}[i]);sim.CloseConversation();}}
 }
}

