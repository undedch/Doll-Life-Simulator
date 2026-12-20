using System;
using System.IO;
using System.Linq;
using System.Collections;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using UnityEngine;
using UnityEngine.Networking;
#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
using UnityEngine.Windows.Speech;
#endif

public partial class DollCommands:MonoBehaviour {
 [Serializable]class Playlist {public List<string> files=new List<string>();public int index;}
 public DollLife sim;public bool IsOpen {get;private set;}public bool IsListening {get;private set;}
 public AudioSource Music {get;private set;}public bool Loading {get;private set;}public bool Paused=>paused;
 public string Status {get;private set;}="Ready";public string MusicFolderOverride;
 public Action<string> BrowserOpener;
 public IReadOnlyList<string> Songs=>playlist.files;public int CurrentIndex=>playlist.index;
 public string CurrentSong=>playlist.files.Count>0?Path.GetFileNameWithoutExtension(playlist.files[Mathf.Clamp(playlist.index,0,playlist.files.Count-1)]):"";
 Playlist playlist=new Playlist();bool paused,started,resumeAfterListening,focusInput;float listenUntil;string input="";
 Coroutine loadRoutine;UnityWebRequest pending;AudioClip loadedClip;
 GUIStyle panel,frame,label,small,button,field;
 readonly Queue<string> phrases=new Queue<string>();
#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
 KeywordRecognizer recognizer;
#endif
 public bool AutoVoice {get;private set;}
 bool quick,backgroundListening;
 float awakeUntil,replyUntil;
 string subtitle,replyKey;
 float replyStart;
 public bool AwaitingCommand => IsListening && (!backgroundListening || Time.unscaledTime<awakeUntil);
 public void ToggleAutoVoice(){
  AutoVoice=!AutoVoice;awakeUntil=0;
  if(!AutoVoice)StopListening();
  Status=AutoVoice?"Say “Hi Doll” or “Hey Doll”":"Auto voice off";
  noticeUntil=Time.unscaledTime+2.5f;
 }
 static bool Greeting(string phrase)=>phrase=="hi doll"||phrase=="hello doll"||phrase=="good morning doll"||phrase=="good afternoon doll"||phrase=="good evening doll";
 static bool CallDoll(string phrase)=>phrase=="hey doll"||phrase=="doll are you there"||phrase=="can you hear me";
 bool Reply(bool greeting){
  var fx=sim.audioFx;
  var clip=greeting?fx.LocalGreeting:fx.Prompt;
  if(!clip){Status="Voice unavailable";return true;}
  if(!fx.Muted&&!fx.PlayVoice(clip)){Status="One moment…";return true;}
  replyKey=clip.name;
  replyStart=Time.unscaledTime;
  subtitle=DollCaptions.At(replyKey,0);
  replyUntil=Time.unscaledTime+Mathf.Max(2.7f,clip.length+.2f);
  if(AutoVoice)awakeUntil=replyUntil+12;
  Status=subtitle;return true;
 }
 void UpdateAutoVoice(){
  bool ready=!runningSequence&&AutoVoice&&Application.isFocused&&!IsOpen&&!sim.ControlsBlocked&&Time.unscaledTime>=replyUntil&&!sim.audioFx.Voice.isPlaying;
  if(backgroundListening&&!ready)StopListening();
  if(!ready||IsListening)return;
#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
  try{
   if(PrepareSpeech()){
    recognizer.Start();
    if(recognizer.IsRunning){backgroundListening=true;IsListening=true;if(AwaitingCommand)BeginSamples();return;}
   }
  }catch(Exception e){Debug.LogWarning("Auto voice: "+e.Message);}
#endif
  AutoVoice=false;Status="Check Windows speech and microphone access";noticeUntil=Time.unscaledTime+4;
 }
 float noticeUntil;
 static readonly Dictionary<string,string> sites=new Dictionary<string,string>{
  {"youtube","www.youtube.com"},{"google","www.google.com"},
  {"google maps","maps.google.com"},{"gmail","mail.google.com"},{"google drive","drive.google.com"},
  {"google calendar","calendar.google.com"},{"google translate","translate.google.com"},
  {"twitch","www.twitch.tv"},{"netflix","www.netflix.com"},
  {"discord","discord.com/app"},{"reddit","www.reddit.com"},{"wikipedia","www.wikipedia.org"},
  {"amazon","www.amazon.com"},{"steam","store.steampowered.com"},{"github","github.com"},
  {"outlook","outlook.live.com"},{"instagram","www.instagram.com"},
  {"facebook","www.facebook.com"},{"tik tok","www.tiktok.com"},{"bing","www.bing.com"},
  {"google news","news.google.com"},{"google docs","docs.google.com"},{"pinterest","www.pinterest.com"}
 };
 static readonly string[] actions={
  "hi doll","hello doll","good morning doll","good afternoon doll","good evening doll","hey doll","doll are you there","can you hear me","stop listening",
  "youtube","open you tube","please open youtube","open youtube please","launch youtube","follow me","walk with me","wait here","stay here","daily routine","go back to your routine","sit down","stand up",
  "play rock paper scissors","rock paper scissors","open wardrobe","change outfit","what time is it","what day is it",
  "cancel","never mind","show commands","help"
 };
 static readonly string[] keywords=actions.Concat(sites.Keys.SelectMany(site=>new[]{"open "+site,"go to "+site})).ToArray();

