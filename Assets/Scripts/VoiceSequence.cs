using UnityEngine;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Runtime.InteropServices;

internal static class VoiceSequence {
 [StructLayout(LayoutKind.Sequential)]struct Mouse {public int x,y;public uint data,flags,time;public UIntPtr extra;}
 [StructLayout(LayoutKind.Sequential)]struct Key {public ushort vk,scan;public uint flags,time;public UIntPtr extra;}
 [StructLayout(LayoutKind.Explicit)]struct Payload {[FieldOffset(0)]public Mouse mouse;[FieldOffset(0)]public Key key;}
 [StructLayout(LayoutKind.Sequential)]struct Packet {public uint kind;public Payload payload;}
 [DllImport("user32.dll")]static extern uint SendInput(uint n,Packet[] packets,int size);
 [DllImport("user32.dll")]static extern short GetAsyncKeyState(int key);
 [DllImport("user32.dll")]static extern int GetSystemMetrics(int key);
 static readonly Dictionary<string,int> keys=new(){
  {"ctrl",17},{"shift",16},{"alt",18},{"win",91},{"enter",13},{"tab",9},{"space",32},{"backspace",8},
  {"delete",46},{"left",37},{"up",38},{"right",39},{"down",40},{"home",36},{"end",35},{"pageup",33},{"pagedown",34},
  {"playpause",179},{"next",176},{"previous",177},{"mute",173},{"volumeup",175},{"volumedown",174}};
 static Packet MouseEvent(uint flags,int data=0,int x=0,int y=0)=>new Packet{payload=new Payload{mouse=new Mouse{flags=flags,data=unchecked((uint)data),x=x,y=y}}};
 static Packet KeyEvent(int vk,bool release)=>new Packet{kind=1,payload=new Payload{key=new Key{vk=(ushort)vk,flags=(uint)((release?2:0)|((vk>=33&&vk<=46)||vk>=173||vk==91?1:0))}}};
 internal sealed class Plan {
  readonly List<(int delay,Packet[] input)> steps=new();
  internal bool Parse(string source,out string error){
   steps.Clear();error="Enter at least one action.";
   int total=0;
   foreach(var raw in source.ToLowerInvariant().Split('\n',';',',')){
    string line=raw.Trim();if(line.Length==0)continue;
    if(steps.Count>=32){error="Maximum 32 actions.";return false;}
    error="Check action "+(steps.Count+1);
    var parts=line.Split(new[]{' '},StringSplitOptions.RemoveEmptyEntries);
    if(parts[0]=="wait"){
     if(parts.Length!=2||!int.TryParse(parts[1],out int ms)||ms<1||ms>10000||(total+=ms)>30000)return false;
     steps.Add((ms,null));continue;
    }
    if(parts[0]=="move"){
     if(parts.Length!=3||!int.TryParse(parts[1],out int x)||!int.TryParse(parts[2],out int y))return false;
     int w=GetSystemMetrics(78),h=GetSystemMetrics(79);x-=GetSystemMetrics(76);y-=GetSystemMetrics(77);
     if(x<0||y<0||x>=w||y>=h)return false;
     steps.Add((0,new[]{MouseEvent(0xc001,0,(int)(x*65535L/(w-1)),(int)(y*65535L/(h-1)))}));continue;
    }
    if(parts[0]=="scroll"){
     if(parts.Length!=2||!int.TryParse(parts[1],out int count)||count==0||count< -20||count>20)return false;
     steps.Add((0,new[]{MouseEvent(2048,count*120)}));continue;
    }
    if(line=="click"||line=="right click"||line=="middle click"){
     uint button=line=="click"?2u:line=="right click"?8u:32u;
     steps.Add((0,new[]{MouseEvent(button),MouseEvent(button*2)}));continue;
    }
    var combo=line.Split('+');if(combo.Length>5)return false;
    uint click=0;
    var last=combo[combo.Length-1].Trim();
    if(last=="click"||last=="right click"||last=="middle click"){
     click=last=="click"?2u:last=="right click"?8u:32u;
     Array.Resize(ref combo,combo.Length-1);
    }
    var list=new List<int>();
    foreach(var part in combo){
     string token=part.Trim();int code;
     if(!keys.TryGetValue(token,out code)){
      if(token.Length==1&&((token[0]>='a'&&token[0]<='z')||char.IsDigit(token[0])))code=char.ToUpperInvariant(token[0]);
      else if(token.StartsWith("f")&&int.TryParse(token.Substring(1),out int f)&&f>=1&&f<=12)code=111+f;
      else return false;
     }
     if(list.Contains(code))return false;list.Add(code);
    }
    var batch=new List<Packet>();foreach(int code in list)batch.Add(KeyEvent(code,false));
    if(click!=0){batch.Add(MouseEvent(click));batch.Add(MouseEvent(click*2));}
    list.Reverse();foreach(int code in list)batch.Add(KeyEvent(code,true));
    steps.Add((0,batch.ToArray()));
   }
   if(steps.Count==0)return false;error="";return true;
  }
  internal IEnumerator Play(Action<string> done){
   foreach(var step in steps){
    float until=Time.unscaledTime+(step.delay>0?step.delay*.001f:.12f);
    do{yield return null;if((GetAsyncKeyState(27)&0x8000)!=0){done("Cancelled");yield break;}}while(Time.unscaledTime<until);
    if(step.input!=null&&SendInput((uint)step.input.Length,step.input,Marshal.SizeOf<Packet>())!=step.input.Length){done("Windows blocked input");yield break;}
   }
   done("");
  }
 }
}
