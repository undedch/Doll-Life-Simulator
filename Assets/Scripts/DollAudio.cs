using UnityEngine;

public class DollAudio:MonoBehaviour {
 public DollLife sim;public AudioSource Voice {get;private set;}public AudioSource Effects {get;private set;}
 public int VoicePlays {get;private set;}public int EffectPlays {get;private set;}public string LastVoice {get;private set;}
 public AudioClip[] pats,afterPats;public AudioClip greeting,touch,menuOpen,confirm,back;

 internal const float CatchInterval=45f;
 float nextHappy;
 internal bool CatchReady(float now)=>now>=nextHappy;
 public void HappyCatch(){
  if(!CatchReady(Time.unscaledTime))return;
  if(PlayVoice(afterPats[0])){

   nextHappy=Time.unscaledTime+CatchInterval;
  }
 }
 AudioClip landing;float nextVoice,nextPat,nextUi;int variation;
 public string CurrentCaption=>Voice&&Voice.isPlaying&&!Muted&&Voice.clip?DollCaptions.At(Voice.clip.name,Voice.time):null;
 public bool Muted=>sim&&sim.state.soundMuted;
 public void Initialize(DollLife owner){
  sim=owner;Voice=sim.motion.head.gameObject.AddComponent<AudioSource>();Effects=gameObject.AddComponent<AudioSource>();foreach(var source in new[]{Voice,Effects}){source.playOnAwake=false;source.spatialBlend=0;source.dopplerLevel=0;}

  pats=new[]{Load("UppiesGood"),Load("PatA"),Load("PatB")};afterPats=new[]{Load("AfterPatA"),Load("AfterPatB")};greeting=Load("Greeting");touch=Load("Touch");menuOpen=Load("MenuOpen");confirm=Load("Confirm");back=Load("Back");
  int samples=6615;float[] data=new float[samples];var random=new System.Random(52);float low=0;for(int i=0;i<samples;i++){float t=i/44100f;low=Mathf.Lerp(low,(float)random.NextDouble()*2-1,.13f);data[i]=(low*.55f+Mathf.Sin(t*2*Mathf.PI*95)*.2f)*Mathf.Exp(-t*38)*Mathf.Min(1,t*600);}
  landing=AudioClip.Create("Soft wooden landing",samples,1,44100,false);landing.SetData(data,0);
 }
 AudioClip Load(string name){var clip=Resources.Load<AudioClip>("InteractionAudio/"+name);if(clip)clip.LoadAudioData();return clip;}
 public void SetMuted(bool muted){sim.state.soundMuted=muted;if(muted){Voice.Stop();Effects.Stop();}else PlayUi(confirm);sim.Save();}
 public bool PlayUi(AudioClip clip){if(Muted||!clip||Time.unscaledTime<nextUi)return false;Effects.PlayOneShot(clip,.24f);EffectPlays++;nextUi=Time.unscaledTime+.06f;return true;}

