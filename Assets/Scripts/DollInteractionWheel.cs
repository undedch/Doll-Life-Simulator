using UnityEngine;



public class DollInteractionWheel : MonoBehaviour {
 public DollLife sim;
 public Texture2D apkSelectionRing;
 public enum Stage { Closed, Opening, Ready, Confirming, Closing }
 public Stage Phase {get;private set;}
 public bool IsOpen=>Phase!=Stage.Closed;
 public bool Ready=>Phase==Stage.Ready;
 public int Selected {get;private set;}
 public bool MorePage {get;private set;}
 float progress;
 int pressed=-1,finger=-1;
 Vector2 down,last;
 bool dragging,swallowRelease;
 ParkBench benchCandidate;bool pickupCandidate,holdGesture;float pickupPressedAt;
 public const float PickupHoldSeconds=.25f; const float BenchHoldSeconds=.4f;
 GUIStyle label,small;
 readonly string[] mainLabels={"Talk","Walk with me","Wait here","Daily routine","Sit down","More"};
 readonly string[] moreLabels={"Pick up","Appearance","Games","Back","Settings","Music"};
 readonly string[] gameLabels={"Rock paper scissors","Match","Back"};
 internal bool GamesPage;
 internal MemoryMatch cards;
 public bool Matching=>cards!=null&&cards.Open;
 public int ItemCount=>GamesPage?gameLabels.Length:MorePage?moreLabels.Length:mainLabels.Length;
 const float WheelEnlargement=1.04f;float WheelScale=>PortraitUI.Scale*WheelEnlargement;float WheelWidth=>Screen.width/WheelScale;float WheelHeight=>Screen.height/WheelScale;bool drawing;float Units=>drawing?1:WheelScale;

