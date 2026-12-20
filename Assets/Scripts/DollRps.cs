using System;
using System.Collections.Generic;
using UnityEngine;
[DefaultExecutionOrder(170)]
public partial class DollRps:MonoBehaviour {
 public DollLife sim;public bool IsOpen {get;private set;}public bool Active=>IsOpen||PoseBlend>.001f||CameraBlend>.001f;public float CameraBlend {get;private set;}public float PoseBlend {get;private set;}public bool Counting {get;private set;}public int DollChoice {get;private set;}=-1;public int PlayerChoice {get;private set;}=-1;public int Wins {get;private set;}public int Losses {get;private set;}public int Draws {get;private set;}
 public bool MatchOver {get;private set;}public int MatchWinner {get;private set;}public float ReactionWeight {get;private set;}public bool Reacting=>ReactionWeight>.001f||Time.unscaledTime<reactionEnd;float reactionStart,reactionEnd,opened,nextChoiceAt;SkinnedMeshRenderer face;int smile=-1,eye=-1;
 public Vector3 PalmDirection=>sim.motion.rightHand.TransformDirection(localPalm);public Func<int> OpponentChoice;public int FingerBones=>fingers.Count;public string Result {get;private set;}="Choose your hand";public float FingerCurl {get;private set;}float started,curl;GUIStyle button,label,panel;readonly System.Random random=new System.Random();
 class Finger {public Transform bone;public Quaternion rest;public Vector3 axis,spreadAxis;public int digit,segment;public float amount;}
 bool cameraCaptured;Vector3 cameraHomeWorld,cameraHomeLocal,front;Quaternion cameraHomeRotation,cameraHomeLocalRotation,playerHomeRotation;float cameraHomeFov;
 public bool UsesUploadedMotion=>uploaded&&uploaded.gestures[0].frames?.Length==141;RpsUploadedMotion uploaded;
 int sad=-1, brows=-1, surprised=-1;
 static float Ease(float t)=>Mathf.SmoothStep(0,1,t);
 void Expression(int index,float value){if(face&&index>=0)face.SetBlendShapeWeight(index,value);}
 readonly List<Finger> fingers=new List<Finger>();Vector3 localForward,localPalm;
 public void Initialize(DollLife owner){sim=owner;sim.motion.minigame=this;uploaded=Resources.Load<RpsUploadedMotion>("RpsUploadedMotion");foreach(var skin in sim.model.GetComponentsInChildren<SkinnedMeshRenderer>(true))if(skin.name=="Face")face=skin;if(face){
 sad=face.sharedMesh.GetBlendShapeIndex("EB_Sad");
 brows=face.sharedMesh.GetBlendShapeIndex("EB_Up");
 surprised=face.sharedMesh.GetBlendShapeIndex("Mouth_O");
 smile=face.sharedMesh.GetBlendShapeIndex("Mouth_Smile01");eye=face.sharedMesh.GetBlendShapeIndex("Eye_Close");}OpponentChoice=()=>random.Next(3);var m=sim.motion;Transform index=Find("Bip001 R Finger1"),pinky=Find("Bip001 R Finger4");if(!index||!pinky)return;Vector3 forward=(index.GetChild(0).position-index.position).normalized;Vector3 palm=-Vector3.Cross(index.position-pinky.position,forward).normalized;localForward=m.rightHand.InverseTransformDirection(forward);localPalm=m.rightHand.InverseTransformDirection(palm);
 foreach(var bone in m.bones){string prefix="Bip001 R Finger";if(!bone.name.StartsWith(prefix)||bone.name.EndsWith("Nub"))continue;string digits=bone.name.Substring(prefix.Length);if(digits.Length==0||digits[0]<'0'||digits[0]>'4')continue;int i=Array.IndexOf(m.bones,bone);Vector3 direction=bone.childCount>0?(bone.GetChild(0).position-bone.position).normalized:forward;Vector3 axis=bone.InverseTransformDirection(Vector3.Cross(direction,palm).normalized);fingers.Add(new Finger{bone=bone,rest=m.rotations[i],axis=axis,spreadAxis=bone.InverseTransformDirection(palm),digit=digits[0]-'0',segment=digits.Length-1});}
 }
 Transform Find(string name){foreach(var b in sim.motion.bones)if(b.name==name)return b;return null;}
 public bool Open(){if(sim.handling.IsInMotion||Vector3.Distance(sim.doll.position,sim.player.position)>5)return false;if(sim.commands.IsOpen)sim.CloseConversation();CaptureCamera();sim.FaceDoll();sim.view.transform.SetPositionAndRotation(cameraHomeWorld,cameraHomeRotation);IsOpen=true;opened=Time.unscaledTime;NewMatch();return true;}
 Texture2D intro;
 float introStart;
 internal bool CardIntro=>sim&&sim.wheel&&sim.wheel.Matching&&intro&&Time.unscaledTime-introStart<1.8f;
 internal void StartCardIntro(){
  if(!intro)intro=Resources.Load<Texture2D>("TrialSequence");
  introStart=Time.unscaledTime;
 }
 internal bool IntroVisible=>CardIntro||(IsOpen&&intro&&Time.unscaledTime-introStart<1.8f);
 void DrawIntro(){
  if(!IntroVisible||Event.current.type!=EventType.Repaint)return;
  int frame=Mathf.Clamp((int)((Time.unscaledTime-introStart)*30),0,53);
  float w=Mathf.Min(Screen.width*.64f,Screen.height*.36f),h=w*405/480;
  var dest=new Rect((Screen.width-w)*.5f,Screen.height*.53f-h*.5f,w,h);
  var uv=new Rect((frame%8+.002f)/8,(7-frame/8+.002f)/8,.996f/8,.996f/8);
  var depth=GUI.depth;var tint=GUI.color;
  GUI.depth=-90;GUI.color=Color.white;
  GUI.DrawTextureWithTexCoords(dest,intro,uv,true);
  GUI.color=tint;GUI.depth=depth;
 }
 internal const string Announce="BattleNarrator_TrialReady", Accept="Battle_Intro_002";
 internal const string Mission="GreatTemple_B_Mission_001";
 internal const string Stronger="GrowUp_LevelUp_001";
 internal bool nextMission,nextStronger;
 internal const string Defeat="GreatTemple_B_Craft_GreatSuccess_001";
 internal const string Challenge="Battle_SSE_002", Victory="Battle_Victory_001";
 internal Func<string> FirstReply=()=>UnityEngine.Random.Range(0,3)==0?Challenge:Accept;
 AudioClip announcement,acceptance;
 bool firstChoice;
 void UpdateSpeech(){
  if(!IsOpen||!sim.audioFx||sim.audioFx.Muted){announcement=acceptance=null;firstChoice=false;return;}
  if(MatchOver&&MatchWinner==-1&&Reacting)return;
  if(announcement){
   if(sim.audioFx.PlayVoice(announcement))announcement=null;
  }else if(acceptance&&sim.audioFx.PlayVoice(acceptance))acceptance=null;
 }
 public void NewMatch(){if(Reacting)return;if(sim.audioFx)sim.audioFx.EndDefeatLine();Wins=Losses=Draws=0;MatchOver=false;MatchWinner=0;Counting=false;DollChoice=PlayerChoice=-1;Result="First to two wins";nextChoiceAt=0;
  if(!intro)intro=Resources.Load<Texture2D>("TrialSequence");
  introStart=Time.unscaledTime;
  firstChoice=true;
  announcement=Resources.Load<AudioClip>("InteractionAudio/"+Announce);
  acceptance=null;
  UpdateSpeech();
 }
 public bool Choose(int choice){if(!IsOpen||Counting||MatchOver||Time.unscaledTime<nextChoiceAt||choice<0||choice>2)return false;if(firstChoice){
   firstChoice=false;
   acceptance=Resources.Load<AudioClip>("InteractionAudio/"+FirstReply());
   UpdateSpeech();
  }
  PlayerChoice=choice;DollChoice=Mathf.Clamp(OpponentChoice(),0,2);started=Time.unscaledTime;Counting=true;Result="Rock…";if(sim.audioFx)sim.audioFx.PlayUi(sim.audioFx.confirm);return true;}
 public static int Outcome(int player,int doll)=>player==doll?0:((player-doll+3)%3==1?1:-1);
 public void Close(){IsOpen=false;UpdateSpeech();Counting=false;reactionEnd=0;}
 void Update(){UpdateSpeech();CameraBlend=Mathf.MoveTowards(CameraBlend,IsOpen?1:0,Time.unscaledDeltaTime/(IsOpen?.7f:.55f));float age=Time.unscaledTime-reactionStart;float reactionTarget=IsOpen&&Time.unscaledTime<reactionEnd?Mathf.SmoothStep(0,1,Mathf.Min(age/.4f,(reactionEnd-Time.unscaledTime)/.5f)):0;ReactionWeight=Mathf.MoveTowards(ReactionWeight,reactionTarget,Time.unscaledDeltaTime*4);PoseBlend=Mathf.MoveTowards(PoseBlend,IsOpen?1:0,Time.unscaledDeltaTime/(IsOpen?.4f:.45f));if(Counting){float t=Time.unscaledTime-started;Result=t<1?"Rock…":t<2?"Paper…":"Scissors…";if(t>=3){Counting=false;sim.mood.Enjoy(2);int result=Outcome(PlayerChoice,DollChoice);if(result==0)Draws++;else if(result>0)Wins++;else Losses++;nextChoiceAt=started+4.67f;Result=(result==0?"Tie — replay":result>0?"You win the round":"Doll wins the round")+" · "+new[]{"Rock","Paper","Scissors"}[DollChoice];if(Wins==2||Losses==2){MatchOver=true;MatchWinner=Losses==2?1:-1;Result=MatchWinner==1?"Doll wins the match!":"You win the match!";if(MatchWinner==1){
    acceptance=Resources.Load<AudioClip>("InteractionAudio/"+(nextStronger?Stronger:Victory));nextStronger=!nextStronger;
    UpdateSpeech();
   }else {
    acceptance=Resources.Load<AudioClip>("InteractionAudio/"+(nextMission?Mission:Defeat));
    nextMission=!nextMission;
   }
   reactionStart=Time.unscaledTime;reactionEnd=reactionStart+2.5f;}}}if(IsOpen&&Input.GetKeyDown(KeyCode.Escape))Close();}
 Mesh cuff,originalBody;
 void OnDestroy(){if(cuff)Destroy(cuff);}
 void UpdateCuff(float weight){
    var skin=sim.appearance.defaultBody;
    if(!skin)return;
    if(weight<=0){
        if(cuff && skin.sharedMesh==cuff)skin.sharedMesh=originalBody;
        return;
    }
    if(!originalBody){
        originalBody=skin.sharedMesh;
        cuff=RpsCuff.Create(skin,sim.motion.rightForearm,sim.motion.rightHand);
    }
    if(!cuff)return;
    if(skin.sharedMesh!=cuff)skin.sharedMesh=cuff;
    skin.SetBlendShapeWeight(cuff.blendShapeCount-1,100*Ease(weight));
 }
 class Limb {
  public float roll; public Transform upper,lower,hand,thigh,shin,foot;
  public Transform[] digit=new Transform[15];
 }
 Limb right,left;
 Limb BindSide(bool r){
  var m=sim.motion;
  var a=new Limb{upper=r?m.rightArm:m.leftArm,lower=r?m.rightForearm:m.leftForearm,hand=r?m.rightHand:m.leftHand,
   thigh=r?m.rightThigh:m.leftThigh,shin=r?m.rightCalf:m.leftCalf,foot=r?m.rightFoot:m.leftFoot};
  for(int j=0;j<15;j++)a.digit[j]=Find("Bip001 "+(r?"R":"L")+" Finger"+(j/3)+(j%3==0?"":(j%3).ToString()));
  return a;
 }
 static void Aim(Transform bone,Transform end,Vector3 direction,float weight){
  if(!bone||!end||direction.sqrMagnitude<1e-10f)return;
  var q=Quaternion.FromToRotation(end.position-bone.position,direction);
  bone.rotation=Quaternion.Slerp(Quaternion.identity,q,weight)*bone.rotation;
 }
 public Quaternion HeadDelta {get;private set;}=Quaternion.identity;

