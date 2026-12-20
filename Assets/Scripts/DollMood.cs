using UnityEngine;

[DefaultExecutionOrder(185)]
public class DollMood : MonoBehaviour {
 DollLife sim;
 SkinnedMeshRenderer face;
 int smile,sad,eyelid;
 float warmth,blinkClock,sleepLids;

 static readonly Vector2[] blinkKeys={
  new Vector2(0.000000f,0.000f),
  new Vector2(3.316667f,0.000f),
  new Vector2(4.433333f,0.000f),
  new Vector2(4.800000f,0.000f),
  new Vector2(4.983334f,0.000f),
  new Vector2(4.994444f,0.000f),
  new Vector2(5.000000f,0.001f),
  new Vector2(5.016667f,20.000f),
  new Vector2(5.066667f,80.000f),
  new Vector2(5.083334f,100.000f),
  new Vector2(5.084277f,100.000f),
  new Vector2(5.100000f,87.130f),
  new Vector2(5.150000f,48.520f),
  new Vector2(5.166667f,35.650f),
  new Vector2(5.183333f,22.780f),
  new Vector2(5.188889f,21.827f),
  new Vector2(5.200000f,22.780f),
  new Vector2(8.016667f,22.780f),
  new Vector2(9.516667f,22.780f),
  new Vector2(10.283334f,22.780f),
  new Vector2(10.294444f,22.065f),
  new Vector2(10.300000f,22.780f),
  new Vector2(10.316668f,32.433f),
  new Vector2(10.333334f,42.085f),
  new Vector2(10.400001f,80.695f),
  new Vector2(10.416667f,90.348f),
  new Vector2(10.432496f,100.000f),
  new Vector2(10.433334f,99.999f),
  new Vector2(10.450001f,85.714f),
  new Vector2(10.466667f,71.428f),
  new Vector2(10.516667f,28.571f),
  new Vector2(10.533334f,14.285f),
  new Vector2(10.550000f,0.000f),
  new Vector2(10.566668f,0.308f),
  new Vector2(10.583334f,0.616f),
  new Vector2(10.650001f,1.847f),
  new Vector2(11.550000f,18.470f),
  new Vector2(11.700001f,21.241f),
  new Vector2(11.750001f,22.164f),
  new Vector2(11.766667f,22.472f),
  new Vector2(11.766945f,22.475f),
  new Vector2(11.783334f,22.781f),
  new Vector2(11.800000f,42.085f),
  new Vector2(11.833334f,80.696f),
  new Vector2(11.850000f,100.000f),
  new Vector2(11.866668f,100.000f),
  new Vector2(11.900001f,100.000f),
  new Vector2(11.933334f,100.000f),
  new Vector2(11.950001f,99.999f),
  new Vector2(11.966667f,74.999f),
  new Vector2(12.016667f,0.000f)
 };
 static float Blink(float previous,float time){

  float peak=0;
  for(int i=1;i<blinkKeys.Length;i++){
   Vector2 b=blinkKeys[i];
   if(time>b.x){if(b.x>previous)peak=Mathf.Max(peak,b.y);continue;}
   Vector2 a=blinkKeys[i-1];
   float sample=Mathf.Lerp(a.y,b.y,Mathf.InverseLerp(a.x,b.x,time));

   return 100*Mathf.InverseLerp(23,100,Mathf.Max(sample,peak));
  }
  return 100*Mathf.InverseLerp(23,100,peak);
 }
 float quiet,patTime,joy;
 public int Streak {get;private set;}
 float lastCatch=-100;
 public float Value=>sim.state.happiness;
 public void Init(DollLife owner){
  sim=owner;
  if(!sim.state.hasMood){sim.state.happiness=55;sim.state.hasMood=true;}
  sim.state.happiness=Mathf.Clamp(Value,0,100);
  foreach(var skin in sim.model.GetComponentsInChildren<SkinnedMeshRenderer>(true))
   if(skin.name=="Face"){face=skin;break;}
  if(face){
   eyelid=face.sharedMesh.GetBlendShapeIndex("Eye_Close");
   smile=face.sharedMesh.GetBlendShapeIndex("Mouth_Smile01");
   sad=face.sharedMesh.GetBlendShapeIndex("EB_Sad");
  }
 }
 public void Enjoy(float amount){
  quiet=0;joy=1;
  sim.state.happiness=Mathf.Min(100,Value+amount);
 }
 public void Catch(){
  Streak=Time.unscaledTime-lastCatch<6?Streak+1:1;
  lastCatch=Time.unscaledTime;
  Enjoy(4+Mathf.Min(4,Streak-1));
 }
 public void Miss(){Streak=0;lastCatch=-100;}
 public void Idle(float seconds){
  quiet+=seconds;
  if(quiet>120)sim.state.happiness=Mathf.Max(0,Value-Mathf.Min(seconds,quiet-120)/60);
 }
 void Update(){
  float dt=Time.deltaTime;
  joy=Mathf.MoveTowards(joy,0,dt*.65f);
  if(sim.patting.IsRubbing){
   quiet=0;patTime+=dt;
   if(patTime>=1.25f){Enjoy(2);patTime=0;}
  }else if(sim.handling.Held||sim.rps.Active||sim.commands.IsOpen)quiet=0;
  else Idle(dt);

 }
 void LateUpdate(){
  if(!face)return;
  if(sim.rps.Active||sim.patting.IsActive||sim.patting.IsRubbing){
   warmth=smile>=0?face.GetBlendShapeWeight(smile):0;
   blinkClock=0;
   return;
  }
  float dt=Time.deltaTime;
  bool still=sim.motion.WalkBlend<.08f&&!sim.handling.IsInMotion;
  float previous=blinkClock;
  blinkClock=still?Mathf.Repeat(blinkClock+dt,14.55f):0;
  bool sleeping=sim.remarks&&sim.remarks.Dozing;
  sleepLids=Mathf.MoveTowards(sleepLids,sleeping?100:0,dt*(sleeping?24:105));
  if(eyelid>=0)face.SetBlendShapeWeight(eyelid,Mathf.Max(sim.rps.GestureBlink,Mathf.Max(sleepLids,Mathf.Max(sim.patting.Intensity*98,Blink(previous,blinkClock)))));
  float fondness=Mathf.SmoothStep(0,15,Mathf.InverseLerp(60,100,Value));
  float target=fondness+(32-fondness)*joy;
  warmth=Mathf.Lerp(warmth,target,1-Mathf.Exp(-dt*(target>warmth?5:2.6f)));
  if(smile>=0)face.SetBlendShapeWeight(smile,warmth);
  if(sad>=0)face.SetBlendShapeWeight(sad,Mathf.InverseLerp(47,0,Value)*42*(1-joy));
 }
}


