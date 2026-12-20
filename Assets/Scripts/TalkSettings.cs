using UnityEngine;
using UnityEngine.Windows.Speech;
using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using System.Runtime.InteropServices;

public partial class DollCommands {
 [Serializable]class Shortcut {public string phrase,target,name,voice;public int kind;}
 [Serializable]class ShortcutList {public List<Shortcut> entries=new();}
 readonly string[] kinds={"Website","App","File","Folder","Sequence"};
 ShortcutList shortcuts=new();

 string ShortcutPath=>Path.Combine(Application.persistentDataPath,"talk-shortcuts.json");
 public bool SettingsOpen {get;private set;}
 string phraseText="",destination="",feedback="";
 int kind,editing=-1;
 float endCapture;
 static string Normalize(string text)=>string.Join(" ",(text??"").Trim().TrimEnd('.','!','?',',').ToLowerInvariant().Split(new[]{' '},StringSplitOptions.RemoveEmptyEntries));
 internal IEnumerable<string> Vocabulary=>keywords.Concat(shortcuts.entries.Where(ActiveShortcut).Select(x=>x.phrase)).Distinct();
 internal void ReadShortcuts(){
  try{
   if(File.Exists(ShortcutPath))shortcuts=JsonUtility.FromJson<ShortcutList>(File.ReadAllText(ShortcutPath))??new ShortcutList();
   shortcuts.entries=(shortcuts.entries??new List<Shortcut>()).Where(x=>x!=null&&x.kind>=-1&&x.kind<5).ToList();
  }catch(Exception){shortcuts=new ShortcutList();feedback="Could not read shortcuts.";}
  BuildTemplates();
 }
 static bool ValidPhrase(string p)=>!string.IsNullOrWhiteSpace(p)&&p.Length<=72&&p.Any(char.IsLetter)&&p.All(c=>char.IsLetterOrDigit(c)||c==' '||c=='\''||c=='-');
 static bool ActiveShortcut(Shortcut x)=>string.IsNullOrEmpty(x.voice)&&x.kind>=0&&ValidPhrase(x.phrase)&&!string.IsNullOrWhiteSpace(x.target);
 internal static bool ResolveTarget(int type,string value,out string result){
  result=(value??"").Trim().Trim('"');
  if(string.IsNullOrEmpty(result))return false;
  if(type==4)return new VoiceSequence.Plan().Parse(result,out _);
  if(type==0){
   if(!result.Contains("://"))result="https://"+result;
   if(!Uri.TryCreate(result,UriKind.Absolute,out var url)||(url.Scheme!="https"&&url.Scheme!="http")||url.Host.Length==0||url.UserInfo.Length>0)return false;
   result=url.AbsoluteUri;return true;
  }
  if(result.Length<3||!char.IsLetter(result[0])||result[1]!=':'||result[2]!='\\')return false;
  if(type==3)return Directory.Exists(result);
  if(!File.Exists(result))return false;
  string ext=Path.GetExtension(result).ToLowerInvariant();
  if(type==1)return ext==".exe"||ext==".lnk";
  return type==2&&!new[]{".bat",".cmd",".com",".ps1",".vbs",".js",".hta",".scr",".reg",".msi",".url",".lnk",".exe"}.Contains(ext);
 }
 internal bool SaveShortcut(string phrase,int type,string target,bool remove=false){
  phrase=Normalize(phrase);
  if(!remove){
   if(!ValidPhrase(phrase)){feedback="Use a short spoken phrase.";return false;}
   if(keywords.Contains(phrase)||shortcuts.entries.Where((x,i)=>i!=editing).Any(x=>x.phrase==phrase)){feedback="That phrase is already in use.";return false;}
   if(type==4&&!new VoiceSequence.Plan().Parse(target,out feedback))return false;
   if(!ResolveTarget(type,target,out target)){feedback="Choose a valid "+kinds[type].ToLowerInvariant()+".";return false;}
  }
  var copy=new ShortcutList{entries=new List<Shortcut>(shortcuts.entries)};
  if(editing>=0)copy.entries.RemoveAt(editing);
  if(!remove)copy.entries.Insert(editing<0?0:editing,new Shortcut{phrase=phrase,kind=type,target=target,name=string.IsNullOrWhiteSpace(commandName)?phrase:commandName.Trim(),voice=audioData});
  if(!WriteRows(copy))return false;ClearEditor();return true;
 }
 bool WriteRows(ShortcutList copy){
  try{
   var tmp=ShortcutPath+".tmp";
   File.WriteAllText(tmp,JsonUtility.ToJson(copy,true));
   if(File.Exists(ShortcutPath))File.Replace(tmp,ShortcutPath,null);else File.Move(tmp,ShortcutPath);
  }catch(Exception){feedback="Could not save shortcuts.";return false;}
  shortcuts=copy;ResetKeywords();BuildTemplates();return true;
 }
 void ResetKeywords(){
  StopListening();
  if(recognizer!=null){recognizer.OnPhraseRecognized-=OnPhrase;recognizer.Dispose();recognizer=null;}
 }
 internal Action<string> LocalOpener=OpenSite;
 bool RunShortcut(Shortcut action){
  if(!ResolveTarget(action.kind,action.target,out var target)){Status="Shortcut target unavailable";return false;}
  if(action.kind==4){
   if(!quick||!IsOpen||runningSequence){Status="Use Talk for input sequences";return false;}
   var plan=new VoiceSequence.Plan();
   if(!plan.Parse(target,out var reason)){Status=reason;return false;}
   runningSequence=true;Status="";
   StartCoroutine(plan.Play(message=>{runningSequence=false;Status=message;if(message=="")Completed();else noticeUntil=Time.unscaledTime+2;}));
   return true;
  }
  try{
   if(action.kind==0)BrowserOpener(target);else LocalOpener(target);
   Status="Opened";Completed();return true;
  }catch(Exception ex){
   Debug.LogWarning("Shortcut open failed: "+ex.GetType().Name+" "+ex.HResult);
   Status=action.kind==2?"Check the default app for "+Path.GetExtension(target):"Could not open shortcut";return false;
  }
 }
 bool runningSequence,expanded,focusName;
 string commandName="",audioData="";
 Vector2 listScroll;
 AudioSource review;
 AudioClip recording;
 const int Rate=16000;
 readonly float[] takeBars=new float[17];
 int captured;
 void ClearEditor(){
  popup=0;renaming=false;StopCapture();ReleasePreview();editing=-1;expanded=focusName=focusUrl=false;
  kind=-1;commandName=audioData=phraseText=destination=feedback="";
  if(Event.current!=null)GUI.FocusControl(null);
 }
 public void TalkSettings(bool open){
  if(renaming)Rename();SettingsOpen=open;ClearEditor();StopListening();listScroll=Vector2.zero;
 }
 void ReleasePreview(){
  if(review){review.Stop();if(review.clip)Destroy(review.clip);review.clip=null;}
  Array.Clear(takeBars,0,takeBars.Length);
 }
 void Preview(float[] samples){
  ReleasePreview();
  if(!review){review=gameObject.AddComponent<AudioSource>();review.playOnAwake=false;review.spatialBlend=0;review.volume=.75f;}
  review.clip=AudioClip.Create("Command preview",samples.Length,1,Rate,false);
  review.clip.SetData(samples,0);
  for(int i=0;i<samples.Length;i++){
   int n=i*takeBars.Length/samples.Length;
   takeBars[n]=Mathf.Max(takeBars[n],Mathf.Abs(samples[i]));
  }
 }
 internal void StoreSamples(float[] samples){
  var bytes=new byte[samples.Length*2];
  for(int i=0;i<samples.Length;i++){
   short v=(short)(Mathf.Clamp(samples[i],-1,1)*32767);
   bytes[i*2]=(byte)v;bytes[i*2+1]=(byte)(v>>8);
  }
  audioData=Convert.ToBase64String(bytes);Preview(samples);
 }
 internal bool RestoreSamples(){
  if(string.IsNullOrEmpty(audioData))return false;
  try{
   var bytes=Convert.FromBase64String(audioData);
   if(bytes.Length<2||bytes.Length>Rate*20)return false;
   float[] samples=new float[bytes.Length/2];
   for(int i=0;i<samples.Length;i++)samples[i]=BitConverter.ToInt16(bytes,2*i)/32768f;
   Preview(samples);return true;
  }catch(FormatException){return false;}
 }
 internal void EditRow(int i){
  ClearEditor();editing=i;expanded=true;
  if(i<0){focusName=true;listScroll=Vector2.zero;return;}
  var item=shortcuts.entries[i];commandName=item.name??item.phrase;phraseText=item.phrase;
  kind=item.kind;destination=item.target;audioData=item.voice;RestoreSamples();
 }
 void StopCapture(){
  if(recording){Microphone.End(null);Destroy(recording);recording=null;}
  endCapture=0;
 }
 void BeginTake(){
  ResetKeywords();StopCapture();feedback="";
  if(review)review.Stop();
  try{recording=Microphone.Start(null,false,10,Rate);}catch(Exception){recording=null;}
  if(!recording){feedback="Check your default microphone.";return;}
  captured=0;endCapture=Time.unscaledTime+9;
 }
 void FinishTake(){
  if(!recording)return;
  int count=Mathf.Max(captured,Microphone.GetPosition(null));
  if(count>Rate/6){
   float[] raw=new float[count*recording.channels];recording.GetData(raw,0);
   float[] samples=new float[count];
   for(int i=0;i<count;i++)for(int ch=0;ch<recording.channels;ch++)samples[i]+=raw[i*recording.channels+ch]/recording.channels;
   if(samples.Any(v=>Mathf.Abs(v)>.0005f)){
    if(VoiceTemplate.Encode(samples)==null)feedback="Record a longer, clearer phrase.";
    else{StoreSamples(samples);phraseText="";feedback="";Persist();}
   }else feedback="No sound. Check your microphone.";
  }else feedback="Hold the recording a little longer.";
  StopCapture();
 }
 readonly float[] meter=new float[256];
 void CaptureUpdate(){
  if(!recording)return;
  captured=Mathf.Max(captured,Microphone.GetPosition(null));
  if(captured>=256){
   recording.GetData(meter,captured-256);
   float peak=0;foreach(float v in meter)peak=Mathf.Max(peak,Mathf.Abs(v));
   Array.Copy(takeBars,1,takeBars,0,takeBars.Length-1);takeBars[takeBars.Length-1]=peak;
  }
  if(Time.unscaledTime>=endCapture)FinishTake();
 }
 [StructLayout(LayoutKind.Sequential,CharSet=CharSet.Unicode)]struct FolderInfo {
  public IntPtr owner,root,display;public string title;public uint flags;public IntPtr callback,param;public int image;
 }
 [DllImport("shell32.dll",CharSet=CharSet.Unicode)]static extern IntPtr SHBrowseForFolderW(ref FolderInfo info);
 [DllImport("shell32.dll",CharSet=CharSet.Unicode)]static extern bool SHGetPathFromIDListW(IntPtr id,System.Text.StringBuilder path);
 internal static int LocalKind(string path){
  var ext=Path.GetExtension(path).ToLowerInvariant();
  return ext==".exe"||ext==".lnk"?1:2;
 }
 bool focusUrl;
 void Browse(bool folder){
  if(folder){
   var info=new FolderInfo{owner=GetActiveWindow(),title="Choose a folder",flags=0x41};
   var id=SHBrowseForFolderW(ref info);
   if(id==IntPtr.Zero)return;
   try{var path=new System.Text.StringBuilder(1024);if(SHGetPathFromIDListW(id,path)){kind=3;destination=path.ToString();feedback="";}}
   finally{Marshal.FreeCoTaskMem(id);}
   return;
  }
  var buf=Marshal.AllocHGlobal(8192);
  try{
   Marshal.WriteInt16(buf,0);

   const int keepShortcut=0x100000;
   var dialog=new OpenFileName{
    structSize=Marshal.SizeOf(typeof(OpenFileName)),owner=GetActiveWindow(),
    filter="Apps and shortcuts (*.exe, *.lnk)\0*.exe;*.lnk\0All files (*.*)\0*.*\0\0",
    file=buf,maxFile=4096,title="Choose an app, shortcut or file",
    flags=keepShortcut|0x1000|8|0x80000};
   if(GetOpenFileNameW(dialog)){
    destination=Marshal.PtrToStringUni(buf);
    kind=LocalKind(destination);feedback="";
   }
  }finally{Marshal.FreeHGlobal(buf);}
 }
 void Stroke(Vector2 a,Vector2 b,float weight,Color color){

  int count=Mathf.Max(1,Mathf.CeilToInt(Vector2.Distance(a,b)));
  for(int i=0;i<=count;i++){
   var p=Vector2.Lerp(a,b,i/(float)count);
   Fill(p.x-weight*.5f,p.y-weight*.5f,weight,weight,color);
  }
 }
 void Oval(Vector2 p,float rx,float ry,Color c,float start=0,float span=360){
  Vector2 At(float n){float angle=(start+span*n)*Mathf.Deg2Rad;return p+new Vector2(rx*Mathf.Cos(angle),ry*Mathf.Sin(angle));}
  for(int j=0;j<28;j++)Stroke(At(j/28f),At((j+1)/28f),1.45f,c);
 }
 bool Glyph(float x,float y,string icon,bool selected=false,bool enabled=true){
  var r=new Rect(x-19,y-19,38,38);var center=new Vector2(x,y);
  var c=DollMenuTheme.Ink(enabled?1:.26f);
  if(icon=="mic"||icon=="stop"){
   var old=GUI.color;var disk=icon=="mic"?new Color(.01f,.47f,.82f):new Color(.9f,.25f,.37f);
   GUI.DrawTexture(new Rect(x-17,y-17,34,34),Texture2D.whiteTexture,ScaleMode.StretchToFill,true,0,disk,0,17);
   GUI.color=old;c=Color.white;
  }else if(selected||r.Contains(Event.current.mousePosition))Fill(x-17,y-17,34,34,DollMenuTheme.Ink(.2f));
  void L(float a,float b,float d,float e)=>Stroke(center+new Vector2(a,b),center+new Vector2(d,e),1.65f,c);
  switch(icon){
   case "mic":Oval(center+Vector2.up*-6,3,3,c,180,180);L(-3,-6,-3,1);L(3,-6,3,1);Oval(center+Vector2.up,3,3,c,0,180);Oval(center+Vector2.up,6,6,c,0,180);L(0,7,0,10);L(-3,10,3,10);break;
   case "stop":Fill(x-5,y-5,10,10,c);break;
   case "play":for(int i=0;i<12;i++){float h=(12-i)*.62f;Fill(x-5+i,y-h,1.1f,h*2,c);}break;
   case "folder":L(-10,-7,-3,-7);L(-3,-7,0,-4);L(0,-4,10,-4);L(10,-4,10,8);L(10,8,-10,8);L(-10,8,-10,-7);L(-10,-1,10,-1);break;
   case "globe":Oval(center,10,10,c);Oval(center,4,10,c);L(-9,0,9,0);break;
   case "keys":L(-11,-7,11,-7);L(-11,7,11,7);L(-11,-7,-11,7);L(11,-7,11,7);for(int i=-8;i<=8;i+=4){Fill(x+i-1,y-4,2,2,c);Fill(x+i-1,y-1,2,2,c);}L(-5,4,5,4);break;
   case "+":L(0,-8,0,8);goto case "-";
   case "-":L(-8,0,8,0);break;
   case "check":L(-7,0,-2,5);L(-2,5,8,-6);break;
   case "back":L(5,-8,-3,0);L(-3,0,5,8);break;
   case "up":L(-5,3,0,-2);L(0,-2,5,3);break;
   case "down":L(-5,-3,0,2);L(0,2,5,-3);break;
  }
  return enabled&&GUI.Button(r,GUIContent.none,GUIStyle.none);
 }
 internal bool PreviewReady=>review&&review.clip;
 bool renaming;
 int lastRow=-1;
 float lastTap;
 internal bool NameFocused {get;private set;}
 public bool GeneralSettings {get;private set;}
 public bool InSettings=>GeneralSettings||SettingsOpen;
 internal bool desktopPage;
 bool? launchAtLogin;
 public void OpenSettings(){desktopPage=false;StopListening();launchAtLogin=DollStartup.State();GeneralSettings=true;}
 public void BackSettings(){if(desktopPage)desktopPage=false;else CloseSettings();}
 public void CloseSettings(){if(SettingsOpen)TalkSettings(false);GeneralSettings=false;}
 void DrawGeneral(){
  Styles();GUI.depth=-85;
  float height=desktopPage?486:426;
  float w=Mathf.Min(380,PortraitUI.MenuWidth-32),x=(PortraitUI.MenuWidth-w)/2,y=Mathf.Max(8,(PortraitUI.MenuHeight-height)*.74f);
  var box=new Rect(x,y,w,height);
  Fill(x,y,w,height,new Color(.016f,.055f,.09f,.91f));
  var old=GUI.color;GUI.color=DollMenuTheme.Cyan;GUI.Box(box,GUIContent.none,frame);GUI.color=old;
  GUI.Label(new Rect(x,y+6,w,42),desktopPage?"Desktop":"Settings",label);
  if(Glyph(x+25,y+27,"back")){BackSettings();return;}
  bool Row(int i,string text){
   var r=new Rect(x+18,y+57+i*60,w-36,48);
   Fill(r.x,r.y,r.width,r.height,DollMenuTheme.Ink(r.Contains(Event.current.mousePosition)?.22f:.1f));
   return GUI.Button(r,text,small);
  }
#if UNITY_STANDALONE_WIN && !UNITY_EDITOR
  var desk=DollDesktop.current;
  if(desktopPage&&desk){
   var o=desk.opt;
   string State(bool enabled)=>enabled?"On":"Off";
   if(Row(0,"Always on top: "+State(o.top))){o.top=!o.top;desk.Apply();}
   if(Row(1,"Borderless: "+State(o.borderless))){o.borderless=!o.borderless;desk.Apply();}
   if(Row(2,"Display: "+desk.DisplayName))desk.CycleDisplay();
   if(Row(3,"Auto ELF-MN1: "+State(o.sony)))desk.ToggleSony();
   if(Row(4,"Save power when idle: "+State(o.eco)))o.eco=!o.eco;
   if(Row(5,"Minimize to tray: "+State(o.tray)))o.tray=!o.tray;
   if(Row(6,"Quit game"))Application.Quit();
   return;
  }
  if(desk&&Row(5,"Desktop")){desktopPage=true;return;}
#endif
  if(Row(0,"Talk Settings"))TalkSettings(true);
  if(Row(1,AutoVoice?"Auto voice: On":"Auto voice: Off"))ToggleAutoVoice();
  if(Row(2,sim.view.fieldOfView>30?"Zoom view: Off":"Zoom view: On"))sim.view.fieldOfView=sim.view.fieldOfView>30?25:35;
  if(sim.audioFx&&Row(3,sim.audioFx.Muted?"Sound: Off":"Sound: On"))sim.audioFx.SetMuted(!sim.audioFx.Muted);
#if UNITY_STANDALONE_WIN && !UNITY_EDITOR
  if(Row(4,launchAtLogin.HasValue?"Start with Windows: "+(launchAtLogin.Value?"On":"Off"):"Windows startup unavailable")){
   launchAtLogin=launchAtLogin.HasValue?DollStartup.State(!launchAtLogin.Value):DollStartup.State();
  }
#endif
 }
 int popup;
 string entry="";
 float errorEnd;
 bool Persist(){
  if(editing<0)return false;
  var next=new ShortcutList{entries=new List<Shortcut>(shortcuts.entries)};
  next.entries[editing]=new Shortcut{name=commandName,phrase=phraseText,voice=audioData,kind=kind,target=destination};
  return WriteRows(next);
 }
 internal int RowCount=>shortcuts.entries.Count;
 internal bool IsBlank=>editing>=0&&!expanded&&string.IsNullOrEmpty(commandName)&&kind<0;
 internal void AddBlank(){
  var next=new ShortcutList{entries=new List<Shortcut>(shortcuts.entries)};
  next.entries.Insert(0,new Shortcut{kind=-1,name="",phrase="",target="",voice=""});
  if(!WriteRows(next))return;
  EditRow(0);expanded=false;listScroll=Vector2.zero;renaming=focusName=true;
 }
 internal void Rename(string value=null){
  if(!renaming)return;
  renaming=false;focusName=false;
  commandName=(value??commandName).Trim();
  Persist();
 }
 internal void ExitSettingsLayer(){
  if(popup!=0){popup=0;focusUrl=false;}
  else if(renaming){renaming=false;commandName=shortcuts.entries[editing].name??shortcuts.entries[editing].phrase;}
  else TalkSettings(false);
 }
 internal static string Chord(Event e){
  string key="";
  if(e.type==EventType.MouseDown)key=e.button==0?"Click":e.button==1?"Right Click":e.button==2?"Middle Click":"";
  else if(e.type==EventType.KeyDown){
   var k=e.keyCode;
   if(k==KeyCode.None||k==KeyCode.Escape||(int)k>=(int)KeyCode.RightShift&&(int)k<=(int)KeyCode.LeftAlt)return "";
   key=k.ToString();
   if(key.StartsWith("Alpha"))key=key.Substring(5);
   if(key.EndsWith("Arrow"))key=key.Substring(0,key.Length-5);
   if(key=="Return"||key=="KeypadEnter")key="Enter";
  }
  if(key=="")return "";
  return (e.control?"Ctrl+":"")+(e.alt?"Alt+":"")+(e.shift?"Shift+":"")+(e.command?"Win+":"")+key;
 }
 void Prompt(float cx,float cy,float width,GUIStyle hint,GUIStyle input){
  var e=Event.current;
  float w=width-34,x=cx-w/2,y=cy-58;
  Fill(x,y,w,116,new Color(.015f,.067f,.10f,1));
  Fill(x,y,w,2,DollMenuTheme.Cyan);
  GUI.Label(new Rect(x,y+4,w,34),popup==1?"Website":"Press a shortcut",small);
  var cancel=new Rect(x+3,y+1,41,40);
  if(Glyph(x+23,y+21,"back")){popup=0;return;}
  var box=new Rect(x+12,y+43,w-64,40);
  bool accept=false;
  if(popup==1){
   GUI.SetNextControlName("url");
   entry=GUI.TextField(box,entry,2048,input);
   if(focusUrl&&e.type==EventType.Repaint){GUI.FocusControl("url");focusUrl=false;}
   accept=e.type==EventType.KeyDown&&e.keyCode==KeyCode.Return;
  }else{
   if((e.type==EventType.KeyDown||e.type==EventType.MouseDown)&&!cancel.Contains(e.mousePosition)&&
      !new Rect(x+w-52,y+40,52,45).Contains(e.mousePosition)){
    var combo=Chord(e);
    if(combo!=""){
     if(new VoiceSequence.Plan().Parse(combo,out _)){entry=combo;feedback="";}
     else feedback="Unsupported shortcut";
    }
    e.Use();
   }
   GUI.Label(box,entry==""?"Key or mouse button":entry,small);
  }
  if(Glyph(x+w-29,y+63,"check")||accept){
   if(ResolveTarget(popup==1?0:4,entry,out var text)){
    destination=text;kind=popup==1?0:4;
    if(Persist()){popup=0;feedback="";}
   }else feedback=popup==1?"Enter a valid URL.":"Press a combination first.";
  }
  if(feedback!="")GUI.Label(new Rect(x+12,y+83,w-24,28),feedback,hint);
 }
 void ToolsRow(float at,float col){
  bool busy=recording;
  float mid=at+27;
  Fill(0,at,col*2,54,new Color(.04f,.18f,.23f,.64f));
  if(Glyph(23,mid,busy?"stop":"mic")){if(busy)FinishTake();else BeginTake();}
  if(Glyph(60,mid,review&&review.isPlaying?"stop":"play",false,PreviewReady&&!busy)){
   if(review.isPlaying)review.Stop();else review.Play();
  }
  float step=(col-86)/takeBars.Length;
  for(int j=0;j<takeBars.Length;j++){
   float h=2+Mathf.Min(24,Mathf.Sqrt(takeBars[j])*40);
   Fill(80+j*step,mid-h/2,step*.62f,h,DollMenuTheme.Ink(review&&review.isPlaying&&j<=review.time/review.clip.length*takeBars.Length?1:.52f));
  }
  Fill(col,at+6,1,42,DollMenuTheme.Ink(.3f));
  if(Glyph(col*1.18f,mid,"folder",kind>0&&kind<4,!busy)){
   var prior=destination;int priorKind=kind;Browse(false);
   if(destination!=prior){
    if(ResolveTarget(kind,destination,out _))Persist();
    else{feedback="Unsupported file";destination=prior;kind=priorKind;}
   }
  }
  if(Glyph(col*1.5f,mid,"globe",kind==0,!busy)){popup=1;entry=kind==0?destination:"";focusUrl=true;feedback="";}
  if(Glyph(col*1.82f,mid,"keys",kind==4,!busy)){popup=2;entry="";feedback="";GUI.FocusControl(null);}
 }
 public void DrawSettings(){
  Styles();GUI.depth=-85;
  float width=Mathf.Min(410,PortraitUI.MenuWidth-16),x=(PortraitUI.MenuWidth-width)/2,y=PortraitUI.MenuHeight-565;
  var box=new Rect(x,y,width,542);
  Fill(x,y,width,542,new Color(.016f,.055f,.09f,.91f));
  Color old=GUI.color;GUI.color=DollMenuTheme.Cyan;GUI.Box(box,GUIContent.none,frame);GUI.color=old;
  GUI.Label(new Rect(x,y+6,width,42),"Talk Settings",label);
  var hint=new GUIStyle(small){fontSize=14,alignment=TextAnchor.MiddleLeft,clipping=TextClipping.Clip,wordWrap=false};
  var input=new GUIStyle(field){fontSize=15,padding=new RectOffset(7,5,5,3)};
  if(popup!=0){Prompt(box.center.x,box.center.y,width,hint,input);return;}
  var e=Event.current;
  if(renaming&&e.type==EventType.KeyDown&&(e.keyCode==KeyCode.Return||e.keyCode==KeyCode.KeypadEnter)){Rename();e.Use();}
  if(renaming&&e.type==EventType.MouseDown&&!new Rect(x+10,y+96+editing*51-listScroll.y,width-111,46).Contains(e.mousePosition))Rename();
  if(Glyph(x+25,y+27,"back")){TalkSettings(false);return;}
  float area=width-64,col=area/2;
  GUI.Label(new Rect(x+10,y+55,area,30),"COMMAND",small);
  Fill(x+10,y+89,width-20,1,DollMenuTheme.Ink(.6f));
  Fill(x+width-50,y+55,1,472,DollMenuTheme.Ink(.32f));
  if(Glyph(x+width-26,y+114,"+",false,!recording))AddBlank();
  if(Glyph(x+width-26,y+158,"-",false,editing>=0&&!recording))SaveShortcut("",0,"",true);
  var viewport=new Rect(x+10,y+96,area+3,430);
  float height=RowCount*51+(expanded?58:0);
  listScroll=GUI.BeginScrollView(viewport,listScroll,new Rect(0,0,area,Mathf.Max(430,height)),false,false,GUIStyle.none,GUIStyle.none);
  float row=0;
  for(int i=0;i<RowCount;i++){
   var item=shortcuts.entries[i];var r=new Rect(0,row,area,46);
   bool selected=i==editing;
   Fill(0,row,area,46,DollMenuTheme.Ink(selected?.19f:r.Contains(e.mousePosition)?.13f:.065f));
   if(selected&&renaming){
    GUI.SetNextControlName("rowname");
    commandName=GUI.TextField(new Rect(4,row+5,area-48,36),commandName,60,input);
    if(focusName&&e.type==EventType.Repaint){GUI.FocusControl("rowname");focusName=false;}
    if(e.type==EventType.Repaint)NameFocused=GUI.GetNameOfFocusedControl()=="rowname";
   }else{
    var text=item.name??item.phrase??"";
    GUI.Label(new Rect(10,row,area-54,46),text,hint);
    if(!recording&&e.type==EventType.MouseDown&&e.button==0&&new Rect(0,row,area-42,46).Contains(e.mousePosition)){
     if(!selected){EditRow(i);expanded=false;}
     bool twice=lastRow==i&&Time.unscaledTime-lastTap<.55f;
     lastRow=i;lastTap=Time.unscaledTime;
     if(twice||e.clickCount>=2||string.IsNullOrEmpty(text)){renaming=focusName=true;lastRow=-1;}
     e.Use();
    }
   }
   if(Glyph(area-21,row+23,selected&&expanded?"up":"down",false,!recording)){
    if(!selected)EditRow(i);else expanded=!expanded;
    if(expanded)listScroll.y=Mathf.Max(listScroll.y,row+108-430);
   }
   row+=51;
   if(editing==i&&expanded){ToolsRow(row,col);row+=58;}
  }
  GUI.EndScrollView();
  if(feedback!=""&&popup==0){
   if(errorEnd==0)errorEnd=Time.unscaledTime+3;
   GUI.Label(new Rect(x+10,y+500,area,32),feedback,hint);
   if(Time.unscaledTime>errorEnd){feedback="";errorEnd=0;}
  }
 }
}