 public void ListenOnce(bool greeted=false){
  if(quick&&IsListening)return;
  StopListening();awakeUntil=replyUntil=0;quick=true;focusInput=false;input="";
  if(!StartListening()){
   quick=false;focusInput=false;string error=Status;Close();Status=error.Replace(" You can type instead.","");noticeUntil=Time.unscaledTime+4;return;
  }
  else listenUntil+=sim.audioFx.Prompt?sim.audioFx.Prompt.length:0;
  doneUntil=-1;
  if(!greeted)sim.audioFx.TalkPrompt();
 }
 void FullPanel(){quick=false;StopListening();focusInput=true;input="";}
 void FinishQuick(){
  if(!quick)return;
  Close();noticeUntil=string.IsNullOrEmpty(Status)||Status=="Listening stopped"?0:Time.unscaledTime+2.2f;
 }
 string StorePath=>Path.Combine(Application.persistentDataPath,"doll-music-playlist.json");
 public string MusicFolder => MusicFolderOverride ?? Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments),"Doll Life Simulator","Music");
 static void OpenSite(string url){
#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
  System.Diagnostics.Process.Start(new System.Diagnostics.ProcessStartInfo(url){UseShellExecute=true})?.Dispose();
#else
  Application.OpenURL(url);
#endif
 }
 public void Initialize(DollLife owner){sim=owner;ReadShortcuts();Music=gameObject.AddComponent<AudioSource>();Music.playOnAwake=false;Music.spatialBlend=0;Music.volume=.4f;BrowserOpener=OpenSite;try{Directory.CreateDirectory(MusicFolder);}catch(IOException){}catch(UnauthorizedAccessException){}LoadPlaylist();BeginScan();}
 public static bool Supported(string path){string e=Path.GetExtension(path).ToLowerInvariant();return e==".mp3"||e==".wav"||e==".ogg";}
 public void Open(){if(!IsOpen&&sim.mood)sim.mood.Enjoy(1);IsOpen=true;focusInput=true;Status="Ready";if(sim.audioFx)sim.audioFx.PlayUi(sim.audioFx.menuOpen);}
 public void ClosePanel(){playerOpen=false;quick=false;StopListening();IsOpen=false;}
 void Close(){ClosePanel();sim.CloseConversation();}
 public int AddSongs(IEnumerable<string> paths){int added=0;foreach(var path in paths){try{string full=Path.GetFullPath(path);if(Supported(full)&&File.Exists(full)&&!playlist.files.Contains(full,StringComparer.OrdinalIgnoreCase)){playlist.files.Add(full);added++;}}catch(ArgumentException){}catch(NotSupportedException){}}
  SavePlaylist();Status=added==1?"Added 1 song":"Added "+added+" songs";return added;
 }
 public int AddMusicFolder(){
  var found=new List<string>();var todo=new Stack<string>();if(!Directory.Exists(MusicFolder)){Status="Music folder is empty or unavailable";return 0;}todo.Push(MusicFolder);
  while(todo.Count>0&&found.Count<10000){string dir=todo.Pop();try{found.AddRange(Directory.EnumerateFiles(dir).Where(Supported));foreach(var child in Directory.EnumerateDirectories(dir))if((File.GetAttributes(child)&FileAttributes.ReparsePoint)==0)todo.Push(child);}catch(UnauthorizedAccessException){}catch(IOException){}}
  int added=AddSongs(found.OrderBy(p=>p,StringComparer.OrdinalIgnoreCase));if(playlist.files.Count==0)Status="No MP3, WAV or OGG songs found";return added;
 }
 public void SavePlaylist(){try{Directory.CreateDirectory(Application.persistentDataPath);string temp=StorePath+".tmp";File.WriteAllText(temp,JsonUtility.ToJson(playlist,true));if(File.Exists(StorePath))File.Replace(temp,StorePath,null);else File.Move(temp,StorePath);}catch(Exception e){Status="Playlist could not be saved";Debug.LogWarning(e.Message);}}
 public void LoadPlaylist(){try{if(File.Exists(StorePath))playlist=JsonUtility.FromJson<Playlist>(File.ReadAllText(StorePath))??new Playlist();playlist.files=(playlist.files??new List<string>()).Where(p=>File.Exists(p)&&Supported(p)).Distinct(StringComparer.OrdinalIgnoreCase).ToList();playlist.index=Mathf.Clamp(playlist.index,0,Mathf.Max(0,playlist.files.Count-1));}catch(Exception){playlist=new Playlist();Status="Playlist could not be loaded";}}
 public void RemoveSong(int index){if(index<0||index>=playlist.files.Count)return;if(index==playlist.index)StopMusic();playlist.files.RemoveAt(index);if(index<playlist.index)playlist.index--;playlist.index=Mathf.Clamp(playlist.index,0,Mathf.Max(0,playlist.files.Count-1));SavePlaylist();Status="Song removed from playlist";}
 public void PlayMusic(){if(Loading)return;if(paused&&Music.clip){paused=false;Music.UnPause();started=true;Status="Playing · "+CurrentSong;return;}if(Music.isPlaying)return;if(playlist.files.Count==0)AddMusicFolder();if(playlist.files.Count>0)PlayIndex(playlist.index);}
 public void PauseMusic(){if(Music.clip){Music.Pause();paused=true;Status="Paused · "+CurrentSong;}}
 public void StopMusic(){CancelLoad();Music.Stop();paused=false;started=false;Status="Stopped";}
 public void NextSong(int direction=1){if(playlist.files.Count==0){PlayMusic();return;}if(shuffle&&direction>0&&Songs.Count>1)direction=UnityEngine.Random.Range(1,Songs.Count);PlayIndex((playlist.index+direction+playlist.files.Count)%playlist.files.Count);}
 public void PlayIndex(int index){if(index<0||index>=playlist.files.Count)return;StopListening();CancelLoad();Music.Stop();Music.clip=null;started=false;paused=false;playlist.index=index;SavePlaylist();loadRoutine=StartCoroutine(LoadSong(playlist.files[index]));}
 void CancelLoad(){confirmLoad=false;if(loadRoutine!=null){StopCoroutine(loadRoutine);loadRoutine=null;}if(pending!=null){pending.Abort();pending.Dispose();pending=null;}Loading=false;}
 IEnumerator LoadSong(string path){
  Loading=true;Status="Loading · "+Path.GetFileNameWithoutExtension(path);AudioType type=Path.GetExtension(path).Equals(".wav",StringComparison.OrdinalIgnoreCase)?AudioType.WAV:Path.GetExtension(path).Equals(".ogg",StringComparison.OrdinalIgnoreCase)?AudioType.OGGVORBIS:AudioType.MPEG;
  pending=UnityWebRequestMultimedia.GetAudioClip(new Uri(path).AbsoluteUri,type);yield return pending.SendWebRequest();
  if(pending.result==UnityWebRequest.Result.Success){var clip=DownloadHandlerAudioClip.GetContent(pending);if(loadedClip)Destroy(loadedClip);loadedClip=clip;Music.clip=clip;Music.Play();started=true;Status="Playing · "+CurrentSong;}else Status="Couldn't play this song";
  pending.Dispose();pending=null;Loading=false;loadRoutine=null;
  if(confirmLoad&&Music.isPlaying)Completed();
  confirmLoad=false;
 }
 internal const string Done="GreatTemple_A_Craft_Success_001";
 bool confirmLoad;
 float doneUntil=-1;
 void Completed(){
  if(!sim.audioFx||sim.audioFx.Muted||sim.audioFx.Voice.isPlaying&&sim.audioFx.LastVoice==Done)return;
  doneUntil=Time.unscaledTime+4;
  TryConfirm();
 }
 void TryConfirm(){
  if(doneUntil<0)return;
  if(Time.unscaledTime>doneUntil||sim.audioFx.Muted||sim.rps&&sim.rps.IsOpen||
     sim.audioFx.PlayVoice(Resources.Load<AudioClip>("InteractionAudio/"+Done)))doneUntil=-1;
 }
 void CommandPlay(int direction){
  if(direction==0){if(Loading||Music.isPlaying)return;PlayMusic();}
  else NextSong(direction);
  if(Loading)confirmLoad=true;
  else if(Music.isPlaying)Completed();
 }
 public bool ExecuteCommand(string text){if(IsOpen)sim.audioFx.EndPrompt();if(sim.remarks)sim.remarks.Interact();string command=(text??"").Trim().TrimEnd('.','!','?').ToLowerInvariant();input=text??"";
  var custom=shortcuts.entries.Find(x=>ActiveShortcut(x)&&x.phrase==Normalize(command));if(custom!=null)return RunShortcut(custom);
  if(Greeting(command)||CallDoll(command))return Reply(Greeting(command));
  string site=command.StartsWith("open ")?command.Substring(5):command.StartsWith("go to ")?command.Substring(6):"";
  
  if(site=="tiktok")site="tik tok";
  if(command=="youtube"||site=="you tube"||command=="please open youtube"||command=="open youtube please"||command=="launch youtube")site="youtube";
  if(sites.TryGetValue(site,out string domain)){
   Status="Opening "+domain.Split('/')[0];if(BrowserOpener!=null){try{
    BrowserOpener("https://"+domain+"/");Completed();
   }catch(Exception e){Status="Could not open the browser";Debug.LogWarning(e.Message);return false;}}return true;
  }
  switch(command){
   case "stop listening":if(AutoVoice)ToggleAutoVoice();Close();return true;
   case "cancel":case "never mind":Close();return true;
   case "what time is it":Status=DateTime.Now.ToString("h:mm tt");return true;
   case "what day is it":Status=DateTime.Now.ToString("dddd, MMMM d");return true;
   case "help":case "show commands":if(!IsOpen)sim.BeginConversation();FullPanel();Status="Try Open YouTube, Follow me, Sit down or Open wardrobe";return true;
   case "follow me":case "walk with me":Close();sim.park.SetMode(CompanionMode.Follow);Completed();return true;
   case "stay here":case "wait here":Close();sim.park.SetMode(CompanionMode.Wait);Completed();return true;
   case "daily routine":case "go back to your routine":Close();sim.park.SetMode(CompanionMode.Routine);Completed();return true;
   case "sit down":
    if(sim.park.Seated){Status="Already seated";return true;}
    var bench=sim.park.NearestBench(3.2f);
    if(!bench||!sim.park.Sit(bench)){Status="Move closer to a bench";return true;}
    Close();Completed();return true;
   case "stand up":Close();if(sim.park.Seated){sim.park.Stand();Completed();}return true;
   case "open wardrobe":case "change outfit":Close();sim.appearance.Open();Completed();return true;
   case "play rock paper scissors":case "rock paper scissors":
    if(sim.handling.IsInMotion||Vector3.Distance(sim.player.position,sim.doll.position)>5){Status="Stand near Doll first";return true;}
    Close();sim.rps.Open();return true;
   case "play some music":case "play":case "play music":case "resume":case "resume music":CommandPlay(0);return true;
   case "pause":case "pause music":if(Music.isPlaying){PauseMusic();Completed();}return true;
   case "stop":case "stop music":if(Music.isPlaying||Loading||paused){StopMusic();Completed();}return true;
   case "skip":case "skip song":case "next track":case "next":case "next song":CommandPlay(1);return true;
   case "previous track":case "previous":case "previous song":CommandPlay(-1);return true;
   case "load music folder":if(AddMusicFolder()>0)Completed();return true;
   case "add songs":int before=Songs.Count;PickSongs();if(Songs.Count>before)Completed();return true;
   case "open music player":case "show playlist":case "open playlist":OpenPlayer();Completed();return true;
   default:Status="Command not recognized";return false;
  }
 }
 public bool PrepareSpeech(){
#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
  try{if(!PhraseRecognitionSystem.isSupported){Status="Windows speech is unavailable. You can type instead.";return false;}if(recognizer==null){recognizer=new KeywordRecognizer(keywords,ConfidenceLevel.Low);recognizer.OnPhraseRecognized+=OnPhrase;}return true;}catch(Exception e){Status="Windows speech is unavailable. You can type instead.";Debug.LogWarning("Speech setup: "+e.Message);return false;}
#else
  return false;
#endif
 }
 public bool ReceiveRecognizedCommand(string text){
  
  bool auto=backgroundListening;
  if(auto && Time.unscaledTime>=awakeUntil && !Greeting(text) && !CallDoll(text) && text!="stop listening")return false;
  StopListening();awakeUntil=0;
  if(auto)Status="Ready";
  bool ok=ExecuteCommand(text);
  if(auto){
   if(!IsOpen && !sim.ControlsBlocked && Status!="Ready")noticeUntil=Time.unscaledTime+2.2f;
  }else FinishQuick();
  return ok;
 }
 public bool StartListening(){
  if(!IsOpen)return false;if(IsListening){StopListening();Status="Ready";return false;}
#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
  BeginSamples();
  bool windowsReady=false;
  try{if(PrepareSpeech()){recognizer.Start();windowsReady=recognizer.IsRunning;}}
  catch(Exception e){Debug.LogWarning("Windows voice: "+e.Message);}
  if(!windowsReady&&!sampleMic){Status="Microphone unavailable.";return false;}
  if(sim.audioFx)sim.audioFx.Effects.Stop();
  resumeAfterListening=Music.isPlaying;if(resumeAfterListening)PauseMusic();
  IsListening=true;listenUntil=Time.unscaledTime+12;Status="";return true;
#else
  Status="Voice input needs Windows. You can type instead.";return false;
#endif
 }