 Vector2 anchor;
 float ring;
 public Vector2 Center=>anchor*Units;
 public float Radius=>ring*Units;
 internal Vector3 Torso=>Vector3.Lerp(sim.motion.hips.position,sim.motion.head.position,.43f);
 void LayoutWheel(){
  float top=200/WheelEnlargement+96,bottom=WheelHeight-86/WheelEnlargement-108;
  float preferred=Mathf.Min(WheelWidth*.35f,185);
  var screen=sim.view.WorldToScreenPoint(Torso);
  var point=screen.z>0?new Vector2(screen.x,Screen.height-screen.y)/WheelScale:new Vector2(WheelWidth*.5f,(top+bottom)*.5f);
  float minRadius=Mathf.Min(preferred*.84f,(bottom-top)*.5f);
  float y=Mathf.Clamp(point.y,top+minRadius,bottom-minRadius);
  ring=Mathf.Min(preferred,Mathf.Min(y-top,bottom-y));
  if(GamesPage)ring=Mathf.Min(ring,WheelWidth*.5f-68);
  float edge=ring*(GamesPage?1:.86603f)+68;
  anchor=new Vector2(Mathf.Clamp(point.x,edge,WheelWidth-edge),y);
 }
 void LateUpdate(){if(IsOpen&&pressed<0)LayoutWheel();}
 void FrameDoll(){
  sim.FaceDoll();
  var cam=sim.view;
  Vector3 delta=Torso-cam.transform.position;
  if(delta.sqrMagnitude<.1f)return;
  float elevation=Mathf.Atan2(-delta.y,new Vector2(delta.x,delta.z).magnitude);
  float offset=Mathf.Atan(.12f*Mathf.Tan(cam.fieldOfView*Mathf.Deg2Rad*.5f));
  cam.transform.localRotation=Quaternion.Euler(Mathf.Clamp((elevation-offset)*Mathf.Rad2Deg,-35,80),0,0);
  sim.SyncViewPitch();
 }
 public Rect OpenButton=>new Rect((WheelWidth*.5f-32)*Units,(WheelHeight-76)*Units,64*Units,58*Units);
 public Rect CloseButton=>new Rect((WheelWidth-82)*Units,24*Units,58*Units,48*Units);
 public Vector2 ItemCenter(int i){float angle=(-90+i*360f/ItemCount)*Mathf.Deg2Rad;return Center+new Vector2(Mathf.Cos(angle),Mathf.Sin(angle))*Radius;}
 bool greeted;
 public void Open(bool more=false){if(holdGesture||Matching)return;GamesPage=false;greeted=!more&&!IsOpen&&sim.audioFx&&sim.audioFx.OnMenu();if(sim.audioFx)sim.audioFx.PlayUi(sim.audioFx.menuOpen);pickupCandidate=false;if(sim.Talking)sim.CloseConversation();if((!sim.playerSeat||!sim.playerSeat.Seated)&&(!sim.handling||!sim.handling.Held))FrameDoll();LayoutWheel();MorePage=more;Selected=0;pressed=-1;progress=0;Phase=Stage.Opening;Cursor.lockState=CursorLockMode.None;Cursor.visible=true;}
 public void Close(){if(!IsOpen)return;if(sim.audioFx)sim.audioFx.PlayUi(sim.audioFx.back);Phase=Stage.Closing;progress=0;pressed=-1;}
 bool Enabled(int i){if(GamesPage)return i!=0||Vector3.Distance(sim.player.position,sim.doll.position)<=5;if(MorePage)return i!=2||!sim.handling.IsInMotion;if(i==0)return sim.commands||sim.CanTalk();if(i==1)return Vector3.Distance(sim.player.position,sim.doll.position)<5; if(i==4)return sim.park.Seated||sim.park.NearestBench(3.2f);return true;}
 public int Hit(Vector2 point){for(int i=0;i<ItemCount;i++){Vector2 delta=point-ItemCenter(i);if(Mathf.Abs(delta.x)+Mathf.Abs(delta.y)<76*Units&&Enabled(i))return i;}return -1;}
 bool OnDoll(Vector2 point){
  Vector3 head=sim.view.WorldToScreenPoint(sim.motion.head.position+Vector3.up*.18f),feet=sim.view.WorldToScreenPoint(sim.doll.position);head.y=Screen.height-head.y;feet.y=Screen.height-feet.y;
  return head.z>0&&feet.z>0&&new Rect(Mathf.Min(head.x,feet.x)-65,Mathf.Min(head.y,feet.y)-20,Mathf.Abs(head.x-feet.x)+130,Mathf.Abs(head.y-feet.y)+40).Contains(point);
 }
 bool capturedMouse,wasVisible;
 CursorLockMode previousLock;
 Vector3 markerOffset;
 void CaptureGrab(Vector2 pixel){
  var cam=sim.view;
  Vector3 torso=sim.doll.position+Vector3.up*.92f;
  float depth=cam.WorldToScreenPoint(torso).z;
  var hit=cam.ScreenToWorldPoint(new Vector3(pixel.x,Screen.height-pixel.y,depth));
  markerOffset=hit-sim.doll.position;
  markerOffset.y=Mathf.Clamp(markerOffset.y,.12f,1.52f);
  markerOffset.x=Mathf.Clamp(markerOffset.x,-.18f,.18f);
  markerOffset.z=Mathf.Clamp(markerOffset.z,-.18f,.18f);
  previousLock=Cursor.lockState;wasVisible=Cursor.visible;
  capturedMouse=true;Cursor.lockState=CursorLockMode.Locked;Cursor.visible=false;
 }
 void FreeGrab(){
  if(!capturedMouse)return;
  capturedMouse=false;Cursor.lockState=previousLock;Cursor.visible=wasVisible;
 }
 void OnDisable(){FreeGrab();}
 bool charging,ignoreLeft;
 public bool ChargingThrow=>charging;
 public float ThrowCharge=>charging?Mathf.Clamp01((Time.unscaledTime-chargeStart)/.8f):0;
 float chargeStart;
 public void BeginThrow(){
  if(!sim.handling.Held||IsOpen||charging)return;
  charging=true;chargeStart=Time.unscaledTime;
 }
 public void EndThrow(){
  if(!charging)return;
  float strength=ThrowCharge;
  charging=false;
  if(sim.handling.Throw(strength)){
   FreeGrab();holdGesture=false;dragging=false;pickupCandidate=false;
   ignoreLeft=Input.GetMouseButton(0)||Input.GetMouseButtonUp(0);
  }
 }
 void CancelHold(){charging=false;ignoreLeft=false;FreeGrab();benchCandidate=null;pickupCandidate=false;if(holdGesture&&sim&&sim.handling)sim.handling.PutDown();holdGesture=false;}