 static float VoiceGain(AudioClip clip){
  float lufs=clip.name switch {
   "PatA"=>-18.2f,"PatB"=>-17.6f,"AfterPatA"=>-16.6f,"AfterPatB"=>-17f,
   "CostumeRoom_Intro_001"=>-15.8f,"GreatTemple_A_Enter_002"=>-14.3f,"Greeting"=>-14.8f,"Touch"=>-14.6f,"UppiesGood"=>-14.9f,
   HappyTalk=>-14.7f,DollRemarks.Sleepy=>-15.5f,
   DollRps.Challenge=>-14.3f,DollRps.Stronger=>-15.1f,DollAppearance.Difference=>-14.4f,
   DollRemarks.Waves=>-15.7f,DollRemarks.Murmur=>-18.3f,
   DollRemarks.Passing=>-14.1f,DollRemarks.Magic=>-14.8f,DollRemarks.Stars=>-14.8f,DollRemarks.Wood=>-14.4f,
   DollRps.Mission=>-15.2f,MenuGreeting=>-15.2f,Tickle=>-14.7f,Leg=>-14.6f,
   DollRemarks.Waiting=>-17.9f,DollRemarks.HeldLine=>-14.6f,DollRps.Defeat=>-16.2f,DollRps.Victory=>-13.5f,DollCommands.Done=>-16.3f,
   DollRps.Announce=>-14.3f,DollRps.Accept=>-14.4f,
   DollRemarks.Wake=>-16.2f,DollRemarks.Dream=>-14.9f,
   DollRemarks.Reunion=>-16.1f,DollRemarks.Reflect=>-14.9f,_=>-16.5f
  };
  return Mathf.Pow(10,(-16.5f-lufs)/20f);
 }
 float level,patEnvelope;
 public bool PlayVoice(AudioClip clip){if(Muted||!clip||Voice.isPlaying||Time.unscaledTime<nextVoice)return false;float distance=Vector3.Distance(sim.view.transform.position,sim.motion.head.position);Voice.clip=clip;level=.65f*VoiceGain(clip)*Mathf.Lerp(1,.35f,Mathf.InverseLerp(6,14,distance));patEnvelope=1;Voice.volume=level*.35f;Voice.pitch=1;if(sim.commands)sim.commands.DuckForVoice();Voice.Play();VoicePlays++;LastVoice=clip.name;nextVoice=Time.unscaledTime+Mathf.Max(2,clip.length+.35f);return true;}
 internal const string MenuGreeting="GreatTemple_B_Touch_002",Tickle="GreatTemple_A_HiddenTouch_002",Leg="GreatTemple_B_HiddenTouch_001";
 float nextGreeting,fastPat,nextTickle;
 internal bool Cue(string key)=>PlayVoice(Resources.Load<AudioClip>("InteractionAudio/"+key));
 internal bool OnMenu(){
  if(sim.mood&&sim.mood.Value>=80&&Time.unscaledTime>=nextGreeting&&Cue(MenuGreeting)){nextGreeting=Time.unscaledTime+45;return true;}return false;
 }
 internal const string HappyTalk="GreatTemple_A_Touch_003";
 public AudioClip Prompt=>sim.mood&&sim.mood.Value>=80?Resources.Load<AudioClip>("InteractionAudio/"+HappyTalk):touch;
 public void EndDefeatLine(){
  if(Voice.clip&&(Voice.clip.name==DollRps.Defeat||Voice.clip.name==DollRps.Mission)){Voice.Stop();nextVoice=0;}
 }
 public void EndPrompt(){
  if(Voice.clip==touch||(Voice.clip&&(Voice.clip.name==HappyTalk||Voice.clip.name==MenuGreeting))){Voice.Stop();nextVoice=0;}
 }
 public void TalkPrompt(){
  if(Muted||!touch)return;
  Voice.Stop();nextVoice=0;PlayVoice(Prompt);
 }
 internal static string GreetingKey(int hour)=>hour<5||hour>=22?DollRemarks.Waiting:hour<12?"CostumeRoom_Intro_001":hour<17?"Greeting":"GreatTemple_A_Enter_002";
 internal AudioClip LocalGreeting=>Resources.Load<AudioClip>("InteractionAudio/"+GreetingKey(System.DateTime.Now.Hour))??greeting;
 public void Greet(){PlayVoice(LocalGreeting);}public void Touch(){PlayVoice(touch);}
 public void Land(float speed){if(Muted)return;Effects.PlayOneShot(landing,Mathf.Lerp(.025f,.065f,Mathf.InverseLerp(0,6,speed)));EffectPlays++;}
 void Update(){if(!sim)return;bool active=sim.patting&&sim.patting.IsRubbing&&sim.patting.Intensity>.55f&&!sim.ControlsBlocked;
  fastPat=active&&sim.patting.IsRubbing&&sim.patting.PatRate>=3.6f?fastPat+Time.deltaTime:0;
  if(active&&Time.unscaledTime>=nextPat){
   bool quick=variation>0&&fastPat>0&&Time.unscaledTime>=nextTickle;
   if(quick){
    if(fastPat>.28f&&Cue(Tickle)){nextTickle=Time.unscaledTime+45;nextPat=Time.unscaledTime+12;}
   }else if(PlayVoice(pats[variation%pats.Length])){nextPat=Time.unscaledTime+12;variation++;}
  }
  if(Voice.isPlaying){
   bool releasing=!active&&System.Array.IndexOf(pats,Voice.clip)>=0;
   patEnvelope=Mathf.MoveTowards(patEnvelope,releasing?0:1,Time.unscaledDeltaTime/.075f);
   float playhead=Voice.time;
   float attack=Mathf.SmoothStep(.35f,1,playhead/.024f);
   float tail=Mathf.SmoothStep(0,1,(Voice.clip.length-playhead)/.045f);
   Voice.volume=level*attack*tail*Mathf.SmoothStep(0,1,patEnvelope);
   if(patEnvelope<=0)Voice.Stop();
  }
  if(Muted){if(Voice.isPlaying)Voice.Stop();if(Effects.isPlaying)Effects.Stop();}
 } void OnDestroy(){if(landing)Destroy(landing);}
}