#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
 void OnPhrase(PhraseRecognizedEventArgs args){lock(phrases)if(IsListening&&(args.confidence!=ConfidenceLevel.Low||(!backgroundListening&&keywords.Contains(args.text))))phrases.Enqueue(args.text);}
#endif
 public void StopListening(){
  EndSamples();
#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
  if(recognizer!=null&&recognizer.IsRunning)recognizer.Stop();
#endif
  backgroundListening=false;IsListening=false;lock(phrases)phrases.Clear();if(resumeAfterListening){resumeAfterListening=false;if(Music&&paused&&Music.clip)PlayMusic();}
 }
 float duckUntil,duckBlend;
 public void DuckForVoice(){duckUntil=Time.unscaledTime+.25f;}
 void Update(){if(!sim)return;CaptureUpdate();TryConfirm();Music.mute=sim.state.soundMuted;bool speaking=sim.audioFx&&sim.audioFx.Voice.isPlaying;if(speaking)DuckForVoice();
  bool lower=speaking||Time.unscaledTime<duckUntil;
  duckBlend=Mathf.MoveTowards(duckBlend,lower?1:0,Time.unscaledDeltaTime/(lower?.095f:.8f));
  Music.volume=Mathf.SmoothStep(level,level*.1f,duckBlend);
  UpdateLibrary();
  UpdateAutoVoice();
  string phrase=null;lock(phrases)if(phrases.Count>0)phrase=phrases.Dequeue();if(sampleMic&&!AwaitingCommand)EndSamples();ListenForSample(phrase);if(IsListening&&!backgroundListening&&Time.unscaledTime>listenUntil){StopListening();Status="No command heard";FinishQuick();}
  if(Music.isPlaying)started=true;else if(started&&!paused&&!Loading&&Music.clip){started=false;if(shuffle||repeat||playlist.index+1<playlist.files.Count)NextSong();else Status="Playlist finished";}
 }
 void OnApplicationFocus(bool focused){if(!focused&&recording)FinishTake();if(!focused)awakeUntil=0;if(!focused&&IsListening){StopListening();Status="Listening stopped";FinishQuick();}}
 void OnDestroy(){StopCapture();StopListening();CancelLoad();if(loadedClip)Destroy(loadedClip);
#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
  if(recognizer!=null){recognizer.OnPhraseRecognized-=OnPhrase;recognizer.Dispose();}
#endif
 }

