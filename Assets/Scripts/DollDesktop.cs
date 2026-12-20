#if UNITY_STANDALONE_WIN
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using UnityEngine;

public sealed partial class DollDesktop:MonoBehaviour {
 [StructLayout(LayoutKind.Sequential)] struct Box {public int x,y,right,bottom; public int W=>right-x;public int H=>bottom-y;}
 [StructLayout(LayoutKind.Sequential,CharSet=CharSet.Unicode)] struct Monitor {
  public int size;public Box bounds,work;public int flags;
  [MarshalAs(UnmanagedType.ByValTStr,SizeConst=32)] public string device;
 }
 [StructLayout(LayoutKind.Sequential,CharSet=CharSet.Unicode)] struct Device {
  public int size;
  [MarshalAs(UnmanagedType.ByValTStr,SizeConst=32)] public string name;
  [MarshalAs(UnmanagedType.ByValTStr,SizeConst=128)] public string title;
  public int flags;
  [MarshalAs(UnmanagedType.ByValTStr,SizeConst=128)] public string id;
  [MarshalAs(UnmanagedType.ByValTStr,SizeConst=128)] public string key;
 }
 delegate bool MonitorProc(IntPtr h,IntPtr dc,IntPtr rect,IntPtr data);
 [DllImport("user32")] static extern bool EnumDisplayMonitors(IntPtr dc,IntPtr clip,MonitorProc cb,IntPtr data);
 [DllImport("user32",CharSet=CharSet.Unicode)] static extern bool GetMonitorInfo(IntPtr h,ref Monitor m);
 [DllImport("user32",CharSet=CharSet.Unicode)] static extern bool EnumDisplayDevices(string device,int index,ref Device info,int flags);
 [DllImport("user32")] static extern IntPtr MonitorFromWindow(IntPtr h,int flags);
 [DllImport("user32")] static extern int GetWindowLongW(IntPtr h,int index);
 [DllImport("user32")] static extern int SetWindowLongW(IntPtr h,int index,int value);
 [DllImport("user32")] static extern bool GetWindowRect(IntPtr h,out Box b);
 [DllImport("user32")] static extern bool GetClientRect(IntPtr h,out Box b);
 [DllImport("user32")] static extern uint GetDpiForWindow(IntPtr hwnd);
 [DllImport("user32")] static extern bool AdjustWindowRectExForDpi(ref Box b,int style,bool menu,int ex,uint dpi);
 [DllImport("advapi32",CharSet=CharSet.Unicode)] static extern int RegGetValueW(IntPtr root,string key,string name,uint flags,IntPtr type,byte[] data,ref uint size);
 static string HardwareTitle(string path){
  if(string.IsNullOrEmpty(path))return null;
  var parts=path.Split('#');
  if(parts.Length<3)return null;
  var data=new byte[4096];uint size=(uint)data.Length;
  string key=@"SYSTEM\CurrentControlSet\Enum\DISPLAY\"+parts[1]+"\\"+parts[2]+@"\Device Parameters";
  if(RegGetValueW(new IntPtr(unchecked((int)0x80000002)),key,"EDID",8,IntPtr.Zero,data,ref size)!=0||size<128)return null;
  for(int i=54;i<=108;i+=18)
   if(data[i]==0&&data[i+1]==0&&data[i+3]==252)return System.Text.Encoding.ASCII.GetString(data,i+5,13).Trim('\0',' ','\r','\n');
  return null;
 }
 [DllImport("user32")] static extern bool SetWindowPos(IntPtr h,IntPtr after,int x,int y,int w,int height,int flags);
 [DllImport("user32")] static extern bool IsIconic(IntPtr h);
 [DllImport("user32")] static extern bool IsZoomed(IntPtr h);
 [DllImport("user32")] static extern bool ShowWindow(IntPtr h,int mode);
 [DllImport("user32")] static extern bool SetForegroundWindow(IntPtr h);
 [DllImport("user32")] static extern IntPtr GetActiveWindow();
 [DllImport("user32")] static extern uint GetWindowThreadProcessId(IntPtr h,out uint pid);
 const int Frame=0x00cf0000;
 const string Key="Doll.Desktop.v1";
 [Serializable] internal class Options {
  public bool top,borderless,tray,eco=true,sony=true;
  public string preferred="",last="";
  public int x,y,w,h;
 }
 class Panel {public IntPtr handle;public Box work;public string id,title;}
 readonly List<Panel> screens=new();
 internal Options opt=new();
 internal static DollDesktop current;
 IntPtr hwnd;
 int original,sync,fps;
 float checkAt,scanAt,lastInput;
 Vector3 mouse;
 bool ready;
 string saved;
 [RuntimeInitializeOnLoadMethod]static void Begin(){
  if(Application.isEditor||Application.isBatchMode)return;
  current=new GameObject("Desktop preferences").AddComponent<DollDesktop>();
 }
 void Start(){
  sync=QualitySettings.vSyncCount;fps=Application.targetFrameRate;
  if(PlayerPrefs.HasKey(Key))opt=JsonUtility.FromJson<Options>(PlayerPrefs.GetString(Key))??new Options();
  lastInput=Time.unscaledTime;
 }
 bool Collect(IntPtr handle,IntPtr dc,IntPtr rect,IntPtr data){
  var m=new Monitor{size=Marshal.SizeOf<Monitor>()};
  if(!GetMonitorInfo(handle,ref m))return true;
  var dev=new Device{size=Marshal.SizeOf<Device>()};
  EnumDisplayDevices(m.device,0,ref dev,1);
  string title=string.IsNullOrWhiteSpace(dev.title)?m.device:dev.title;
  var hardware=HardwareTitle(dev.id);if(!string.IsNullOrWhiteSpace(hardware))title=hardware;
  screens.Add(new Panel{handle=handle,work=m.work,id=string.IsNullOrEmpty(dev.id)?m.device:dev.id,title=title});
  return true;
 }
 static bool Sony(string name){
  string n=name.ToUpperInvariant().Replace("-","").Replace(" ","").Replace("_","");
  return n.Contains("ELFMN1")||n.Contains("ELFMN01");
 }
 Panel Here()=>screens.Find(s=>s.handle==MonitorFromWindow(hwnd,2))??screens[0];
 Panel Preferred()=>opt.sony?screens.Find(s=>Sony(s.title)):screens.Find(s=>s.id==opt.preferred);
 string topology="";
 void Scan(){
  screens.Clear();EnumDisplayMonitors(IntPtr.Zero,IntPtr.Zero,Collect,IntPtr.Zero);
  if(screens.Count==0)return;
  var layout=new List<DisplayInfo>();Screen.GetDisplayLayout(layout);
  string signature="";
  foreach(var s in screens){
   foreach(var d in layout)if(d.workArea.x==s.work.x&&d.workArea.y==s.work.y&&!string.IsNullOrEmpty(d.name)&&(Sony(d.name)||s.title.Contains("Generic"))){s.title=d.name;break;}
   signature+=s.id+"|"+s.work.x+","+s.work.y+","+s.work.W+","+s.work.H;
  }
  if(signature==topology)return;
  topology=signature;
  Place(Preferred()??screens.Find(s=>s.id==opt.last)??Here());
 }
 void Place(Panel display){
  if(IsIconic(hwnd)||IsZoomed(hwnd))ShowWindow(hwnd,9);
  GetClientRect(hwnd,out var client);
  int style=GetWindowLongW(hwnd,-16);
  style=(style&~Frame)|(opt.borderless?0:original&Frame);
  SetWindowLongW(hwnd,-16,style);
  var border=new Box();AdjustWindowRectExForDpi(ref border,style,false,GetWindowLongW(hwnd,-20),GetDpiForWindow(hwnd));
  var area=display.work;
  if(Here().id!=display.id){

   SetWindowPos(hwnd,IntPtr.Zero,area.x,area.y,Math.Min(area.W,440),Math.Min(area.H,740),0x14);
   border=new Box();AdjustWindowRectExForDpi(ref border,style,false,GetWindowLongW(hwnd,-20),GetDpiForWindow(hwnd));
  }
  int maxH=Math.Min(area.H-border.H,Mathf.FloorToInt((area.W-border.W)*16f/9));
  int h=Math.Min(maxH,Math.Max(320,opt.h>0?opt.h:client.H));
  int w=Mathf.RoundToInt(h*9f/16);
  bool known=opt.last==display.id&&opt.h>0;
  int x=area.x+Mathf.Clamp(known?opt.x:(area.W-w-border.W)/2,0,Math.Max(0,area.W-w-border.W));
  int y=area.y+Mathf.Clamp(known?opt.y:(area.H-h-border.H)/2,0,Math.Max(0,area.H-h-border.H));
  SetWindowPos(hwnd,new IntPtr(opt.top?-1:-2),x,y,w+border.W,h+border.H,0x30);
  checkAt=Time.unscaledTime+.7f;
 }
 void Save(){
  if(!ready||Screen.fullScreen||IsIconic(hwnd)||IsZoomed(hwnd)||inTray||screens.Count==0)return;
  if(!GetWindowRect(hwnd,out var r)||!GetClientRect(hwnd,out var c)||c.H<300)return;
  var d=Here();

  if(opt.last==""||screens.Exists(s=>s.id==opt.last)||d==Preferred()){
   opt.last=d.id;opt.x=r.x-d.work.x;opt.y=r.y-d.work.y;opt.w=c.W;opt.h=c.H;
  }
  string value=JsonUtility.ToJson(opt);
  if(saved==value)return;
  {PlayerPrefs.SetString(Key,value);PlayerPrefs.Save();}saved=value;
 }
 internal void Apply(){if(!ready||screens.Count==0)return;Save();Place(Here());}
 internal string DisplayName=>screens.Count==0?"...":Here().title;
 internal void CycleDisplay(){
  if(!ready||screens.Count<2)return;
  int i=(screens.IndexOf(Here())+1)%screens.Count;
  var chosen=screens[i];
  opt.sony=false;opt.preferred=chosen.id;
  if(chosen!=Here()){opt.last="";Place(chosen);}
  Save();
 }
 internal void ToggleSony(){
  opt.sony=!opt.sony;opt.preferred="";
  var target=Preferred();
  if(target!=null&&target!=Here()){opt.last="";Place(target);}
  Save();
 }
 void Limit(int target){
  int v=target==0?sync:0,rate=target==0?fps:target;
  if(QualitySettings.vSyncCount!=v)QualitySettings.vSyncCount=v;
  if(Application.targetFrameRate!=rate)Application.targetFrameRate=rate;
 }
 void Update(){
  float now=Time.unscaledTime;
  if(!ready){
   hwnd=GetActiveWindow();
   if(hwnd==IntPtr.Zero||GetWindowThreadProcessId(hwnd,out uint pid)==0||pid!=System.Diagnostics.Process.GetCurrentProcess().Id){
    using(var proc=System.Diagnostics.Process.GetCurrentProcess())hwnd=proc.MainWindowHandle;
   }
   if(hwnd==IntPtr.Zero)return;
   original=GetWindowLongW(hwnd,-16);ready=true;
  }
  if(restore){restore=false;Restore();}
  bool minimized=IsIconic(hwnd);
  if(minimized&&opt.tray&&!inTray)Hide();
  if(Application.isFocused&&(Input.anyKey||Input.mousePosition!=mouse||Input.mouseScrollDelta.y!=0||Input.touchCount>0))lastInput=now;
  mouse=Input.mousePosition;
  Limit(inTray||minimized?10:opt.eco&&now-lastInput>30?24:0);
  if(inTray||minimized||Screen.fullScreen)return;
  if(now>=scanAt){scanAt=now+4;Scan();}
  if(now>=checkAt){
   Save();checkAt=now+1;
   if(screens.Count>0&&(((GetWindowLongW(hwnd,-16)&Frame)!=0)==opt.borderless||((GetWindowLongW(hwnd,-20)&8)!=0)!=opt.top))Place(Here());
  }
 }
 void OnApplicationFocus(bool focused){if(focused)lastInput=Time.unscaledTime;}
 void OnApplicationQuit(){Save();CleanupTray();}
 void OnDestroy(){CleanupTray();if(current==this)current=null;}
}
#endif
