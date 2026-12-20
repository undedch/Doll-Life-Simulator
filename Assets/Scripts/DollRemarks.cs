using System;
using UnityEngine;


public sealed class DollRemarks : MonoBehaviour {
 internal const string Waves="GreatTemple_B_Touch_004",Murmur="GreatTemple_LevelUp_1to2_001",
  Passing="GreatTemple_A_Touch_004",Magic="GrowUp_StarRankUp_001",Stars="GrowUp_StarRankUp_003",Wood="GrowUp_StarRankUp_004";
 internal static readonly string[] wakeBank={Murmur,Dream,Waves,Wake};
 internal static readonly string[] idleBank={Passing,Magic,Stars,Wood};
 internal static string WakeClip(float mood,int index)=>mood>=80?Reunion:wakeBank[index%wakeBank.Length];
 int wakeIndex;
 bool welcome;float startup;
 public bool Dozing {get;private set;}
 internal float quietSeconds;
 float pendingWake;
 string wakeLine;
 Vector3 pointer;
 internal static int Stage(float seconds)=>seconds>=900?4:seconds>=600?3:seconds>=300?2:seconds>=120?1:0;
 internal static string ReturnLine(float seconds,float mood,int index)=>
  seconds>=14400?Reunion:seconds>=1800&&mood<80?Dream:WakeClip(mood,index);
 void Update(){
  if(!sim||!sim.park||sim.park.routine==null)return;
  bool input=Application.isFocused&&(Input.anyKey||Input.touchCount>0||Input.mouseScrollDelta.y!=0||
    (Input.mousePosition-pointer).sqrMagnitude>4);
  pointer=Input.mousePosition;
  bool involved=sim.patting.IsActive||sim.handling.IsInMotion||sim.rps.Active||sim.commands.AwaitingCommand;
  AdvanceIdle(Time.unscaledDeltaTime,input||involved);
 }
 internal void AdvanceIdle(float dt,bool input){
  var park=sim.park;
  if(input||park.Mode!=CompanionMode.Routine&&!park.Seated)Interact();
  else if(!sim.ControlsBlocked&&!sim.commands.PlayerVisible)quietSeconds+=dt;
  park.routine.idleStage=Stage(quietSeconds);
  Dozing=park.Seated&&quietSeconds>=900;
 }

 internal const string Waiting="GreatTemple_B_Enter_002",HeldLine="GreatTemple_B_HiddenTouch_002";
 internal sealed class Attention {
  float idle,lift,cooldown;
  bool waited,heldSpoken;
  public void Reset(){idle=0;waited=false;}
  public string Tick(float dt,bool interacting,bool lifted,bool nearby){
   cooldown-=dt;
   if(interacting||lifted)Reset();else idle+=dt;
   if(!lifted){lift=0;heldSpoken=false;}else lift+=dt;
   if(lift>=8&&!heldSpoken&&cooldown<=0)return HeldLine;
   if(idle>=300&&!waited&&nearby)return Waiting;
   return null;
  }
  public void Played(string key){
   if(key==HeldLine){heldSpoken=true;cooldown=60;}
   if(key==Waiting)waited=true;
  }
 }
 readonly Attention attention=new();
 internal void Interact(){
  if(Dozing){
   wakeLine=ReturnLine(quietSeconds,sim.mood.Value,wakeIndex);
   pendingWake=Time.unscaledTime+5;Dozing=false;
  }
  quietSeconds=0;attention.Reset();
  if(sim&&sim.park&&sim.park.routine!=null)sim.park.routine.idleStage=0;
 }
 internal const string Sleepy="GreatTemple_A_Touch_005", Pat="AfterPatB", Wake="GreatTemple_B_Enter_001",
  Dream="GreatTemple_B_Touch_003", Reunion="GreatTemple_LevelUp_2to3_001",
  Reflect="GrowUp_StarRankUp_005";
 internal sealed class Timing {
  float now,quietUntil,patTime,afterUntil,shared,still,nextPat,nextDream,nextNight;
  bool togetherSpoken,returned;
  int pats,idleIndex;
  float quietNearby,dreamFollow;

