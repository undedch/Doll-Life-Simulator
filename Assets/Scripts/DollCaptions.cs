using System.Collections.Generic;
using System.Globalization;
using UnityEngine;

public static class DollCaptions {
 static readonly Dictionary<string,List<(float start,string text)>> lines=new();
 public static readonly int CueCount;
 static DollCaptions(){
  var data=Resources.Load<TextAsset>("DollCaptions");
  if(!data)return;
  foreach(var row in data.text.Split('\n')){
   var fields=row.TrimEnd('\r').Split('\t');
   if(fields.Length!=4)continue;
   if(!lines.TryGetValue(fields[0],out var track)){
    track=new();lines.Add(fields[0],track);CueCount++;
    if(fields[1].Length>0)lines.Add(fields[1],track);
   }

   string text=fields[3].Trim();
   if(text.StartsWith("[")&&text.EndsWith("]"))text=null;
   track.Add((float.Parse(fields[2],CultureInfo.InvariantCulture),text));
  }
 }
 public static string At(string key,float seconds){
  if(key==null)return null;
  if(key.StartsWith("CV_CH10018_01_"))key=key.Substring("CV_CH10018_01_".Length);
  if(!lines.TryGetValue(key,out var track))return null;
  for(int i=track.Count-1;i>=0;i--)if(seconds>=track[i].start)return track[i].text;
  return null;
 }
}