 bool scriptedPointer;
 public void UseScriptedPointer(){scriptedPointer=true;}
 void OnApplicationFocus(bool focused){if(!focused&&!scriptedPointer)CancelHold();}
 void Update(){
  if(sim&&sim.commands&&sim.commands.InSettings)return;
  if(IsOpen&&Phase!=Stage.Ready){float duration=Phase==Stage.Opening?.34f:Phase==Stage.Confirming?.24f:.17f;progress=Mathf.Min(1,progress+Time.unscaledDeltaTime/duration);if(progress>=1){if(Phase==Stage.Opening)Phase=Stage.Ready;else if(Phase==Stage.Confirming){int action=Selected;bool more=MorePage;Phase=Stage.Closed;Dispatch(action,more);}else Phase=Stage.Closed;}}
  if(Matching){
   cards.Tick();
   if(Input.GetKeyDown(KeyCode.Escape)||Input.GetMouseButtonDown(1)){cards.Exit();return;}
  }
  if(scriptedPointer)return;
  if(ignoreLeft){if(!Input.GetMouseButton(0))ignoreLeft=false;return;}
  if(charging&&(!sim.handling.Held||Input.GetKeyDown(KeyCode.Escape)||IsOpen)){CancelHold();return;}
  if(sim.handling.Held&&!IsOpen&&Input.GetMouseButtonDown(1))BeginThrow();
  if(charging){
   if(Input.GetMouseButtonUp(1)||!Input.GetMouseButton(1))EndThrow();
   return;
  }
  if(capturedMouse){
   if(!sim.handling.Held||Input.GetKeyDown(KeyCode.Escape)||Cursor.lockState!=CursorLockMode.Locked){
    CancelHold();return;
   }

   var delta=new Vector2(Input.GetAxisRaw("Mouse X"),-Input.GetAxisRaw("Mouse Y"))*10f;
   sim.handling.DragDelta(delta);
   if(!Input.GetMouseButton(0)){
    FreeGrab();Pointer(Vector2.zero,2);
   }
   return;
  }
  if((sim.commands&&sim.commands.IsOpen)||(sim.rps&&sim.rps.Active))return;
  if(Input.GetMouseButtonDown(1)){if(IsOpen)Close();else Open();return;}
  if(Input.touchCount>0){foreach(var touch in Input.touches){if(touch.phase==TouchPhase.Began&&finger<0){finger=touch.fingerId;Pointer(new Vector2(touch.position.x,Screen.height-touch.position.y),0);}else if(touch.fingerId==finger){int phase=touch.phase==TouchPhase.Ended?2:touch.phase==TouchPhase.Canceled?3:1;Pointer(new Vector2(touch.position.x,Screen.height-touch.position.y),phase);if(phase>=2)finger=-1;}}return;}
  Vector2 mouse=new Vector2(Input.mousePosition.x,Screen.height-Input.mousePosition.y);
  if(Input.GetMouseButtonDown(0))Pointer(mouse,0);else if(Input.GetMouseButton(0))Pointer(mouse,1);else if(Input.GetMouseButtonUp(0))Pointer(mouse,2);
  if(sim.handling.Held&&!IsOpen&&Input.GetMouseButton(0)&&(holdGesture||Input.GetMouseButtonDown(0)))CaptureGrab(mouse);
  if(Ready){int hover=Hit(mouse);if(hover>=0)Selected=hover;}
 }