 void Plant(Limb leg,Vector3 ankle,Quaternion rotation,Vector3 bend,float weight){
  Vector3 root=leg.thigh.position;
  float a=Vector3.Distance(root,leg.shin.position), b=Vector3.Distance(leg.shin.position,leg.foot.position);
  Vector3 d=ankle-root;
  float distance=Mathf.Clamp(d.magnitude,.01f,a+b-.0001f);
  d.Normalize();
  float x=(a*a-b*b+distance*distance)/(2*distance);
  Vector3 pole=Vector3.ProjectOnPlane(bend,d).normalized;
  Vector3 knee=root+d*x+pole*Mathf.Sqrt(Mathf.Max(0,a*a-x*x));
  Aim(leg.thigh,leg.shin,knee-root,weight);
  Aim(leg.shin,leg.foot,ankle-leg.shin.position,weight);
  leg.foot.rotation=Quaternion.Slerp(leg.foot.rotation,rotation,weight);
 }
 void LateUpdate(){
  UpdateCamera();
  if(sim&&!Active){GesturePose();CachePalm();}
  if(!sim||!Active||!UsesUploadedMotion)return;
  UpdateCuff(PoseBlend);
  if(right==null){right=BindSide(true);left=BindSide(false);}
  float t=DollChoice<0?0:Time.unscaledTime-started;
  int clip=Mathf.Max(0,DollChoice);
  var frames=uploaded.gestures[clip].frames;
  float frame=Mathf.Clamp(t*30,0,frames.Length-1);
  int i=(int)frame;
  var a=frames[i];var b=frames[Mathf.Min(i+1,frames.Length-1)];
  float u=frame-i;
  var m=sim.motion;
  float blend=Ease(PoseBlend);
  var basis=sim.doll.rotation;
  Quaternion World(Quaternion x,Quaternion y)=>basis*Quaternion.Slerp(Quaternion.identity,Quaternion.Slerp(x,y,u),blend)*Quaternion.Inverse(basis);
  Vector3 Dir(Vector3 x,Vector3 y)=>basis*Vector3.Lerp(x,y,u);
  float elapsed=t-3;
  float win=MatchWinner==1?ReactionWeight:0, loss=MatchWinner==-1?ReactionWeight:0;
  float surprise=DollChoice>=0&&!Counting&&PlayerChoice==DollChoice?Ease(elapsed/.22f)*Ease((.95f-elapsed)/.52f):0;
  float after=Ease((t-4.15f)/.55f)*blend;
  var head=m.head.rotation;var neck=m.neck.rotation;var spine=m.spine.rotation;
  var lf=m.leftFoot.rotation;var rf=m.rightFoot.rotation;
  Vector3 center=(m.leftFoot.position+m.rightFoot.position)*.5f;
  Vector3 shift=Dir(a.hip,b.hip);
  shift.y=shift.y*.42f-.008f;
  shift.z*=.65f;shift.x*=.65f;
  m.hips.position+=shift*blend;
  m.hips.rotation=World(a.pelvis,b.pelvis)*m.hips.rotation;
  m.spine.rotation=Quaternion.Slerp(World(a.pelvis,b.pelvis),World(a.chest,b.chest),.32f)*spine;
  m.neck.rotation=World(a.neck,b.neck)*neck;
  m.head.rotation=Quaternion.AngleAxis((loss*17-win*7)*after,sim.doll.right)*World(a.head,b.head)*head;
  HeadDelta=m.head.rotation*Quaternion.Inverse(head);

  float clearance=blend*(.008f+Mathf.Max(0,-shift.y)*.57f);
  foreach(var bone in m.bones){
   string n=bone.name;
   if(n.StartsWith("Bone_Out_Skirt_F",StringComparison.Ordinal)){
    if(n.EndsWith("_00",StringComparison.Ordinal))bone.position+=sim.doll.forward*(clearance*.68f);
    if(n.EndsWith("_01",StringComparison.Ordinal))bone.position+=sim.doll.forward*(clearance*.65f+.005f*blend);
   }else if(n.StartsWith("Bone_Skirt_F",StringComparison.Ordinal)&&n.EndsWith("_01",StringComparison.Ordinal)){
    bone.position+=sim.doll.forward*clearance;
   }
  }
  void Apply(Limb arm,RpsUploadedMotion.Side x,RpsUploadedMotion.Side y,Quaternion foot){
   float sign=arm==right?1:-1;
   Vector3 outward=sim.doll.right*sign;
   Vector3 bend=sim.doll.forward+outward*.09f+Dir(x.thigh-x.shin,y.thigh-y.shin)*.35f;
   Plant(arm,center+outward*.07f,foot,bend,blend);
   arm.upper.parent.rotation=World(x.shoulder,y.shoulder)*arm.upper.parent.rotation;
   float show=Ease((t-2.36f)/.42f)*Ease((4.43f-t)/.34f);
   float lift=arm==right?show:0;
   Vector3 offset=outward*(.036f+.018f*lift);
   Aim(arm.upper,arm.lower,Dir(x.upper,y.upper)+offset+Vector3.up*(.095f*lift),blend);
   Aim(arm.lower,arm.hand,Dir(x.lower,y.lower)+outward*.016f+Vector3.up*(.052f*lift),blend);
   Vector3 forward=arm.digit[6].position-arm.hand.position;
   Vector3 across=arm.digit[3].position-arm.digit[12].position;
   var from=Quaternion.LookRotation(forward,across);
   var to=Quaternion.LookRotation(Dir(x.forward,y.forward),Dir(x.across,y.across));
   var target=to*Quaternion.Inverse(from)*arm.hand.rotation;
   var correction=Quaternion.identity;
   if(arm==right){
    var toward=(sim.view.transform.position-arm.hand.position).normalized;
    correction=Quaternion.Slerp(Quaternion.identity,Quaternion.FromToRotation(target*localPalm,toward),lift*.84f);
    target=correction*target;
   }
   Vector3 axis=(arm.hand.position-arm.lower.position).normalized;
   float twist=Vector3.SignedAngle(Vector3.ProjectOnPlane(across,axis),Vector3.ProjectOnPlane(Dir(x.across,y.across),axis),axis);
   arm.roll=Mathf.MoveTowards(arm.roll,Mathf.Clamp(twist*.28f,-38,38),Time.unscaledDeltaTime*175);
   arm.lower.rotation=Quaternion.AngleAxis(arm.roll*blend,axis)*arm.lower.rotation;
   arm.hand.rotation=Quaternion.Slerp(arm.hand.rotation,target,blend);
   for(int j=0;j<15;j++){
    var finger=arm.digit[j];
    Vector3 direction=correction*Dir(x.digits[j],y.digits[j]);
    if(j<3&&arm==right&&clip==0)direction=Vector3.Slerp(direction,(arm.digit[12].position-arm.digit[3].position).normalized*direction.magnitude,lift*.84f);
    if(finger&&finger.childCount>0)Aim(finger,finger.GetChild(0),direction,blend);
   }
  }
  Apply(right,a.r,b.r,rf);Apply(left,a.l,b.l,lf);
  float total=0;
  foreach(var f in fingers)total+=uploaded.Curl(clip,f.digit,f.segment,t)*(f.digit==0?35:f.segment==0?65:85);
  FingerCurl=total/fingers.Count;
  float blink=Ease((elapsed-.06f)/.08f)*Ease((.29f-elapsed)/.15f);
 Expression(smile,blend*win*68);
 Expression(eye,blend*Mathf.Max(86*blink,win*24+loss*35));
 Expression(sad,blend*loss*74);
 Expression(brows,blend*(surprise*64+win*25));
 Expression(surprised,blend*surprise*36);
 }
 void CaptureCamera(){if(cameraCaptured)return;cameraCaptured=true;cameraHomeWorld=sim.view.transform.position;cameraHomeRotation=sim.view.transform.rotation;cameraHomeLocal=sim.view.transform.localPosition;cameraHomeLocalRotation=sim.view.transform.localRotation;playerHomeRotation=sim.player.rotation;cameraHomeFov=sim.view.fieldOfView;front=cameraHomeWorld-sim.doll.position;front.y=0;front=front.sqrMagnitude>.01f?front.normalized:sim.doll.forward;}
 void UpdateCamera(){if(!cameraCaptured)return;if(!IsOpen&&CameraBlend<=0){sim.player.rotation=playerHomeRotation;sim.view.transform.localPosition=cameraHomeLocal;sim.view.transform.localRotation=cameraHomeLocalRotation;sim.view.fieldOfView=cameraHomeFov;sim.SyncViewPitch();cameraCaptured=false;return;}Vector3 anchor=sim.motion.hips.position+Vector3.up*.12f;Vector3 target=anchor+front*2.48f+Vector3.up*.45f;Vector3 delta=target-anchor;float distance=delta.magnitude;foreach(var hit in Physics.SphereCastAll(anchor,.13f,delta.normalized,distance,~0,QueryTriggerInteraction.Ignore))if(!hit.transform.IsChildOf(sim.doll)&&!hit.transform.IsChildOf(sim.player)&&hit.distance>.35f)distance=Mathf.Min(distance,Mathf.Max(.4f,hit.distance-.08f));target=anchor+delta.normalized*distance;Quaternion rotation=Quaternion.LookRotation(anchor-target,Vector3.up);float weight=Mathf.SmoothStep(0,1,CameraBlend);sim.view.transform.position=Vector3.Lerp(cameraHomeWorld,target,weight);sim.view.transform.rotation=Quaternion.Slerp(cameraHomeRotation,rotation,weight);sim.view.fieldOfView=Mathf.Lerp(cameraHomeFov,45,weight);} void Line(Vector2 a,Vector2 b,Color color,float width=1.5f){var old=GUI.matrix;GUI.matrix=old*Matrix4x4.TRS(a,Quaternion.Euler(0,0,Mathf.Atan2(b.y-a.y,b.x-a.x)*Mathf.Rad2Deg),Vector3.one);Color c=GUI.color;GUI.color=color;GUI.DrawTexture(new Rect(0,-width/2,(b-a).magnitude,width),Texture2D.whiteTexture);GUI.color=c;GUI.matrix=old;}
 void ChoiceBackdrop(Vector2 p,Color ink,float alpha){Matrix4x4 previous=GUI.matrix;Color old=GUI.color;GUI.matrix=previous*Matrix4x4.TRS(p,Quaternion.Euler(0,0,45),Vector3.one);GUI.color=new Color(DollMenuTheme.Panel.r,DollMenuTheme.Panel.g,DollMenuTheme.Panel.b,DollMenuTheme.Panel.a*alpha);GUI.DrawTexture(new Rect(-32,-32,64,64),Texture2D.whiteTexture);GUI.color=ink;GUI.DrawTexture(new Rect(-32,-32,64,1.5f),Texture2D.whiteTexture);GUI.DrawTexture(new Rect(-32,30.5f,64,1.5f),Texture2D.whiteTexture);GUI.DrawTexture(new Rect(-32,-32,1.5f,64),Texture2D.whiteTexture);GUI.DrawTexture(new Rect(30.5f,-32,1.5f,64),Texture2D.whiteTexture);GUI.color=old;GUI.matrix=previous;} bool DiamondChoice(Vector2 p,int icon,string title,bool enabled,float opening){var old=GUI.matrix;float scale=.65f+.35f*opening;GUI.matrix=old*Matrix4x4.TRS(p,Quaternion.Euler(0,0,(1-opening)*35),new Vector3(scale,scale,1))*Matrix4x4.Translate(-p);Color ink=DollMenuTheme.Ink((enabled?1:.3f)*opening);if(icon<3){ChoiceBackdrop(p,ink,(enabled?1:.3f)*opening);RpsHandIcon.Draw(icon,p,ink);}else {Line(p+new Vector2(-12,0),p+new Vector2(12,0),ink,2);Line(p+new Vector2(12,0),p+new Vector2(4,-8),ink,2);}
 label.normal.textColor=ink;if(icon>=3)GUI.Label(new Rect(p.x-65,p.y+41,130,44),title,label);bool click=GUI.Button(new Rect(p.x-46,p.y-46,92,92),GUIContent.none,GUIStyle.none)&&enabled;GUI.matrix=old;return click;}
 public bool SelectChoice(int choice){if(MatchOver){if(Reacting)return false;NewMatch();}return Choose(choice);}
 void OnGUI(){if(!IsOpen){if(CardIntro)DrawIntro();else GestureFx();return;}DrawIntro();using(var scale=new PortraitUI.Scope(1.04f)){if(label==null)label=new GUIStyle(GUI.skin.label){font=sim.uiFont,fontSize=24,alignment=TextAnchor.MiddleCenter,wordWrap=false};int depth=GUI.depth;GUI.depth=-75;float width=Screen.width/(PortraitUI.Scale*1.04f),height=Screen.height/(PortraitUI.Scale*1.04f),open=1-Mathf.Pow(1-Mathf.Clamp01((Time.unscaledTime-opened)/.34f),3);Rect score=new Rect(12,height-245,width-24,36);string tally="Shunin "+Wins+"  —  "+Losses+" Doll";label.normal.textColor=new Color(0,0,0,.95f*open);GUI.Label(new Rect(score.x+2,score.y+3,score.width,score.height),tally,label);label.normal.textColor=DollMenuTheme.Ink(open);GUI.Label(score,tally,label);
 for(int i=0;i<3;i++){Vector2 p=new Vector2(width*(.22f+i*.28f),height-(i==1?155:180));if(DiamondChoice(p,i,"",!Counting&&!Reacting&&Time.unscaledTime>=nextChoiceAt&&Time.unscaledTime>=nextChoiceAt,open))SelectChoice(i);}
 Vector2 back=new Vector2(width*.5f,height-55);Color ink=DollMenuTheme.Ink(open);ChoiceBackdrop(back,ink,open);Line(back+new Vector2(12,0),back+new Vector2(-12,0),ink,2);Line(back+new Vector2(-12,0),back+new Vector2(-4,-8),ink,2);Line(back+new Vector2(-12,0),back+new Vector2(-4,8),ink,2);if(GUI.Button(new Rect(back.x-44,back.y-44,88,88),GUIContent.none,GUIStyle.none))Close();GUI.depth=depth;}}
}


