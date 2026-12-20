using UnityEngine;

internal sealed class MemoryMatch {
 static readonly string[][] symbols={
  new[]{"Anchor","Attacker","Breaker","Supporter","Sweeper","Tanker"},
  new[]{"Caelum","Chaos","Homines","Lux","Nox","Terra"}
 };
 readonly DollLife sim;
 readonly Texture2D[] icons=new Texture2D[6];
 readonly System.Random rng=new();
 readonly int[] deck=new int[12];
 readonly bool[] found=new bool[12];
 readonly float[] flip=new float[12];
 int first=-1,second=-1,pressed=-1;
 readonly string[] chosen=new string[6];
 internal string Symbol(int slot)=>chosen[slot];
 float resolveAt,start,winAt;
 Quaternion originalView,boardView;
 GUIStyle style;
 internal bool Open{get;private set;}
 internal int Pairs{get;private set;}
 internal int Turns{get;private set;}
 internal int Value(int i)=>deck[i];
 internal bool Loaded=>System.Array.TrueForAll(icons,x=>x!=null);
 internal MemoryMatch(DollLife owner){sim=owner;}
 internal void Begin(){
  Open=true;
  var camera=sim.view;
  originalView=camera.transform.localRotation;
  var head=camera.transform.InverseTransformPoint(sim.motion.head.position);
  float pitch=Mathf.Atan2(head.y,head.z);
  float offset=Mathf.Atan(.32f*Mathf.Tan(camera.fieldOfView*Mathf.Deg2Rad*.5f));
  boardView=originalView*Quaternion.Euler(Mathf.Clamp((offset-pitch)*Mathf.Rad2Deg,-20,20),0,0);
  Shuffle();sim.rps.StartCardIntro();
  sim.audioFx.Cue(DollRps.Announce);
  sim.remarks?.Interact();
 }
 void Shuffle(){

  for(int family=0;family<2;family++){
   var pool=(string[])symbols[family].Clone();
   for(int i=0;i<3;i++){
    int j=rng.Next(i,pool.Length),slot=family*3+i;
    chosen[slot]=pool[j];pool[j]=pool[i];
    icons[slot]=Resources.Load<Texture2D>("MemorySymbols/Icon_"+(family==0?"Role_":"Element_")+chosen[slot]);
   }
  }
  first=second=pressed=-1;Pairs=Turns=0;
  for(int i=0;i<12;i++){
   found[i]=false;flip[i]=0;
   int j=rng.Next(i+1);deck[i]=deck[j];deck[j]=i/2;
  }
  start=Time.unscaledTime;
 }
 internal void Exit(){
  Open=false;pressed=-1;sim.view.transform.localRotation=originalView;sim.SyncViewPitch();
  sim.audioFx.PlayUi(sim.audioFx.back);
 }
 internal bool Select(int i){
  if(!Open||sim.rps.CardIntro||second>=0||i<0||i>=12||found[i]||first==i||flip[i]>.05f)return false;
  sim.remarks?.Interact();
  if(first<0)first=i;
  else{second=i;Turns++;resolveAt=Time.unscaledTime+(deck[first]==deck[i]?.46f:.96f);}
  sim.audioFx.PlayUi(sim.audioFx.menuOpen);
  return true;
 }
 internal void Tick(){
  float now=Time.unscaledTime;
  if(sim.rps.CardIntro)sim.view.transform.localRotation=Quaternion.Slerp(originalView,boardView,Mathf.SmoothStep(0,1,(now-start)/.55f));
  if(second>=0&&now>=resolveAt){
   if(deck[first]==deck[second]){
    found[first]=found[second]=true;Pairs++;
    sim.audioFx.PlayUi(sim.audioFx.confirm);
    if(Pairs==6){winAt=now;sim.mood.Enjoy(4);sim.audioFx.Cue(DollRps.Mission);}
   }
   first=second=-1;
  }
  for(int i=0;i<12;i++)flip[i]=Mathf.MoveTowards(flip[i],found[i]||i==first||i==second?1:0,Time.unscaledDeltaTime*5);
 }
 const float ScaleFactor=1.04f;
 float Scale=>PortraitUI.Scale*ScaleFactor;
 float X=>Screen.width/(2*Scale)-210;
 float Y=>Screen.height/Scale-470;
 internal Rect Tile(int i)=>new Rect(X+10+(i%4)*102,Y+57+i/4*102,94,94);
 Rect Back=>new Rect(X+10,Y+370,94,50);
 Rect Replay=>new Rect(X+112,Y+370,298,50);
 int Hit(Vector2 p){
  if(Back.Contains(p))return 12;
  if(sim.rps.CardIntro)return -1;
  if(Pairs==6&&Replay.Contains(p)&&Time.unscaledTime>winAt+.4f)return 13;
  for(int i=0;i<12;i++)if(Tile(i).Contains(p))return i;
  return -1;
 }
 internal void Pointer(Vector2 pixel,int phase){
  int hit=Hit(pixel/Scale);
  if(phase==0)pressed=hit;
  if(phase==3)pressed=-1;
  if(phase!=2)return;
  int choice=pressed;pressed=-1;
  if(hit!=choice||hit<0)return;
  if(hit==12)Exit();else if(hit==13)Shuffle();else Select(hit);
 }
 static void Fill(Rect r,Color color){
  var old=GUI.color;GUI.color=color;GUI.DrawTexture(r,Texture2D.whiteTexture);GUI.color=old;
 }
 void Text(Rect r,string title,int size,Color color,TextAnchor align=TextAnchor.MiddleCenter){
  style??=new GUIStyle(GUI.skin.label){font=sim.uiFont,wordWrap=false};
  style.fontSize=size;style.normal.textColor=color;style.alignment=align;
  GUI.Label(r,title,style);
 }
 static readonly Color dark=new Color(.018f,.064f,.095f,.92f);
 internal void Draw(){
  if(Event.current.type!=EventType.Repaint)return;
  var cyan=DollMenuTheme.Cyan;
  if(sim.rps.CardIntro){Text(Back,"Back",18,cyan);return;}
  float x=X,y=Y;
  Fill(new Rect(x,y,420,431),new Color(.012f,.042f,.07f,.72f));
  Fill(new Rect(x,y,420,2),cyan);
  Text(new Rect(x+11,y+5,225,44),"MATCH",20,cyan,TextAnchor.MiddleLeft);
  Text(new Rect(x+204,y+5,205,44),Pairs+" / 6     "+Turns+" turns",17,Color.white,TextAnchor.MiddleRight);
  for(int i=0;i<12;i++){
   Rect r=Tile(i);float f=flip[i];
   float width=Mathf.Max(.02f,Mathf.Abs(Mathf.Cos(f*Mathf.PI)));
   r.x+=r.width*(1-width)/2;r.width*=width;
   bool up=f>=.5f;
   Fill(r,DollMenuTheme.Ink(found[i]?.45f:up||pressed==i?1:.31f));
   if(r.width<5)continue;
   Fill(new Rect(r.x+1,r.y+1,r.width-2,r.height-2),found[i]?new Color(.02f,.25f,.29f,.96f):dark);
   var matrix=GUI.matrix;
   Vector3 pivot=r.center;
   GUI.matrix=matrix*Matrix4x4.Translate(pivot)*Matrix4x4.Scale(new Vector3(width,1,1))*Matrix4x4.Translate(-pivot);
   if(up){
    var old=GUI.color;
    GUI.color=deck[i]<3?cyan:Color.white;
    GUI.DrawTexture(new Rect(r.center.x-29,r.y+5,58,58),icons[deck[i]],ScaleMode.ScaleToFit);
    GUI.color=old;
    Text(new Rect(r.center.x-46,r.y+62,92,26),chosen[deck[i]],14,Color.white);
    if(found[i])Fill(new Rect(r.center.x-11,r.yMax-4,22,2),cyan);
   }else{
    GUI.matrix=GUI.matrix*Matrix4x4.Translate(pivot)*Matrix4x4.Rotate(Quaternion.Euler(0,0,45))*Matrix4x4.Translate(-pivot);
    Fill(new Rect(r.center.x-14,r.center.y-14,28,28),DollMenuTheme.Ink(.75f));
    Fill(new Rect(r.center.x-12.5f,r.center.y-12.5f,25,25),dark);
    Fill(new Rect(r.center.x-4,r.center.y-4,8,8),cyan);
   }
   GUI.matrix=matrix;
  }
  Fill(Back,DollMenuTheme.Ink(.12f));Text(Back,"Back",18,cyan);
  if(Pairs==6){Fill(Replay,cyan);Text(Replay,"All matched  ·  Play again",18,dark);}
  else for(int i=0;i<6;i++)Fill(new Rect(x+120+i*49,y+394,39,4),DollMenuTheme.Ink(i<Pairs?1:.22f));
 }
}
