using System;
using System.Runtime.InteropServices;

internal static class DollStartup {
 const string Run=@"Software\Microsoft\Windows\CurrentVersion\Run";
 const string Name="DollLifeSimulator";
 static readonly IntPtr User=new IntPtr(unchecked((int)0x80000001));
 [DllImport("advapi32.dll",CharSet=CharSet.Unicode)]
 static extern int RegGetValueW(IntPtr root,string key,string name,uint flags,IntPtr type,byte[] data,ref uint size);
 [DllImport("advapi32.dll",CharSet=CharSet.Unicode)]
 static extern int RegSetKeyValueW(IntPtr root,string key,string name,uint type,string data,uint size);
 [DllImport("advapi32.dll",CharSet=CharSet.Unicode)]
 static extern int RegDeleteKeyValueW(IntPtr root,string key,string name);
 [DllImport("advapi32.dll",CharSet=CharSet.Unicode)]
 static extern int RegDeleteKeyW(IntPtr root,string key);

 static string Command {
  get {
   using(var process=System.Diagnostics.Process.GetCurrentProcess())
    return "\""+process.MainModule.FileName+"\"";
  }
 }
 static bool Read(string key){
  var data=new byte[65536];uint size=(uint)data.Length;
  int result=RegGetValueW(User,key,Name,2,IntPtr.Zero,data,ref size);
  if(result==2)return false;
  if(result!=0)throw new System.ComponentModel.Win32Exception(result);
  return string.Equals(System.Text.Encoding.Unicode.GetString(data,0,(int)size).TrimEnd('\0'),Command,StringComparison.OrdinalIgnoreCase);
 }
 static bool Write(string key,bool enabled){
  var command=Command;
  int result=enabled?RegSetKeyValueW(User,key,Name,1,command,(uint)(command.Length+1)*2):RegDeleteKeyValueW(User,key,Name);
  if(result!=0&&(enabled||result!=2))throw new System.ComponentModel.Win32Exception(result);
  return Read(key);
 }
 internal static bool? State(bool? change=null){
#if UNITY_STANDALONE_WIN && !UNITY_EDITOR
  try{return change.HasValue?Write(Run,change.Value):Read(Run);}
  catch(Exception e){UnityEngine.Debug.LogWarning("Windows startup: "+e.Message);}
#endif
  return null;
 }
}