 public void Pointer(Vector2 point,int phase){
  if(sim&&sim.commands&&sim.commands.InSettings)return;
  if(Matching){cards.Pointer(point,phase);return;}
  if(phase==0&&sim.commands&&sim.commands.TryRestorePlayer(point))return;
  if((sim.appearance&&sim.appearance.IsOpen)||(sim.commands&&sim.commands.IsOpen)||(sim.rps&&sim.rps.Active))return;
  if(phase==3){CancelHold();pressed=-1;dragging=false;swallowRelease=false;return;}
  if(sim.handling.Tossed){
   if(phase==0&&OnDoll(point)&&sim.handling.Catch(point)){holdGesture=true;dragging=false;}
   return;
  }
  if(holdGesture){if(phase==1)sim.handling.Drag(point);else if(phase==2){sim.handling.ReleasePointer();holdGesture=false;dragging=false;}return;}
  if(phase==2&&swallowRelease){swallowRelease=false;pressed=-1;return;}
  if(IsOpen){

   if(!Ready)return;int hit=Hit(point);
   if(phase==0){pressed=hit;if(hit>=0)Selected=hit;}
   else if(phase==1&&pressed>=0&&hit>=0){Selected=hit;pressed=hit;}
   else if(phase==2){if(hit>=0&&hit==pressed){Selected=hit;Phase=Stage.Confirming;progress=0;}pressed=-1;}
   return;
  }
  if(sim.Talking)return;
  if(sim.handling&&sim.handling.Held){if(phase==0&&OpenButton.Contains(point)){swallowRelease=true;Open(true);}else if(phase==0)sim.handling.BeginPointerGrab(point);else if(phase==1)sim.handling.Drag(point);return;}
  if(phase==0){down=last=point;dragging=false;if(OpenButton.Contains(point)){swallowRelease=true;Open();return;}pickupCandidate=OnDoll(point);benchCandidate=null;

   var occupied=sim.park.CurrentBench;
   if(!pickupCandidate&&occupied){
    var ray=sim.view.ScreenPointToRay(new Vector3(point.x,Screen.height-point.y,0));
    if(new Plane(Vector3.up,occupied.SeatPosition).Raycast(ray,out var distance)&&distance<5){
     var delta=ray.GetPoint(distance)-occupied.SeatPosition;
     var lateral=Mathf.Abs(Vector3.Dot(delta,Vector3.Cross(Vector3.up,occupied.Facing)));
     if(lateral>.35f&&lateral<1.05f&&Mathf.Abs(Vector3.Dot(delta,occupied.Facing))<.26f)benchCandidate=occupied;
    }
   }
   if(!pickupCandidate&&!benchCandidate&&Physics.Raycast(sim.view.ScreenPointToRay(new Vector3(point.x,Screen.height-point.y,0)),out var benchHit,20,~0,QueryTriggerInteraction.Ignore))benchCandidate=benchHit.collider.GetComponentInParent<ParkBench>();pickupPressedAt=Time.unscaledTime;}
  else if(phase==1){
   if(benchCandidate){if((point-down).sqrMagnitude>24*24)benchCandidate=null;else{if(Time.unscaledTime-pickupPressedAt>=BenchHoldSeconds&&sim.playerSeat.Sit(benchCandidate)){benchCandidate=null;swallowRelease=true;}return;}}
   if(pickupCandidate){if((point-down).sqrMagnitude>24*24)pickupCandidate=false;else{if(Time.unscaledTime-pickupPressedAt>=PickupHoldSeconds&&sim.handling&&sim.handling.PickUp()){pickupCandidate=false;holdGesture=true;sim.handling.BeginPointerGrab(point);}return;}}
   if((point-down).sqrMagnitude>64)dragging=true;if(dragging)sim.RotateView(point-last);last=point;
  }
  else if(phase==2&&!dragging){
   pickupCandidate=false;
   if(Time.unscaledTime-pickupPressedAt<PickupHoldSeconds&&(point-down).magnitude<=Mathf.Max(12,18*PortraitUI.Scale)&&sim.rps.TapGesture(point))return;
   if(OnDoll(point)){Open();return;}
   RaycastHit hit;if(Physics.Raycast(sim.view.ScreenPointToRay(new Vector3(point.x,Screen.height-point.y,0)),out hit,80,~0,QueryTriggerInteraction.Ignore)){
    var bench=hit.collider.GetComponentInParent<ParkBench>();if(bench&&Vector3.Distance(sim.player.position,bench.transform.position)<3.2f)sim.park.Sit(bench);else sim.WalkToPoint(hit.point);
   }
  }
 }
 void Dispatch(int action,bool more){
  if(sim.audioFx)sim.audioFx.PlayUi(sim.audioFx.confirm);
  if(GamesPage){
   GamesPage=false;
   if(action==0)sim.rps.Open();
   else if(action==2)Open(true);
   else{cards??=new MemoryMatch(sim);cards.Begin();}
   return;
  }
  if(more){switch(action){case 0:if(sim.handling.Held)sim.handling.PutDown();else sim.handling.PickUp();break;case 1:if(sim.appearance)sim.appearance.Open();break;case 2:Open(true);GamesPage=true;LayoutWheel();break;case 3:Open();break;case 4:sim.commands.OpenSettings();break;case 5:sim.commands.OpenPlayer();break;}return;}
  switch(action){case 0:sim.BeginConversation(true,greeted);break;case 1:sim.park.SetMode(CompanionMode.Follow);break;case 2:sim.park.SetMode(CompanionMode.Wait);break;case 3:sim.park.SetMode(CompanionMode.Routine);break;case 4:if(sim.playerSeat&&sim.playerSeat.Seated)sim.playerSeat.Stand();else if(sim.park.Seated)sim.park.Stand();else sim.park.Sit(sim.park.NearestBench(3.2f));break;case 5:Open(true);break;}
 }
 void Styles(){if(label!=null)return;label=new GUIStyle(GUI.skin.label){fontSize=19,alignment=TextAnchor.MiddleCenter,wordWrap=true,font=sim.uiFont};small=new GUIStyle(label){fontSize=14};}
 void Rect(Rect r,Color color){Color prior=GUI.color;GUI.color=color;GUI.DrawTexture(r,Texture2D.whiteTexture);GUI.color=prior;}
 void Line(Vector2 a,Vector2 b,Color color,float width=1){Matrix4x4 matrix=GUI.matrix;GUI.matrix=matrix*Matrix4x4.TRS(a,Quaternion.Euler(0,0,Mathf.Atan2(b.y-a.y,b.x-a.x)*Mathf.Rad2Deg),Vector3.one);Rect(new Rect(0,0,(b-a).magnitude,width),color);GUI.matrix=matrix;}
 void Diamond(Vector2 center,float size,Color fill,Color edge){Matrix4x4 matrix=GUI.matrix;GUI.matrix=matrix*Matrix4x4.TRS(center,Quaternion.Euler(0,0,45),Vector3.one);Rect(new Rect(-size*.5f,-size*.5f,size,size),fill);Rect(new Rect(-size*.5f,-size*.5f,size,1.5f),edge);Rect(new Rect(-size*.5f,size*.5f-1.5f,size,1.5f),edge);Rect(new Rect(-size*.5f,-size*.5f,1.5f,size),edge);Rect(new Rect(size*.5f-1.5f,-size*.5f,1.5f,size),edge);GUI.matrix=matrix;}
 void VoiceBars(Vector2 p,Color c,bool animate){
  for(int k=-2;k<=2;k++){
   float height=(k==0?20:Mathf.Abs(k)==1?14:8)*(animate?.85f+.35f*Mathf.Sin(Time.unscaledTime*9+k*1.55f):1);
   Rect(new Rect(p.x+k*5-1.4f,p.y-height/2,2.8f,height),c);
  }
 }
 static readonly int[] moreIcons={6,7,9,10,11,12};
 readonly Texture2D[] symbols=new Texture2D[13];
 void Icon(int i,Vector2 p,Color c){
  if(GamesPage&&i==0){
   var saved=GUI.matrix;
   GUIUtility.ScaleAroundPivot(Vector2.one*.76f,p);
   RpsHandIcon.Draw(0,p,c);
   GUI.matrix=saved;
   return;
  }
  if(GamesPage&&i==1){
   for(int card=0;card<2;card++){
    float x=p.x-18+card*14,y=p.y-16+card*7;
    Rect(new Rect(x,y,22,26),c);
    Rect(new Rect(x+2,y+2,18,22),new Color(.02f,.12f,.16f,c.a));
    Diamond(new Vector2(x+11,y+13),5,c,c);
   }
   return;
  }
  if(MorePage&&!GamesPage&&i==4){
   for(int j=-1;j<=1;j++){
    float y=p.y+j*11;
    Rect(new Rect(p.x-17,y-1.5f,34,3),c);
    Rect(new Rect(p.x+(j==0?4:-12),y-4,8,8),c);
   }
   return;
  }
  int index=GamesPage?10:MorePage?moreIcons[i]:i;
  if(!symbols[index])symbols[index]=Resources.Load<Texture2D>("WheelIcons/"+index);
  var prior=GUI.color;
  GUI.color=c;
  GUI.DrawTexture(new Rect(p.x-20,p.y-20,40,40),symbols[index]);
  GUI.color=prior;
 }

