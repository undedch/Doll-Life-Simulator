using System;
using System.Collections.Generic;
using UnityEngine;

public partial class DollCommands {
 readonly List<(Shortcut command,float[][] features)> templates=new();
 AudioClip sampleMic;
 readonly float[] utterance=new float[Rate*10],block=new float[320];
 float[] inputBlock;
 int readHead,used,quiet;
 float floor,peakRms,pendingAt;
 string pendingKeyword;
 void BuildTemplates(){
  templates.Clear();
  foreach(var item in shortcuts.entries){
   if(item.kind<0||string.IsNullOrEmpty(item.voice)||string.IsNullOrEmpty(item.target))continue;
   try{
    var bytes=Convert.FromBase64String(item.voice);
    if(bytes.Length>Rate*20)continue;
    var pcm=new float[bytes.Length/2];
    for(int i=0;i<pcm.Length;i++)pcm[i]=BitConverter.ToInt16(bytes,i*2)/32768f;
    var f=VoiceTemplate.Encode(pcm);
    if(f!=null)templates.Add((item,f));
   }catch(FormatException){}
  }
 }
 Shortcut MatchSample(float[] pcm){
  var probe=VoiceTemplate.Encode(pcm);
  float best=1,second=1;Shortcut match=null;
  foreach(var pair in templates){
   float score=VoiceTemplate.Distance(probe,pair.features);
   if(score<best){second=best;best=score;match=pair.command;}
   else second=Math.Min(second,score);
  }
  return best<.31f&&second-best>.055f?match:null;
 }
 internal string SampleTarget(float[] pcm)=>MatchSample(pcm)?.target;
 void BeginSamples(){
  if(templates.Count==0||sampleMic||recording)return;
  readHead=used=quiet=0;floor=.0005f;peakRms=0;
  try{sampleMic=Microphone.Start(null,true,12,Rate);
   if(sampleMic)inputBlock=new float[block.Length*sampleMic.channels];}
  catch(Exception e){Debug.LogWarning("Voice matching unavailable: "+e.Message);}
 }
 void EndSamples(){
  pendingKeyword=null;
  if(sampleMic){Microphone.End(null);Destroy(sampleMic);sampleMic=null;}
 }
 void ListenForSample(string keyword){
  if(!AwaitingCommand||!sampleMic){
   if(keyword!=null&&IsListening&&(IsOpen||backgroundListening))ReceiveRecognizedCommand(keyword);
   return;
  }
  if(keyword!=null&&pendingKeyword==null){pendingKeyword=keyword;pendingAt=Time.unscaledTime+.65f;}
  int pos=Microphone.GetPosition(null);
  if(pos>=0)while((pos-readHead+sampleMic.samples)%sampleMic.samples>=block.Length){
   if(!sampleMic.GetData(inputBlock,readHead))break;
   int channels=sampleMic.channels;
   for(int i=0;i<block.Length;i++){
    float sum=0;
    for(int ch=0;ch<channels;ch++)sum+=inputBlock[i*channels+ch];
    block[i]=sum/channels;
   }
   readHead=(readHead+block.Length)%sampleMic.samples;
   float power=0;foreach(float v in block)power+=v*v;
   float rms=Mathf.Sqrt(power/block.Length);
   if(used==0&&rms<Math.Max(.002f,floor*3)){floor=Mathf.Lerp(floor,rms,.08f);continue;}
   peakRms=Math.Max(peakRms,rms);
   quiet=rms<Math.Max(Math.Max(.001f,floor*2),peakRms*.07f)?quiet+1:0;
   Array.Copy(block,0,utterance,used,block.Length);used+=block.Length;
   if(quiet<22&&used<utterance.Length)continue;
   int length=used-quiet*block.Length;
   used=quiet=0;peakRms=0;
   if(length<Rate/5)continue;
   var pcm=new float[length];Array.Copy(utterance,pcm,length);
   var match=MatchSample(pcm);
   if(match==null)continue;
   bool auto=backgroundListening;
   StopListening();awakeUntil=0;
   RunShortcut(match);
   if(auto)noticeUntil=Time.unscaledTime+2.2f;else FinishQuick();
   return;
  }
  if(pendingKeyword!=null&&Time.unscaledTime>=pendingAt&&(used==0||Time.unscaledTime>pendingAt+1))
   ReceiveRecognizedCommand(pendingKeyword);
 }
}
