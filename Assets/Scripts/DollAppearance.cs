using UnityEngine;
using System.Linq;
public class DollAppearance:MonoBehaviour {
 public DollLife sim;public SkinnedMeshRenderer body,defaultBody,sharedHair,maskRenderer;
 public Mesh defaultMesh,swimsuitMesh;public Material[] defaultMaterials,swimsuitMaterials;
 public Transform[] defaultBones,swimsuitBones;
 public Bounds bodyBounds;public Renderer maskVisual;
 public Transform maskRoot;public Vector3 maskCenterInRoot,faceCenterInHead;public Quaternion maskBodyRotation;
 public Texture2D panelTexture,borderTexture;public bool IsOpen {get;private set;}
 int appliedOutfit=-1;bool appliedMask;GUIStyle panel,frame,label,button;
 public void Open(){IsOpen=true;if(sim.audioFx)sim.audioFx.PlayUi(sim.audioFx.menuOpen);}
 public void Close(){IsOpen=false;if(sim.audioFx)sim.audioFx.PlayUi(sim.audioFx.back);}
 MeshFilter visor;
 Mesh[] styles;
 Vector3 home;
 Quaternion facing;
 int appliedStyle=-1;
 public void SelectMask(int style){
  sim.state.maskStyle=Mathf.Clamp(style,0,1);
  SetMask(true);
 }
 void FitMask(){
  if(!maskVisual)return;
  if(!visor){
   visor=maskVisual.GetComponent<MeshFilter>();
   home=visor.transform.localPosition;facing=visor.transform.localRotation;
   styles=new[]{visor.sharedMesh,Resources.Load<Mesh>("DollMasks/Outfit04")};
  }
  int style=sim.state.maskStyle=Mathf.Clamp(sim.state.maskStyle,0,1);
  appliedStyle=style;
  if(!styles[style])style=0;
  var mesh=styles[style];
  visor.sharedMesh=mesh;
  var rotation=style==0?facing:facing*Quaternion.Euler(-90,0,0);
  visor.transform.localRotation=rotation;
  float scale=style==0?.7992f:1f;
  visor.transform.localScale=Vector3.one*scale;
  visor.transform.localPosition=home-rotation*(mesh.bounds.center*scale)+facing*new Vector3(0,-.014f,-.021f);
 }
 SkinnedMeshRenderer damaged;
 void LoadDamaged(){
  var rig=sim.model.GetComponentsInChildren<Transform>(true).GroupBy(t=>t.name).ToDictionary(g=>g.Key,g=>g.First());
  var mesh=Resources.Load<Mesh>("Damaged/Body");
  var bind=mesh.bindposes;
  var source=defaultMesh.bindposes;
  var names=Resources.Load<TextAsset>("Damaged/Order").text.Trim().Split('\n');
  var order=new Transform[names.Length];


  for(int i=0;i<names.Length;i++){
   string n=names[i].Trim();
   if(rig.TryGetValue(n,out order[i]))continue;
   string target;
   if(n.StartsWith("Bone_UpperArm_L_"))
    target=n.EndsWith("00")?"Bip001_B_L UpperArm Twist":n.EndsWith("01")?"Bip001 L Forearm":"Bip001 L Hand";
   else if(n.StartsWith("Bone_Thigh_"))
    target="Bip001 "+(n.Contains("_L_")?"L ":"R ")+(n.EndsWith("02")?"Calf":"Thigh");
   else throw new System.InvalidOperationException("Missing damaged outfit joint "+n);
   int k=System.Array.FindIndex(defaultBones,t=>t.name==target);
   var offset=source[k]*bind[i].inverse;
   var joint=new GameObject(n).transform;
   joint.SetParent(defaultBones[k],false);
   joint.localPosition=offset.GetColumn(3);
   joint.localRotation=offset.rotation;
   joint.localScale=offset.lossyScale;
   order[i]=joint;
  }
  var mat=new Material(defaultMaterials[0]){name="Doll damaged body"};
  string[] maps={"_BaseMap","_MaskMap","_ShadeMap","_ShadowMap"},suffix={"","_M","_S","_SM"};
  for(int j=0;j<maps.Length;j++)if(mat.HasProperty(maps[j]))mat.SetTexture(maps[j],Resources.Load<Texture2D>("Damaged/CH10018_04_Body"+suffix[j]));
  damaged=Instantiate(defaultBody,defaultBody.transform.parent);
  damaged.name="Body_Damaged";
  damaged.sharedMesh=mesh;
  damaged.bones=order;
  damaged.sharedMaterials=new[]{mat,defaultMaterials[1]};
  damaged.localBounds=bodyBounds;
 }
 public SkinnedMeshRenderer ActiveBody=>sim.state.outfit==2?damaged:sim.state.outfit==1?body:defaultBody;
 public void Apply(){
  if(!sim||!body)return;int outfit=sim.state.outfit=Mathf.Clamp(sim.state.outfit,0,2);
  if(appliedOutfit!=outfit){
   if(outfit==2&&!damaged)LoadDamaged();
   if(damaged)damaged.enabled=outfit==2;
   body.enabled=outfit==1;if(defaultBody)defaultBody.enabled=outfit==0;appliedOutfit=outfit;
  }
  FitMask();
  if(maskRenderer)maskRenderer.enabled=false;
  if(maskVisual)maskVisual.enabled=sim.state.maskVisible;
  appliedMask=sim.state.maskVisible;
 }
 public void RestoreMaskPose(){if(!maskVisual&&maskRenderer)maskRenderer.enabled=sim.state.maskVisible;}
 void LateUpdate(){if(!sim)return;if(appliedOutfit!=sim.state.outfit||appliedMask!=sim.state.maskVisible||appliedStyle!=sim.state.maskStyle)Apply();RestoreMaskPose();}
 internal const string Difference="GrowUp_LevelUp_003";
 float nextComment;
 public void SetOutfit(int outfit){
  bool changed=sim.state.outfit!=Mathf.Clamp(outfit,0,2);
  if(changed&&sim.audioFx&&Time.unscaledTime>=nextComment&&Random.Range(0,3)==0&&sim.audioFx.Cue(Difference))nextComment=Time.unscaledTime+45;
 if(sim.audioFx)sim.audioFx.PlayUi(sim.audioFx.confirm);sim.state.outfit=Mathf.Clamp(outfit,0,2);Apply();sim.Save();}
 public void SetMask(bool visible){if(sim.audioFx)sim.audioFx.PlayUi(sim.audioFx.confirm);sim.state.maskVisible=visible;Apply();sim.Save();}
 void OnGUI(){if(IsOpen)using(var scale=new PortraitUI.Scope(PortraitUI.MenuEnlargement))DrawUI();}
 void DrawUI(){
  
  GUI.depth=-60;
  if(panel==null){panel=new GUIStyle(GUI.skin.box){border=new RectOffset(20,20,20,20)};panel.normal.background=panelTexture;frame=new GUIStyle(panel);frame.normal.background=borderTexture;label=new GUIStyle(GUI.skin.label){alignment=TextAnchor.MiddleCenter,fontSize=24,font=sim.uiFont};button=new GUIStyle(GUI.skin.button){fontSize=20,font=sim.uiFont,border=new RectOffset(20,20,20,20)};button.normal.background=button.hover.background=button.active.background=panelTexture;button.normal.textColor=button.hover.textColor=button.active.textColor=DollMenuTheme.Cyan;}
  float width=Mathf.Min(380,PortraitUI.MenuWidth-32);Rect box=new Rect((PortraitUI.MenuWidth-width)/2,(PortraitUI.MenuHeight-355)/2,width,355);
  Color old=GUI.color;GUI.color=DollMenuTheme.Panel;GUI.Box(box,GUIContent.none,panel);GUI.color=old;
  GUI.color=DollMenuTheme.Cyan;GUI.Box(box,GUIContent.none,frame);GUI.color=old;label.normal.textColor=DollMenuTheme.Cyan;Color oldBackground=GUI.backgroundColor;GUI.backgroundColor=DollMenuTheme.Button;
  GUI.Label(new Rect(box.x,box.y+12,width,44),"Doll · Appearance",label);
  if(borderTexture){GUI.color=DollMenuTheme.Cyan;GUI.DrawTexture(new Rect(box.x+16,box.y+65,width-32,2),Texture2D.whiteTexture);GUI.color=old;}
  for(int n=0;n<3;n++){
   string title=n==0?"Default":n==1?"Swimsuit":"Damaged";
   if(GUI.Button(new Rect(box.x+24,box.y+73+n*41,width-48,38),title+(sim.state.outfit==n?"  ✓":""),button))SetOutfit(n);
  }
  float cell=(width-56)*.23f;
  for(int i=0;i<3;i++){
   bool selected=sim.state.maskVisible?sim.state.maskStyle==i-1:i==0;
   GUI.backgroundColor=selected?DollMenuTheme.Ink(.75f):DollMenuTheme.Button;
   string name=i==0?"Off":i==1?"Mask":"Damaged Mask";
   if(GUI.Button(new Rect(box.x+24+i*(cell+4),box.y+216,i==2?width-56-2*cell:cell,45),name,button)){
    if(i==0)SetMask(false);else SelectMask(i-1);
   }
  }
  GUI.backgroundColor=DollMenuTheme.Button;
  GUI.Label(new Rect(box.x,box.y+192,width,24),"Mask",label);
  if(GUI.Button(new Rect(box.x+24,box.y+275,width-48,50),"Close",button))Close();
  GUI.backgroundColor=oldBackground;
 }
}