  float sitting,nextSleep,sleepDelay;
  bool sleepySpoken;
  public Timing(long last,long utc){
   returned=last>0&&utc>=last&&utc-last>=TimeSpan.FromHours(4).Ticks;
  }
  public string Tick(float dt,bool blocked,bool rubbing,bool seated,bool together,bool stationary,float distance,bool night){
   now+=dt;
   if(!together||blocked||rubbing)dreamFollow=0;
   quietNearby=!blocked&&!rubbing&&stationary&&!seated&&distance<5?quietNearby+dt:0;
   if(!seated){sleepySpoken=false;sleepDelay=0;}
   if(!seated||blocked||rubbing||!stationary||distance>4)sitting=0;
   else {
    if(sleepDelay==0)sleepDelay=UnityEngine.Random.Range(55f,100f);
    sitting+=dt;
   }
   if(blocked){
    patTime=afterUntil=shared=still=0;
    return null;
   }
   if(!together)togetherSpoken=false;
   if(rubbing){
    patTime+=dt;afterUntil=shared=still=0;
    return null;
   }
   if(patTime>=2.5f&&now>=nextPat&&++pats%2==0)afterUntil=now+3.5f;
   patTime=0;
   shared=together?shared+dt:0;
   still=night&&stationary&&!seated&&distance<5?still+dt:0;
   if(now<quietUntil)return null;
   if(returned&&now>=3&&now<60)return Reunion;
   if(afterUntil>now&&now>=afterUntil-2.6f&&distance<5)return Pat;

   if(dreamFollow>0&&now>=dreamFollow)return Waves;
   if(!togetherSpoken&&shared>=20&&now>=nextDream)return Dream;
   if(!sleepySpoken&&sitting>=sleepDelay&&sitting>0&&now>=nextSleep)return Sleepy;
   if(still>=90&&now>=nextNight)return Reflect;
   if(quietNearby>=165)return idleBank[idleIndex%idleBank.Length];
   return null;
  }
  public void Played(string key){
   quietNearby=0;
   if(key==idleBank[idleIndex%idleBank.Length])idleIndex++;
   if(key==Waves)dreamFollow=0;
   quietUntil=now+35;afterUntil=0;still=0;
   if(key==Reunion)returned=false;
   if(key==Pat)nextPat=now+120;

   if(key==Dream){dreamFollow=now+35;togetherSpoken=true;nextDream=now+600;}
   if(key==Sleepy){sleepySpoken=true;nextSleep=now+900;}
   if(key==Reflect)nextNight=now+1200;
  }
 }
 DollLife sim;
 Timing timing;
 Vector3 last;
 public void Init(DollLife owner){
  sim=owner;last=sim.doll.position;
  long utc=DateTime.UtcNow.Ticks,priorTicks=sim.state.lastSeenUtcTicks;
  timing=new Timing(priorTicks,utc);
  welcome=priorTicks==0||utc-priorTicks<TimeSpan.FromHours(4).Ticks;
 }
 void LateUpdate(){
  if(!sim||!sim.park)return;
  var pos=sim.doll.position;
  float dt=Time.deltaTime;
  bool stationary=dt>0&&(pos-last).sqrMagnitude<.0025f*dt*dt&&sim.motion.WalkBlend<.08f;
  last=pos;
  bool together=sim.park.Seated&&sim.playerSeat.Seated&&sim.park.CurrentBench==sim.playerSeat.Bench;
  var fx=sim.audioFx;
  if(Dozing)return;
  var line=timing.Tick(dt,sim.ControlsBlocked||sim.commands.AwaitingCommand||sim.commands.PlayerVisible||fx.Muted,
   sim.patting.IsRubbing,sim.park.Seated,together,stationary,Vector3.Distance(pos,sim.player.position),
   sim.state.hour>=20||sim.state.hour<5);
  bool busy=sim.ControlsBlocked||sim.commands.AwaitingCommand||sim.commands.PlayerVisible||sim.patting.IsRubbing||fx.Muted;
  var extra=attention.Tick(dt,busy,sim.handling.Lifted,stationary&&Vector3.Distance(pos,sim.player.position)<5);
  if(extra!=null)line=extra;
  startup+=dt;
  if(welcome){
   if(busy||fx.Voice.isPlaying||startup>12)welcome=false;
   else if(startup>=3&&line==null){
    welcome=false;
    line=DollAudio.GreetingKey(DateTime.Now.Hour);
    if(line==Waiting)attention.Played(line);
   }
  }
  if(wakeLine!=null){
   if(Time.unscaledTime>pendingWake||fx.Muted||fx.Voice.isPlaying||sim.commands.AwaitingCommand)wakeLine=null;
   else if(!busy)line=Wake;
  }
  if(line==null||fx.Voice.isPlaying||sim.commands.VisibleCaption!=null)return;
  bool waking=line==Wake;
  string cue=waking?wakeLine:line;
  if(fx.Cue(cue)){
   if(waking){wakeLine=null;if(cue!=Reunion)wakeIndex++;}
   timing.Played(line);attention.Played(line);
  }
 }
}
