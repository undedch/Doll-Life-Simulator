using System;
using System.IO;
using UnityEngine;

[Serializable] public class LifeSave { public ParkMemory companion; public long lastSeenUtcTicks; public bool hasMood; public float happiness; public float hour=9; public int dayOffset,conversations,sharedRests,outfit,maskStyle; public bool lamps=true,hasPlayerPosition,maskVisible,soundMuted; public Vector3 playerPosition; public float playerYaw; public string lastTopic=""; }
public class DollLife : MonoBehaviour {
 public Transform doll, model, player; public Camera view; public AnimationClip idle, move;
 public Light sun,characterFill; public Light[] parkLamps; public Vector3[] destinations; public string[] activities={"Enjoying the morning light","Taking a quiet break","Winding down for the evening"};
 public LifeSave state=new LifeSave(); public string activity="Settling in";
 public bool Talking=>talking;
 public ParkActivities park;
 public DollMotion motion;
 public DollInteractionWheel wheel;
 public DollMood mood; public DollRps rps;public PlayerBenchSeat playerSeat;public DollCommands commands;public DollAudio audioFx;public DollHandling handling;public DollHeadPat patting;
 public DollAppearance appearance;public Font uiFont;
 public ParkEnvironment environment;
 public RecoveredParkRenderer reconstructedRenderer;
 public bool useLocalUserTime=true;
 public DateTime DisplayClock=>useLocalUserTime?DateTime.Now:CalendarTime;
 public bool ControlsBlocked=>(rps&&rps.Active)||(handling&&handling.IsInMotion)||talking||(wheel&&(wheel.IsOpen||wheel.Matching))||(appearance&&appearance.IsOpen)||(commands&&commands.InSettings);
 readonly CalendarHUD calendarHUD=new CalendarHUD();
 public DateTime CalendarTime=>new DateTime(2026,12,4).AddDays(Mathf.Clamp(state.dayOffset,-100000,100000)).AddHours(state.hour);
 public void AdvanceTime(float hours){float total=state.hour+hours;int days=Mathf.FloorToInt(total/24);state.dayOffset+=days;state.hour=Mathf.Repeat(total,24);}
 UnityEngine.AI.NavMeshPath pointerPath;int pointerCorner;
 public float cameraHeight=3.4f,cameraPitch=40;
 CharacterController controller; float pitch,vertical,animationTime,saveTimer; bool talking; string speech="Welcome home. It is quiet here. Stay a while?"; string notice=""; float noticeUntil;
 internal DollRemarks remarks;
 string SavePath=>Path.Combine(Application.persistentDataPath,"doll-life-save.json");
 void Start(){playerSeat=gameObject.AddComponent<PlayerBenchSeat>();playerSeat.sim=this;handling=GetComponent<DollHandling>();if(!handling)handling=gameObject.AddComponent<DollHandling>();handling.Initialize(this);audioFx=GetComponent<DollAudio>();if(!audioFx)audioFx=gameObject.AddComponent<DollAudio>();audioFx.Initialize(this);commands=GetComponent<DollCommands>();if(!commands)commands=gameObject.AddComponent<DollCommands>();commands.Initialize(this);patting=GetComponent<DollHeadPat>();if(!patting)patting=gameObject.AddComponent<DollHeadPat>();patting.Initialize(this);rps=gameObject.AddComponent<DollRps>();rps.Initialize(this);Application.runInBackground=true;controller=player.GetComponent<CharacterController>();Load();mood=gameObject.AddComponent<DollMood>();mood.Init(this);if(true)(remarks=gameObject.AddComponent<DollRemarks>()).Init(this);ResetLook();Lock(!wheel);}
 void Lock(bool on){Cursor.lockState=on?CursorLockMode.Locked:CursorLockMode.None;Cursor.visible=!on;}
 public void Load(){try{if(File.Exists(SavePath))state=JsonUtility.FromJson<LifeSave>(File.ReadAllText(SavePath))??new LifeSave();if(float.IsNaN(state.hour)||float.IsInfinity(state.hour))state.hour=9;state.hour=Mathf.Repeat(state.hour,24);if(state.hasPlayerPosition&&ValidPosition(state.playerPosition)){controller.enabled=false;player.position=state.playerPosition;player.rotation=Quaternion.Euler(0,state.playerYaw,0);controller.enabled=true;}}catch(Exception e){notice="Save could not be read: "+e.Message;}}
 internal bool ValidPosition(Vector3 p)=>!float.IsNaN(p.x)&&!float.IsNaN(p.y)&&!float.IsNaN(p.z)&&Mathf.Abs(p.x)<100&&Mathf.Abs(p.z)<150&&p.y>-3&&p.y<15;
 public void Save(){try{if(park)park.Remember(state);state.lastSeenUtcTicks=DateTime.UtcNow.Ticks;if(player){state.hasPlayerPosition=true;state.playerPosition=playerSeat&&playerSeat.Seated?playerSeat.StandPosition:player.position;state.playerYaw=player.eulerAngles.y;}string path=SavePath,temp=path+".tmp";File.WriteAllText(temp,JsonUtility.ToJson(state,true));if(File.Exists(path))File.Replace(temp,path,null);else File.Move(temp,path);}catch(Exception e){Debug.LogError(e);}}
 public void CloseConversation(){if(commands)commands.ClosePanel();talking=false;Lock(!wheel);}
 public void BeginConversation(bool voice=false,bool greeted=false){if(commands){talking=true;Lock(false);commands.Open();if(voice)commands.ListenOnce(greeted);return;}if(!CanTalk())return;if(audioFx)audioFx.Greet();talking=true;Lock(false);speech=state.conversations==0?"The blossoms are lovely today. Shall we explore the park together?":"Welcome back. I remember our "+state.conversations+" conversations. Last time we talked about "+state.lastTopic+".";}
 public void ShowNotice(string text){Notify(text);}
 public void RotateView(Vector2 delta){if(ControlsBlocked)return;player.Rotate(0,delta.x*.2f,0);pitch=Mathf.Clamp(pitch+delta.y*.16f,Mathf.Min(pitch,playerSeat&&playerSeat.Seated?-35:15),Mathf.Max(pitch,playerSeat&&playerSeat.Seated?45:65));view.transform.localEulerAngles=new Vector3(pitch,0,0);}
 public void FaceDoll(){pointerPath=null;Vector3 direction=doll.position-player.position;direction.y=0;if(direction.sqrMagnitude>.01f)player.rotation=Quaternion.LookRotation(direction);Vector3 look=doll.position+Vector3.up*1.2f-view.transform.position;pitch=Mathf.Clamp(Mathf.Atan2(-look.y,new Vector2(look.x,look.z).magnitude)*Mathf.Rad2Deg,playerSeat&&playerSeat.Seated?-35:15,playerSeat&&playerSeat.Seated?45:65);view.transform.localRotation=Quaternion.Euler(pitch,0,0);}
 public bool WalkToPoint(Vector3 point){if(playerSeat&&playerSeat.Seated)playerSeat.Stand();UnityEngine.AI.NavMeshHit hit;if(!UnityEngine.AI.NavMesh.SamplePosition(point,out hit,1,UnityEngine.AI.NavMesh.AllAreas))return false;var path=new UnityEngine.AI.NavMeshPath();if(!UnityEngine.AI.NavMesh.CalculatePath(player.position,hit.position,UnityEngine.AI.NavMesh.AllAreas,path)||path.status!=UnityEngine.AI.NavMeshPathStatus.PathComplete)return false;pointerPath=path;pointerCorner=1;return true;}
 public void SyncViewPitch(){pitch=Mathf.DeltaAngle(0,view.transform.localEulerAngles.x);}
 public void ResetLook(){pitch=cameraPitch;view.transform.localRotation=Quaternion.Euler(pitch,0,0);}
 public void FocusDoll(){if(playerSeat&&playerSeat.Seated)playerSeat.Stand();if(handling&&handling.IsInMotion)return;Vector3 target=doll.position+doll.forward*2.5f;UnityEngine.AI.NavMeshHit hit;if(UnityEngine.AI.NavMesh.SamplePosition(target,out hit,2,UnityEngine.AI.NavMesh.AllAreas))target=hit.position;controller.enabled=false;player.position=target+Vector3.up*.1f;player.rotation=Quaternion.LookRotation(doll.position-target);controller.enabled=true;ResetLook();}
 void OnApplicationFocus(bool focused){if(!focused&&controller)Save();} void OnApplicationQuit(){Save();} void OnApplicationPause(bool paused){if(paused)Save();}
 DollHems hems;
 void Update(){
  if(!hems){hems=gameObject.AddComponent<DollHems>();hems.sim=this;}
  hems.Restore();
  if(!wheel||!wheel.Matching){
  if(commands&&commands.SettingsOpen){if(Input.GetKeyDown(KeyCode.Escape))commands.ExitSettingsLayer();return;}
  if(commands&&commands.GeneralSettings){if(Input.GetKeyDown(KeyCode.Escape))commands.BackSettings();return;}
  if(Input.GetKeyDown(KeyCode.Escape)){if(wheel&&wheel.IsOpen)wheel.Close();else if(talking)CloseConversation();else if(!wheel)Lock(Cursor.lockState!=CursorLockMode.Locked);}
  if(!wheel&&Input.GetMouseButtonDown(0)&&!talking&&Cursor.lockState!=CursorLockMode.Locked)Lock(true);
  if(!ControlsBlocked){
   if(!wheel&&Cursor.lockState==CursorLockMode.Locked){player.Rotate(0,Input.GetAxis("Mouse X")*2,0);pitch=Mathf.Clamp(pitch-Input.GetAxis("Mouse Y")*2,-80,80);view.transform.localEulerAngles=new Vector3(pitch,0,0);}
   Vector3 direction=player.forward*Input.GetAxisRaw("Vertical")+player.right*Input.GetAxisRaw("Horizontal");
   if(direction.sqrMagnitude>.01f){if(playerSeat&&playerSeat.Seated)playerSeat.Stand();pointerPath=null;}else if(pointerPath!=null&&pointerCorner<pointerPath.corners.Length){direction=pointerPath.corners[pointerCorner]-player.position;direction.y=0;if(direction.magnitude<.15f){pointerCorner++;direction=Vector3.zero;}}
   if(controller.enabled){vertical=controller.isGrounded?-2:vertical-20*Time.deltaTime;controller.Move((direction.normalized*(Input.GetKey(KeyCode.LeftShift)?3.6f:2.2f)+Vector3.up*vertical)*Time.deltaTime);}
  }
  if(Input.GetKeyDown(KeyCode.F5)){Save();Notify("Memory saved");}
  if(Input.GetKeyDown(KeyCode.C)&&!talking&&(!rps||!rps.Active))FocusDoll();
  if(handling&&handling.Held){
   if(!talking&&(!wheel||!wheel.IsOpen))handling.ScrollHeld(Input.mouseScrollDelta.y);
  }else if(!talking&&(!rps||!rps.Active))view.fieldOfView=Mathf.Clamp(view.fieldOfView-Input.GetAxis("Mouse ScrollWheel")*30,25,60);
  if(Input.GetKeyDown(KeyCode.T)&&!useLocalUserTime)AdvanceTime(4);
  if(Input.GetKeyDown(KeyCode.E)&&!talking&&wheel&&!wheel.IsOpen&&(!rps||!rps.Active))wheel.Open();
  if(Input.GetKeyDown(KeyCode.E)&&!talking&&!wheel){
   if(park&&park.Seated)park.Stand();
   else if(park&&park.LookingAtBench())park.Sit(park.NearestBench(3.2f));
   else if(CanTalk()){talking=true;Lock(false);speech=state.conversations==0?"The blossoms are lovely today. Shall we explore the park together?":"Welcome back. I remember our "+state.conversations+" conversations. Last time we talked about "+state.lastTopic+".";}
   else Notify("Move closer to Doll to talk.");
  }
  }
  if(useLocalUserTime)state.hour=(float)DateTime.Now.TimeOfDay.TotalHours;else AdvanceTime(Time.deltaTime/60);int phase=state.hour<12?0:state.hour<19?1:2;activity=activities[phase];
  if(park){park.ResumeOnce(state,phase,true);park.Tick(phase);}if(ControlsBlocked&&!(handling&&handling.IsInMotion)&&!(park&&park.Seated)){Vector3 attention=view.transform.position-doll.position;attention.y=0;if(attention.sqrMagnitude>.1f)doll.rotation=Quaternion.RotateTowards(doll.rotation,Quaternion.LookRotation(attention),140*Time.deltaTime);}if(motion&&!(handling&&handling.IsInMotion)&&!(park&&park.Seated))motion.Evaluate(Time.deltaTime);ApplyLighting();
  saveTimer+=Time.unscaledDeltaTime;if(saveTimer>15){Save();saveTimer=0;}
 }
 public void ApplyLighting(){
  float day=Mathf.Clamp01(Mathf.Sin((state.hour-6)/12*Mathf.PI));
  sun.intensity=Mathf.Lerp(.22f,.78f,day);sun.color=Color.Lerp(new Color(.68f,.78f,1),new Color(1,.95f,.87f),day);sun.transform.rotation=Quaternion.Euler(Mathf.Lerp(15,58,day),-32,0);sun.shadowStrength=Mathf.Lerp(.3f,.5f,day);sun.shadowBias=.035f;sun.shadowNormalBias=.12f;
  RenderSettings.ambientMode=UnityEngine.Rendering.AmbientMode.Trilight;
  RenderSettings.ambientSkyColor=Color.Lerp(new Color(.42f,.48f,.64f),new Color(.62f,.71f,.85f),day);
  RenderSettings.ambientEquatorColor=Color.Lerp(new Color(.34f,.38f,.5f),new Color(.49f,.54f,.63f),day);
  RenderSettings.ambientGroundColor=Color.Lerp(new Color(.22f,.24f,.33f),new Color(.33f,.32f,.36f),day);
  view.backgroundColor=Color.Lerp(new Color(.065f,.1f,.18f),new Color(.63f,.78f,.94f),day);RenderSettings.fog=true;RenderSettings.fogMode=FogMode.ExponentialSquared;RenderSettings.fogDensity=Mathf.Lerp(.0025f,.0035f,day);RenderSettings.fogColor=view.backgroundColor;
  if(characterFill){characterFill.intensity=Mathf.Lerp(.5f,.16f,day);characterFill.color=new Color(.92f,.96f,1);characterFill.transform.rotation=Quaternion.LookRotation(doll.position+Vector3.up*1.1f-view.transform.position);}
  if(parkLamps!=null)foreach(var lamp in parkLamps)if(lamp)lamp.intensity=Mathf.Lerp(1.4f,0,Mathf.SmoothStep(0,.35f,day));
  if(environment)environment.Apply(state.hour,sun,view);
  if(reconstructedRenderer&&reconstructedRenderer.isActiveAndEnabled)reconstructedRenderer.Prepare();
 }
 void Notify(string text){notice=text;noticeUntil=Time.time+4;}
 public bool CanTalk(){if(Vector3.Distance(player.position,doll.position)>3.2f)return false;RaycastHit hit;return !Physics.Linecast(view.transform.position,doll.position+Vector3.up,out hit,~0,QueryTriggerInteraction.Ignore)||hit.transform.IsChildOf(doll);}
 public void Converse(int topic){state.conversations++;state.lastTopic=new[]{"the park","her routine","being together"}[topic];speech=new[]{"The cherry blossoms make this corner feel peaceful. Would you walk with me?","Morning is for the blossoms, afternoon for a stroll. In the evening I return to the path. You can change the hour with T to see.",state.conversations>3?"You keep coming back. That means something to me. I will remember today.":"I would like that. Come back and talk with me again."}[topic];Save();}
 void OnGUI(){using(var uiScale=new PortraitUI.Scope())DrawUI();}
 void DrawUI(){
  if(uiFont)GUI.skin.font=uiFont;
  GUI.skin.label.fontSize=18;GUI.skin.label.wordWrap=true;GUI.skin.button.fontSize=17;int clockDepth=GUI.depth;GUI.depth=-100;calendarHUD.Draw(DisplayClock);GUI.depth=clockDepth;if((wheel&&wheel.IsOpen)||(commands&&commands.IsOpen))return;
  if(!talking&&!wheel){GUI.Label(new Rect(PortraitUI.Width/2-5,PortraitUI.Height/2-12,20,25),"·");GUI.Box(new Rect(15,PortraitUI.Height-90,PortraitUI.Width-30,75),"");GUI.Label(new Rect(25,PortraitUI.Height-84,PortraitUI.Width-50,65),"WASD move · E interact · F companion · B bench · C focus Doll · Scroll zoom · T time · F5 save · R return · Esc cursor");}
  if(Time.time<noticeUntil)GUI.Box(new Rect(24,PortraitUI.Height-134,PortraitUI.Width-48,40),notice);
  if(talking){float x=PortraitUI.Width*.18f,y=PortraitUI.Height*.57f,w=PortraitUI.Width*.64f;GUI.Box(new Rect(x-20,y-20,w+40,250),"");GUI.Label(new Rect(x,y,w,90),"Doll\n"+speech);string[] labels={"How do you like the park?","What are you doing today?","Let's spend time together."};for(int i=0;i<3;i++)if(GUI.Button(new Rect(x,y+95+i*36,w,32),labels[i])){Converse(i);if(i==2&&state.sharedRests>0)speech="I remember our quiet time on the bench. We have shared "+state.sharedRests+" rests here.";}if(GUI.Button(new Rect(x+w-100,y-12,100,30),"Goodbye"))CloseConversation();}
 }
}












