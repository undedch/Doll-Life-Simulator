using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using System.Threading.Tasks;
using UnityEngine;

public partial class DollCommands {
 bool playerOpen,shuffle,repeat,compact;
 public bool PlayerVisible=>playerOpen;
 float level=.4f,nextScan;
 Vector2 songScroll;
 Task<List<string>> scan;
 string scannedRoot,folderError;
 readonly float[] bins=new float[512],bars=new float[22];
 GUIStyle deckText;
 static readonly Color ice=DollMenuTheme.Cyan;
 static readonly Color dark=new Color(.015f,.045f,.065f,.85f);
 public void OpenPlayer(){
  bool restoring=compact;
  if(!IsOpen)sim.BeginConversation();
  FullPanel();playerOpen=true;focusInput=false;compact=false;
  if(!restoring)songScroll.y=Mathf.Max(0,(CurrentIndex-1)*37);
  BeginScan();
 }
 void BeginScan(){
  if(scan!=null)return;
  string root=scannedRoot=MusicFolder;
  nextScan=Time.unscaledTime+2;
  scan=Task.Run(()=>{
   var list=new List<string>();
   var dirs=new Stack<string>();dirs.Push(root);
   while(dirs.Count>0){
    var dir=dirs.Pop();
    try{
     foreach(var file in Directory.EnumerateFiles(dir))
      if(Supported(file)&&new FileInfo(file).Length>0)list.Add(file);
     foreach(var child in Directory.EnumerateDirectories(dir))
      if((File.GetAttributes(child)&FileAttributes.ReparsePoint)==0)dirs.Push(child);
    }catch(Exception e)when(e is IOException||e is UnauthorizedAccessException){if(dir==root)throw;}
   }
   list.Sort(StringComparer.OrdinalIgnoreCase);return list;
  });
 }
 void UpdateLibrary(){
  if(scan!=null&&scan.IsCompleted){
   var result=scan;scan=null;
   if(result.IsFaulted){Debug.LogWarning(result.Exception.GetBaseException().Message);folderError="Cannot read music folder";}
   else if(scannedRoot==MusicFolder){
    folderError=null;
    var files=result.Result;
    if(!files.SequenceEqual(playlist.files,StringComparer.OrdinalIgnoreCase)){
     string selected=Songs.Count==0?null:Songs[playlist.index];
     int keep=files.FindIndex(x=>string.Equals(x,selected,StringComparison.OrdinalIgnoreCase));
     if(keep<0){StopMusic();Music.clip=null;}
     playlist.files=files;playlist.index=Mathf.Max(0,keep);SavePlaylist();
     songScroll.y=Mathf.Min(songScroll.y,Mathf.Max(0,files.Count*37-180));
    }
   }
  }
  if((playerOpen||compact)&&Time.unscaledTime>=nextScan)BeginScan();
  if(!playerOpen&&!compact)return;
  if(Music.isPlaying)Music.GetSpectrumData(bins,0,FFTWindow.BlackmanHarris);
  for(int i=0;i<bars.Length;i++){
   int start=(int)Mathf.Pow(460,i/22f),end=(int)Mathf.Pow(460,(i+1)/22f);
   float peak=0;
   if(Music.isPlaying)for(int j=start;j<Mathf.Max(start+1,end);j++)peak=Mathf.Max(peak,bins[j]);
   bars[i]=Mathf.Max(bars[i]-Time.unscaledDeltaTime*1.8f,Mathf.Clamp01(Mathf.Log10(1+peak*1800)/2.5f));
  }
 }
 static string Clock(float sec)=>((int)sec/60).ToString("00")+":"+((int)sec%60).ToString("00");
 void Fill(float x,float y,float w,float h,Color color){
  if(w<=0||h<=0)return;
  var old=GUI.color;GUI.color=color;GUI.DrawTexture(new Rect(x,y,w,h),Texture2D.whiteTexture);GUI.color=old;
 }
 void Caption(Rect r,string text,int size,Color color,TextAnchor align=TextAnchor.MiddleCenter){
  deckText.fontSize=size;deckText.alignment=align;deckText.normal.textColor=color;
  GUI.Label(r,text,deckText);
 }
 bool Key(Rect r,string text,bool lit=false){
  bool hot=r.Contains(Event.current.mousePosition);
  Fill(r.x,r.y,r.width,r.height,DollMenuTheme.Ink(lit?.82f:hot?.26f:.11f));
  Fill(r.x,r.y,r.width,1,DollMenuTheme.Ink(lit?1:.4f));
  Caption(r,text,15,lit?dark:ice);
  return GUI.Button(r,GUIContent.none,GUIStyle.none);
 }
 float Slider(Rect r,float value){
  float pct=GUI.HorizontalSlider(r,value,0,1,GUIStyle.none,GUIStyle.none);
  Fill(r.x,r.center.y-2,r.width,4,DollMenuTheme.Ink(.18f));
  Fill(r.x,r.center.y-2,r.width*pct,4,ice);
  Fill(r.x+(r.width-8)*pct,r.center.y-7,8,14,ice);return pct;
 }
 void Transport(int i,float x){
  Rect r=new Rect(x,177,43,40);
  bool click=Key(r,"");
  var c=ice;float a=r.center.x,y=r.center.y;
  if(i==2){Fill(a-6,y-8,4,16,c);Fill(a+2,y-8,4,16,c);}
  else if(i==3)Fill(a-7,y-7,14,14,c);
  else{
   int dir=i==0?-1:1;
   for(int j=0;j<12;j++)Fill(a+dir*(j-5),y-8+j*.6f,1.2f,16-1.2f*j,c);
   if(i!=1)Fill(a+dir*8,y-8,3,16,c);
  }
  if(!click||Songs.Count==0)return;
  if(i==0)NextSong(-1);else if(i==1)PlayMusic();else if(i==2){if(Music.isPlaying)PauseMusic();else if(paused)PlayMusic();}
  else if(i==3)StopMusic();else NextSong();
 }
 internal Rect MiniVisualizer => new Rect(PortraitUI.MenuWidth*.5f-132,PortraitUI.MenuHeight-65,264,65);
 internal bool MiniVisible => compact&&!IsOpen&&!sim.ControlsBlocked;
 internal void MinimizePlayer(){
  Close();compact=true;noticeUntil=0;
 }
 internal bool TryRestorePlayer(Vector2 screenPoint){
  if(!MiniVisible||sim.wheel.OpenButton.Contains(screenPoint)||!MiniVisualizer.Contains(screenPoint/PortraitUI.MenuScale))return false;
  OpenPlayer();return true;
 }
 void Spectrum(float x,float bottom){
  for(int i=0;i<bars.Length;i++){
   int n=Mathf.RoundToInt(bars[i]*9);
   for(int j=0;j<9;j++)Fill(x+i*4.8f,bottom-j*4,3.4f,3,DollMenuTheme.Ink(j<n?.88f:.14f));
  }
 }
 void DrawMini(){

  var r=MiniVisualizer;
  var menu=sim.wheel.OpenButton;
  float scale=PortraitUI.MenuScale;
  float half=menu.width/(2*scale);
  float bottom=r.yMax-5;
  for(int i=0;i<bars.Length;i++){
   float offset=(i+.5f)*6;
   float headroom=offset<half+2 ? bottom-menu.yMax/scale-2 :
      Mathf.Lerp(31,54,Mathf.SmoothStep(0,1,(offset-half)/40));
   int count=1+Mathf.RoundToInt(bars[i]*(Mathf.Floor(headroom/4)-1));
   for(int j=0;j<count;j++){
    Color ink=DollMenuTheme.Ink(j==0?.62f:.92f);
    Fill(r.center.x-offset-2,bottom-3-4*j,4,3,ink);
    Fill(r.center.x+offset-2,bottom-3-4*j,4,3,ink);
   }
  }
 }
 void DrawPlayer(){
  Styles();
  if(deckText==null)deckText=new GUIStyle(GUI.skin.label){font=sim.uiFont,wordWrap=false,richText=false,clipping=TextClipping.Clip,padding=new RectOffset()};
  float w=400,h=Mathf.Min(500,PortraitUI.MenuHeight-210);
  var box=new Rect((PortraitUI.MenuWidth-w)/2,Mathf.Max(184,PortraitUI.MenuHeight-h-32),w,h);
  int oldDepth=GUI.depth;GUI.depth=-70;
  GUI.BeginGroup(box);
  Color prior=GUI.color;GUI.color=DollMenuTheme.Panel;GUI.Box(new Rect(1,1,w-2,h-2),GUIContent.none,panel);
  GUI.color=ice;GUI.Box(new Rect(0,0,w,h),GUIContent.none,frame);GUI.color=prior;
  Fill(16,22,21,2,ice);Fill(16,27,21,1,ice);
  Caption(new Rect(45,5,142,38),"DOLL PLAYER",17,ice,TextAnchor.MiddleLeft);
  if(Key(new Rect(190,7,96,34),"Folder")){
   try{Directory.CreateDirectory(MusicFolder);Application.OpenURL(new Uri(MusicFolder+Path.DirectorySeparatorChar).AbsoluteUri);}
   catch(Exception){folderError="Cannot open music folder";}
  }
  if(Key(new Rect(292,7,48,34),"–"))MinimizePlayer();
  if(Key(new Rect(346,7,42,34),"×"))Close();

  var clip=Music.clip;
  float seconds=clip?Music.time:0;
  Caption(new Rect(17,51,112,40),Clock(seconds),28,ice);
  Spectrum(20,130);
  Fill(134,58,1,73,DollMenuTheme.Ink(.25f));
  string title=Songs.Count>0?CurrentSong:"No tracks yet";
  GUI.BeginGroup(new Rect(146,54,232,36));
  deckText.fontSize=19;
  float len=deckText.CalcSize(new GUIContent(title)).x;
  float offset=len<=230?0:Mathf.Repeat(Time.unscaledTime*32,len+48);
  Caption(new Rect(-offset,0,len+4,36),title,19,ice,TextAnchor.MiddleLeft);
  if(len>230)Caption(new Rect(len+48-offset,0,len+4,36),title,19,ice,TextAnchor.MiddleLeft);
  GUI.EndGroup();
  string info=clip?Clock(clip.length)+"    "+(clip.frequency/1000f).ToString("0.#")+" kHz    "+(clip.channels==1?"MONO":"STEREO"):"MP3   /   WAV   /   OGG";
  Caption(new Rect(146,86,233,22),info,13,DollMenuTheme.Ink(.82f),TextAnchor.MiddleLeft);
  Caption(new Rect(146,108,46,30),"VOL",13,ice,TextAnchor.MiddleLeft);
  level=Slider(new Rect(190,108,151,30),level);
  Caption(new Rect(343,108,41,30),Mathf.RoundToInt(level*100).ToString(),14,ice);
  float progress=clip&&clip.length>0?seconds/clip.length:0;
  float seek=Slider(new Rect(16,141,368,34),progress);
  if(clip&&Mathf.Abs(seek-progress)>.0001f)Music.time=Mathf.Min(seek*clip.length,clip.length-.001f);
  for(int i=0;i<5;i++)Transport(i,14+i*46);
  if(Key(new Rect(249,177,66,40),"Shuffle",shuffle))shuffle=!shuffle;
  if(Key(new Rect(320,177,66,40),"Repeat",repeat))repeat=!repeat;
  {
   Fill(14,231,372,1,DollMenuTheme.Ink(.4f));
   string state=folderError??(Loading?"Loading":Music.isPlaying?"Playing":paused?"Paused":Status=="Couldn't play this song"?"Decode failed":"Stopped");
   Caption(new Rect(17,234,190,32),"PLAYLIST   /   "+Songs.Count,14,ice,TextAnchor.MiddleLeft);
   Caption(new Rect(207,234,175,32),state,14,ice,TextAnchor.MiddleRight);
   if(Songs.Count==0){
    Caption(new Rect(12,280,376,36),"Add audio files to",17,ice);
    Caption(new Rect(12,315,376,34),"Documents / Doll Life Simulator / Music",16,ice);
    Caption(new Rect(12,353,376,30),"Tracks appear automatically",14,DollMenuTheme.Ink(.8f));
   }else{
    var viewport=new Rect(14,268,372,h-282);
    songScroll=GUI.BeginScrollView(viewport,songScroll,new Rect(0,0,349,Songs.Count*37));
    int first=Mathf.Max(0,(int)(songScroll.y/37));
    for(int i=first;i<Songs.Count&&i<=first+7;i++){
     float y=i*37;bool selected=i==CurrentIndex;
     if(selected)Fill(0,y,349,36,DollMenuTheme.Ink(.19f));
     if(selected)Fill(0,y,3,36,ice);
     Caption(new Rect(5,y,37,36),(i+1).ToString("00"),14,DollMenuTheme.Ink(.75f));
     Caption(new Rect(47,y,255,36),Path.GetFileNameWithoutExtension(Songs[i]),16,ice,TextAnchor.MiddleLeft);
     Caption(new Rect(302,y,45,36),Path.GetExtension(Songs[i]).TrimStart('.').ToUpperInvariant(),12,DollMenuTheme.Ink(.7f));
     if(GUI.Button(new Rect(0,y,349,36),GUIContent.none,GUIStyle.none))PlayIndex(i);
    }
    GUI.EndScrollView();
   }
  }
  GUI.EndGroup();GUI.depth=oldDepth;
 }
}
