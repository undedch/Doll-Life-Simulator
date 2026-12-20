using UnityEngine;

public partial class DollRps {
 float pokeAt=-100,raisedAt=-100,slapAt=-100,nextPokeVoice,handWeight;
 int cheekSide;
 Vector2 impact;
 Transform knuckle;
 Vector3 renderedPalm;
 bool palmReady;

 internal void CachePalm(){
  if(!sim||!sim.motion||!sim.motion.rightHand)return;
  if(!knuckle)knuckle=Find("Bip001 R Finger2");
  var h=sim.motion.rightHand;
  renderedPalm=knuckle?Vector3.Lerp(h.position,knuckle.position,.9f):h.position;
  palmReady=true;
 }
 float PokeAge=>Time.unscaledTime-pokeAt;
 float RaiseAge=>Time.unscaledTime-raisedAt;
 float SlapAge=>Time.unscaledTime-slapAt;
 internal bool Gesturing=>PokeAge<.65f||RaiseAge<3.6f||handWeight>.001f;
 internal float GestureBlink=>100*Ease(Mathf.Min(PokeAge/.075f,(.32f-PokeAge)/.18f));
 internal bool Offered=>RaiseAge>=.35f&&RaiseAge<3.6f&&slapAt<raisedAt;
 Vector2 Project(Vector3 point){
  var p=sim.view.WorldToScreenPoint(point);return new Vector2(p.x,Screen.height-p.y);
 }
 internal Vector2 Cheek(int side){
  var m=sim.motion;
  var a=Project(m.leftEye.position);var b=Project(m.rightEye.position);
  var axis=(a-b).normalized;if(axis.x<0)axis=-axis;
  return (a+b)*.5f+axis*(side*sim.patting.HeadRadius.x*.43f)+new Vector2(-axis.y,axis.x)*sim.patting.HeadRadius.y*.32f;
 }
 internal Vector2 Palm()=>Project(palmReady?renderedPalm:sim.motion.rightHand.position);
 bool VisiblePoint(Vector3 target){
  var cam=sim.view;var ray=target-cam.transform.position;
  if(ray.magnitude>6.5f||cam.WorldToScreenPoint(target).z<=0)return false;
  foreach(var hit in Physics.RaycastAll(cam.transform.position,ray.normalized,ray.magnitude-.12f,~0,QueryTriggerInteraction.Ignore))
   if(!hit.transform.IsChildOf(sim.doll)&&!hit.transform.IsChildOf(sim.player))return false;
  return true;
 }
 internal bool TapGesture(Vector2 p){
  if(sim.ControlsBlocked||Active||sim.commands.PlayerVisible||sim.handling.IsInMotion)return false;
  var m=sim.motion;var now=Time.unscaledTime;
  float radius=sim.patting.HeadRadius.x;
  var toward=(sim.view.transform.position-m.head.position).normalized;
  if(Vector3.Dot(sim.doll.forward,toward)<.12f)return false;
  if(Offered&&Vector2.Distance(p,Palm())<=Mathf.Max(22*PortraitUI.Scale,radius*.72f)&&VisiblePoint(renderedPalm)){
   slapAt=now;impact=Palm();sim.mood.Enjoy(3);sim.remarks?.Interact();
   sim.audioFx.PlayUi(sim.audioFx.confirm);return true;
  }
  if(RaiseAge<3.6f||handWeight>.01f)return Vector2.Distance(p,Palm())<Mathf.Max(22*PortraitUI.Scale,radius*.72f);
  if(!sim.state.maskVisible&&m.leftEye&&m.rightEye){
   int side=p.x<sim.patting.HeadPoint.x?-1:1;
   if(Vector2.Distance(p,Cheek(side))<=Mathf.Max(9*PortraitUI.Scale,radius*.38f)&&VisiblePoint(m.head.position)){
    if(PokeAge<.4f)return true;
    pokeAt=now;cheekSide=side;impact=p;sim.remarks?.Interact();sim.mood.Enjoy(1);
    if(now>nextPokeVoice&&sim.audioFx.Cue(DollAudio.Tickle))nextPokeVoice=now+45;
    return true;
   }
  }
  float reach=Mathf.Max(16*PortraitUI.Scale,radius*.58f);
  if(localPalm.sqrMagnitude>.5f&&((Vector2.Distance(p,Palm())<reach&&VisiblePoint(renderedPalm))||
     (Vector2.Distance(p,Project(m.leftHand.position))<reach&&VisiblePoint(m.leftHand.position)))){
   raisedAt=now;sim.remarks?.Interact();return true;
  }
  return false;
 }
 void GesturePose(){
  if(!Gesturing)return;
  var m=sim.motion;
  if(sim.ControlsBlocked||sim.handling.IsInMotion){raisedAt=pokeAt=-100;handWeight=0;UpdateCuff(0);return;}
  if(PokeAge<.65f){
   float lean=Ease(PokeAge/.12f)*Ease((.65f-PokeAge)/.48f);
   var cam=sim.view.transform;
   m.head.rotation=Quaternion.AngleAxis(10*cheekSide*lean,cam.forward)*Quaternion.AngleAxis(-7*cheekSide*lean,cam.up)*m.head.rotation;
  }
  if(RaiseAge>=3.6f&&handWeight<=0)return;
  bool hit=slapAt>=raisedAt;
  float age=RaiseAge;
  handWeight=Ease(age/.42f)*Ease((hit?.72f-SlapAge:3.6f-age)/.44f);
  if(hit&&SlapAge>=.72f)raisedAt=-100;
  float w=handWeight;
  UpdateCuff(w);
  if(w<=0)return;
  Vector3 up=Vector3.up,front=sim.doll.forward,outside=sim.doll.right;
  if(Vector3.Dot(m.rightArm.position-m.leftArm.position,outside)<0)outside=-outside;
  float recoil=hit?Mathf.Sin(Mathf.Min(1,SlapAge/.32f)*Mathf.PI):0;
  float sway=.06f*Mathf.Sin(age*4);
  Aim(m.rightArm,m.rightForearm,outside*.64f+front*.66f-up*(.56f+.16f*recoil),w);
  Aim(m.rightForearm,m.rightHand,up+front*(.42f-.48f*recoil)+outside*sway,w);
  var normal=(sim.view.transform.position-m.rightHand.position).normalized;
  var basis=Quaternion.LookRotation(localPalm,localForward);
  var target=Quaternion.LookRotation(normal,up+outside*(.09f+sway));
  m.rightHand.rotation=Quaternion.Slerp(m.rightHand.rotation,target*Quaternion.Inverse(basis),w);
  foreach(var f in fingers){
   float spread=f.segment==0&&f.digit>0?(2.5f-f.digit)*4:0;
   var pose=f.rest*Quaternion.AngleAxis(spread,f.spreadAxis);
   f.bone.localRotation=Quaternion.Slerp(f.bone.localRotation,pose,w);
  }
 }
 void GestureFx(){
  if(!sim||sim.ControlsBlocked||Event.current.type!=EventType.Repaint)return;
  bool palm=Offered;float age=Mathf.Min(PokeAge,SlapAge);
  if(!palm&&age>.38f)return;
  var center=palm?Palm():impact;
  float t=palm?.5f+.5f*Mathf.Sin(RaiseAge*6):age/.38f;
  float scale=PortraitUI.Scale;
  var old=GUI.color;var matrix=GUI.matrix;
  GUI.color=DollMenuTheme.Ink(palm?.55f+.35f*t:1-t);
  for(int i=0;i<8;i++){
   GUIUtility.RotateAroundPivot(i*45,center);
   float r=palm?Mathf.Max(16*scale,sim.patting.HeadRadius.x*.6f)+4*t*scale:(8+26*t)*scale;
   GUI.DrawTexture(new Rect(center.x-scale,center.y-r,2*scale,(palm?4:9)*scale),Texture2D.whiteTexture);
   GUI.matrix=matrix;
  }
  GUI.color=old;
 }
}