 public void Visual(int index,out Vector2 center,out float scale,out float alpha,out float angle){
  center=ItemCenter(index);scale=index==Selected?1.06f:.93f;alpha=1;angle=0;
  if(Phase==Stage.Opening){float e=1-Mathf.Pow(1-progress,3);angle=(1-e)*105;Vector2 v=center-Center;float a=angle*Mathf.Deg2Rad;center=Center+new Vector2(v.x*Mathf.Cos(a)-v.y*Mathf.Sin(a),v.x*Mathf.Sin(a)+v.y*Mathf.Cos(a))*(.28f+.72f*e);scale*=.45f+.55f*e;alpha=progress;}
  if(Phase==Stage.Confirming){scale*=index==Selected?1+progress*.85f:1-progress*.15f;alpha=index==Selected?1-progress:Mathf.Max(0,1-progress*2.5f);}
  if(Phase==Stage.Closing){scale*=1-progress*.18f;alpha=1-progress;}
 }
 void WheelVfx(int index,Vector2 center,float scale,float alpha){
  bool opening=Phase==Stage.Opening,confirming=Phase==Stage.Confirming;if(!opening&&!(confirming&&index==Selected))return;
  Color ink=DollMenuTheme.Ink(alpha*(opening?.24f:.5f));
  for(int trail=0;trail<3;trail++){float radius=(62+trail*10+(confirming?progress*65:0))*scale;float angle=(opening?(1-progress)*1.8f:0)+trail*.055f;Vector2 previous=center+new Vector2(Mathf.Sin(angle),-Mathf.Cos(angle))*radius;for(int side=1;side<=4;side++){float a=angle+side*Mathf.PI/2;Vector2 next=center+new Vector2(Mathf.Sin(a),-Mathf.Cos(a))*radius;Color line=ink;line.a/=trail+1;Line(previous,next,line);previous=next;}}
  for(int n=0;n<8;n++){float a=n*Mathf.PI/4+progress*1.8f;float radius=(44+progress*(confirming?110:35))*scale;Vector2 at=center+new Vector2(Mathf.Cos(a),Mathf.Sin(a))*radius;Diamond(at,(1-progress)*3+1,ink,Color.clear);}
 }
 void OnGUI(){drawing=true;try{using(var uiScale=new PortraitUI.Scope(WheelEnlargement))DrawUI();}finally{drawing=false;}}
 void DrawUI(){
  if(sim&&sim.commands&&sim.commands.InSettings)return;
  if(!sim)return;Styles();int depth=GUI.depth;GUI.depth=-20;Matrix4x4 matrix=GUI.matrix;
  if(Matching){cards.Draw();GUI.depth=depth;return;}
  if(capturedMouse&&sim.handling.Held){
   Vector3 screen=sim.view.WorldToScreenPoint(sim.doll.position+markerOffset);
   Vector2 point=new Vector2(screen.x,Screen.height-screen.y)/WheelScale;
   if(screen.z>0)Diamond(point,8,DollMenuTheme.Panel,DollMenuTheme.Ink(.94f));
   GUI.depth=depth;return;
  }
  if(!IsOpen&&sim.commands&&sim.commands.IsListening){
   var center=OpenButton.center;
   float wave=.5f+.5f*Mathf.Sin(Time.unscaledTime*(sim.commands.AwaitingCommand?6:3));
   var glow=DollMenuTheme.Ink(.45f+.45f*wave);
   Diamond(center,36+wave*6,Color.clear,glow);
   Diamond(center,32,new Color(.02f,.28f,.34f,.78f),DollMenuTheme.Cyan);
   VoiceBars(center,DollMenuTheme.Cyan,true);GUI.depth=depth;return;
  }
  if(!IsOpen){if(!sim.Talking&&(!sim.rps||!sim.rps.Active)){Vector2 p=OpenButton.center;Color ink=DollMenuTheme.Ink(.88f);Diamond(p,32,DollMenuTheme.Panel,ink);for(int i=0;i<6;i++){float a=i*Mathf.PI/3;Vector2 dot=p+new Vector2(Mathf.Cos(a),Mathf.Sin(a))*9;Rect(new Rect(dot.x-1,dot.y-1,2,2),ink);}}GUI.depth=depth;return;}

  float fade=Phase==Stage.Closing?1-progress:Phase==Stage.Opening?progress:1;
  for(int i=0;i<ItemCount;i++){
   Visual(i,out Vector2 p,out float scale,out float alpha,out float angle);bool enabled=Enabled(i),chosen=i==Selected;alpha*=enabled?1:.28f;
   WheelVfx(i,p,scale,alpha);GUI.matrix=matrix*Matrix4x4.TRS(p,Quaternion.Euler(0,0,angle),new Vector3(scale,scale,1))*Matrix4x4.Translate(-p);
   Color ink=DollMenuTheme.Ink(alpha);if(chosen&&apkSelectionRing){Color prior=GUI.color;GUI.color=ink;GUI.DrawTexture(new Rect(p.x-45,p.y-45,90,90),apkSelectionRing);GUI.color=prior;}
   Diamond(p,57,new Color(.015f,.045f,.065f,alpha*.28f),ink);Icon(i,p,ink);label.normal.textColor=ink;string text=GamesPage?gameLabels[i]:MorePage?moreLabels[i]:mainLabels[i];if(!MorePage&&i==4&&sim.park.Seated)text="Stand up";if(!GamesPage&&MorePage&&i==0&&sim.handling&&sim.handling.Held)text="Put down";float half=GamesPage&&i==0?105:62;GUI.Label(new Rect(p.x-half,p.y+(i==0?-90:40),half*2,60),text,label);GUI.matrix=matrix;
  }

  GUI.matrix=matrix;GUI.depth=depth;
 }
}









