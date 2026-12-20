#if UNITY_STANDALONE_WIN
using System;
using System.Runtime.InteropServices;
using UnityEngine;

public sealed partial class DollDesktop {

 [StructLayout(LayoutKind.Sequential,CharSet=CharSet.Unicode)]
 struct Notice {
  public int size;public IntPtr owner;public uint id,flags,message;public IntPtr icon;
  [MarshalAs(UnmanagedType.ByValTStr,SizeConst=128)] public string tip;
  public uint state,mask;
  [MarshalAs(UnmanagedType.ByValTStr,SizeConst=256)] public string info;
  public uint timeout;
  [MarshalAs(UnmanagedType.ByValTStr,SizeConst=64)] public string title;
  public uint infoFlags;public Guid guid;public IntPtr balloon;
 }
 delegate IntPtr Callback(IntPtr h,uint msg,IntPtr w,IntPtr l);
 [DllImport("user32",CharSet=CharSet.Unicode)] static extern IntPtr CreateWindowExW(int ex,string cls,string name,int style,int x,int y,int w,int h,IntPtr parent,IntPtr menu,IntPtr instance,IntPtr data);
 [DllImport("user32")] static extern bool DestroyWindow(IntPtr h);
 [DllImport("user32")] static extern IntPtr SetWindowLongPtrW(IntPtr h,int index,IntPtr value);
 [DllImport("user32")] static extern IntPtr CallWindowProcW(IntPtr old,IntPtr h,uint msg,IntPtr w,IntPtr l);
 [DllImport("user32")] static extern IntPtr SendMessageW(IntPtr h,uint msg,IntPtr w,IntPtr l);
 [DllImport("user32")] static extern IntPtr LoadIconW(IntPtr instance,IntPtr id);
 [DllImport("user32",CharSet=CharSet.Unicode)] static extern uint RegisterWindowMessageW(string name);
 [DllImport("shell32",CharSet=CharSet.Unicode)] static extern bool Shell_NotifyIconW(int op,ref Notice item);
 IntPtr receiver,priorProc;
 Callback handler;
 const uint Click=0x8051;
 uint taskbar;
 Notice notice;
 bool restore,inTray;
 internal bool trayError;
 IntPtr Receive(IntPtr h,uint msg,IntPtr w,IntPtr l){
  if(msg==Click){
   long evt=l.ToInt64();
   if(evt==0x202||evt==0x205||evt==0x400||evt==0x401)restore=true;
   return IntPtr.Zero;
  }
  if(msg==taskbar&&inTray)restore=true;
  return CallWindowProcW(priorProc,h,msg,w,l);
 }
 internal void Hide(){
  if(inTray||!ready)return;
  Save();trayError=true;
  if(receiver==IntPtr.Zero){
   receiver=CreateWindowExW(0x80,"STATIC","Doll tray",unchecked((int)0x80000000),0,0,0,0,IntPtr.Zero,IntPtr.Zero,IntPtr.Zero,IntPtr.Zero);
   if(receiver==IntPtr.Zero)return;
   taskbar=RegisterWindowMessageW("TaskbarCreated");handler=Receive;
   priorProc=SetWindowLongPtrW(receiver,-4,Marshal.GetFunctionPointerForDelegate(handler));
   if(priorProc==IntPtr.Zero){CleanupTray();return;}
  }
  var icon=SendMessageW(hwnd,0x7f,new IntPtr(1),IntPtr.Zero);
  if(icon==IntPtr.Zero)icon=LoadIconW(IntPtr.Zero,new IntPtr(32512));
  notice=new Notice{size=Marshal.SizeOf<Notice>(),owner=receiver,id=1,flags=7,message=Click,icon=icon,tip="Doll Life Simulator • Click to restore"};
  if(!Shell_NotifyIconW(0,ref notice)){if(IsIconic(hwnd))ShowWindow(hwnd,9);return;}
  trayError=false;inTray=true;ShowWindow(hwnd,0);
 }
 void Restore(){
  if(!inTray)return;
  inTray=false;Shell_NotifyIconW(2,ref notice);
  ShowWindow(hwnd,9);SetForegroundWindow(hwnd);
  lastInput=Time.unscaledTime;scanAt=0;
 }
 void CleanupTray(){
  if(receiver==IntPtr.Zero)return;
  if(inTray)Shell_NotifyIconW(2,ref notice);
  if(priorProc!=IntPtr.Zero)SetWindowLongPtrW(receiver,-4,priorProc);
  DestroyWindow(receiver);receiver=IntPtr.Zero;handler=null;
 }
}
#endif