#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
 [StructLayout(LayoutKind.Sequential,CharSet=CharSet.Unicode)]class OpenFileName {public int structSize;public IntPtr owner,instance;public string filter;public IntPtr customFilter;public int maxCustomFilter,filterIndex;public IntPtr file;public int maxFile;public IntPtr fileTitle;public int maxFileTitle;public string initialDir,title;public int flags;public short fileOffset,fileExtension;public string defaultExt;public IntPtr customData,hook;public string template;public IntPtr reserved;public int reservedInt,flagsEx;}
 [DllImport("comdlg32.dll",CharSet=CharSet.Unicode,SetLastError=true)]static extern bool GetOpenFileNameW([In,Out]OpenFileName data);
 [DllImport("user32.dll")]static extern IntPtr GetActiveWindow();
#endif
 public void PickSongs(){StopListening();
#if UNITY_STANDALONE_WIN || UNITY_EDITOR_WIN
  const int capacity=32768;IntPtr buffer=Marshal.AllocHGlobal(capacity*2);try{Marshal.Copy(new byte[capacity*2],0,buffer,capacity*2);var dialog=new OpenFileName{structSize=Marshal.SizeOf(typeof(OpenFileName)),owner=GetActiveWindow(),filter="Audio files\0*.mp3;*.wav;*.ogg\0\0",file=buffer,maxFile=capacity,initialDir=MusicFolder,title="Add songs to Doll's playlist",flags=0x80000|0x200|0x1000|0x80000|0x8};
   if(GetOpenFileNameW(dialog)){char[] chars=new char[capacity];Marshal.Copy(buffer,chars,0,capacity);var parts=new string(chars).Split(new[]{'\0'},StringSplitOptions.RemoveEmptyEntries);AddSongs(parts.Length==1?parts:parts.Skip(1).Select(p=>Path.Combine(parts[0],p)));}
  }finally{Marshal.FreeHGlobal(buffer);}
#else
  Status="File picker is only available on Windows";
#endif
 }
 void Styles(){if(panel!=null)return;panel=new GUIStyle(GUI.skin.box){border=new RectOffset(20,20,20,20)};panel.normal.background=sim.appearance.panelTexture;frame=new GUIStyle(panel);frame.normal.background=sim.appearance.borderTexture;label=new GUIStyle(GUI.skin.label){font=sim.uiFont,fontSize=22,alignment=TextAnchor.MiddleCenter};label.normal.textColor=DollMenuTheme.Cyan;small=new GUIStyle(label){fontSize=17,wordWrap=true};button=new GUIStyle(GUI.skin.button){font=sim.uiFont,fontSize=18,border=new RectOffset(20,20,20,20)};button.normal.background=button.hover.background=button.active.background=sim.appearance.panelTexture;button.normal.textColor=button.hover.textColor=button.active.textColor=DollMenuTheme.Cyan;field=new GUIStyle(GUI.skin.textField){font=sim.uiFont,fontSize=20};field.normal.textColor=field.focused.textColor=DollMenuTheme.Cyan;}
 void OnGUI(){using(var uiScale=new PortraitUI.Scope(PortraitUI.MenuEnlargement))DrawUI();}
 GUIStyle speech;

 const float CaptionFade=.28f;
 float captionUntil;
 internal string VisibleCaption {get; private set;}
 void LateUpdate(){
  if(!sim)return;
  float now=Time.unscaledTime;
  string line=sim.audioFx?sim.audioFx.CurrentCaption:null;
  if(line==null&&now<replyUntil)
   line=DollCaptions.At(replyKey,now-replyStart);
  if(!string.IsNullOrEmpty(line)){
   if(line!=VisibleCaption){
    VisibleCaption=line;
    captionUntil=now+Mathf.Clamp(.65f+line.Length/15f,2.6f,5f);
   }
   captionUntil=Mathf.Max(captionUntil,now+1.25f);
  }else if(now>=captionUntil+CaptionFade)VisibleCaption=null;
 }
 void DrawSpeech(Rect area,string text){
  if(speech==null){
   var font=Resources.Load<Font>("KR_Astra_Light");
   speech=new GUIStyle(GUIStyle.none){font=font?font:sim.uiFont,fontSize=20,
    alignment=TextAnchor.MiddleCenter,wordWrap=true,richText=false};
  }
  var content=new GUIContent(text);
  speech.fontSize=20;
  while(speech.fontSize>14&&speech.CalcHeight(content,area.width)>area.height)speech.fontSize--;
  Color prior=GUI.color;GUI.color=new Color(1,1,1,Mathf.SmoothStep(0,1,(captionUntil+CaptionFade-Time.unscaledTime)/CaptionFade));
  float step=Mathf.Max(1,Mathf.Round(PortraitUI.MenuScale*speech.fontSize/32f))/PortraitUI.MenuScale;
  speech.normal.textColor=Color.black;
  for(int x=-1;x<=1;x++)for(int y=-1;y<=1;y++){
   if(x==0&&y==0)continue;
   Rect edge=area;edge.position+=new Vector2(x,y)*step;
   GUI.Label(edge,content,speech);
  }
  speech.normal.textColor=Color.white;GUI.Label(area,content,speech);
  GUI.color=prior;
 }
 void DrawUI(){
  if(SettingsOpen){DrawSettings();return;}if(GeneralSettings){DrawGeneral();return;}
  if(playerOpen){DrawPlayer();return;}
  if(sim.wheel&&sim.wheel.Matching){
   if(VisibleCaption!=null&&VisibleCaption!="Trial commence!"&&!sim.rps.CardIntro)
    DrawSpeech(new Rect(10,PortraitUI.MenuHeight-497,PortraitUI.MenuWidth-20,54),VisibleCaption);
   return;
  }
  if(MiniVisible)DrawMini();
  string caption=VisibleCaption;
  if(sim.rps&&sim.rps.IsOpen&&caption=="Trial commence!")caption=null;
  bool replying=caption!=null;
  if(quick&&IsOpen){
   if(replying)DrawSpeech(new Rect(10,PortraitUI.MenuHeight-156,PortraitUI.MenuWidth-20,68),caption);
   Rect icon=sim.wheel.OpenButton;
   float scale=PortraitUI.MenuScale;
   if(GUI.Button(new Rect(icon.x/scale,icon.y/scale,icon.width/scale,icon.height/scale),GUIContent.none,GUIStyle.none)){
    sim.audioFx.EndPrompt();Close();
   }
   return;
  }
  if(backgroundListening&&AwaitingCommand&&!replying)return;
  if(!IsOpen&&!replying&&Time.unscaledTime>=noticeUntil)return;
  Styles();
  float w=Mathf.Min(340,PortraitUI.MenuWidth-24);
  float height=!IsOpen?54:quick?64:166;
  var rect=new Rect((PortraitUI.MenuWidth-w)/2,PortraitUI.MenuHeight-height-105,w,height);
  if(!IsOpen&&((sim.wheel&&sim.wheel.IsOpen)||(sim.appearance&&sim.appearance.IsOpen))){
   var band=new Rect(10,PortraitUI.MenuHeight-73,PortraitUI.MenuWidth-20,66);
   int priorDepth=GUI.depth;GUI.depth=-110;
   if(replying)DrawSpeech(band,caption);
   else GUI.Label(band,Status,small);
   GUI.depth=priorDepth;
   return;
  }
  if(replying&&!IsOpen){
   DrawSpeech(new Rect(rect.x,sim.rps&&sim.rps.IsOpen?PortraitUI.MenuHeight-304:rect.y-6,w,66),caption);
   return;
  }
  var tint=GUI.color;
  GUI.color=DollMenuTheme.Panel;GUI.Box(rect,GUIContent.none,panel);
  GUI.color=DollMenuTheme.Cyan;GUI.Box(rect,GUIContent.none,frame);GUI.color=tint;
  var message=new Rect(rect.x+8,rect.y+4,w-(IsOpen?62:16),height==64?54:46);
  if(replying)DrawSpeech(message,caption);
  else GUI.Label(message,Status,quick?label:small);
  if(!IsOpen)return;
  if(GUI.Button(new Rect(rect.xMax-52,rect.y+8,44,44),"×",button)){Close();return;}
  if(quick)return;
  GUI.SetNextControlName("DollCommandInput");
  input=GUI.TextField(new Rect(rect.x+12,rect.y+58,w-24,40),input,field);
  if(focusInput&&Event.current.type==EventType.Repaint){GUI.FocusControl("DollCommandInput");focusInput=false;}
  bool enter=GUI.GetNameOfFocusedControl()=="DollCommandInput"&&Event.current.type==EventType.KeyDown&&(Event.current.keyCode==KeyCode.Return||Event.current.keyCode==KeyCode.KeypadEnter);
  if(GUI.Button(new Rect(rect.x+12,rect.y+108,w*.5f-16,44),"Retry voice",button)){ListenOnce();return;}
  if(GUI.Button(new Rect(rect.center.x+4,rect.y+108,w*.5f-16,44),"Send",button)||enter){
   if(enter)Event.current.Use();
   quick=true;
   if(ExecuteCommand(input))FinishQuick();else quick=false;
  }
 }
}