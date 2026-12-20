using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

[Serializable] public class RecoveredMaterialPair {
 public Material material;
 public string[] floatNames,colorNames;
 public float[] dayFloats,nightFloats;
 public Color[] dayColors,nightColors;
 public void Apply(float night){
  if(material.HasProperty("_RecoveredNightMix"))material.SetFloat("_RecoveredNightMix",night);
  for(int i=0;i<floatNames.Length;i++)material.SetFloat(floatNames[i],Mathf.Lerp(dayFloats[i],nightFloats[i],night));
  for(int i=0;i<colorNames.Length;i++)material.SetColor(colorNames[i],Color.Lerp(dayColors[i],nightColors[i],night));
 }
}


[RequireComponent(typeof(Camera))]
public class RecoveredParkRenderer:MonoBehaviour {
 public DollLife sim;
 public RecoveredMaterialPair[] materials;
 public Vector4 dayDirection,nightDirection;
 public Color dayVirtualColor=Color.white,nightVirtualColor=Color.white;
 public float dayVirtualIntensity=1,nightVirtualIntensity=1;
 public Shader depthShader;
 public Texture3D nightIrradianceR,nightIrradianceG,nightIrradianceB,nightIrradianceCoverage;
 public Vector3 probeMinimum=new Vector3(-45,-3,-45),probeMaximum=new Vector3(45,12,75);
 public int shadowResolution=2048;
 public float shadowExtent=24,depthBias=.0012f;
 public int ShadowDraws {get;private set;}
 public int ShadowVersion {get;private set;}
 public RenderTexture ShadowMap=>shadowMap;
 public Matrix4x4 WorldToShadow {get;private set;}
 RenderTexture shadowMap;
 Renderer[] renderers;
 readonly Dictionary<Material,Material> casters=new Dictionary<Material,Material>();
 readonly Vector4[] lightDirections=new Vector4[4],lightColors=new Vector4[4],shadowColumns=new Vector4[20];
 readonly Vector4[] pointPositions=new Vector4[32],pointColors=new Vector4[32],pointAttenuation=new Vector4[32],pointDirections=new Vector4[32];
 CommandBuffer commands;
 float lastNight=-10;
 Vector3 lastCenter;
 Quaternion lastRotation;
 int lastFrame=-1;
 public static Vector4 NativeDirection(Transform light){Vector4 c=light.localToWorldMatrix.GetColumn(2);return new Vector4(-c.x,-c.y,-c.z,0);}
 public static Vector4 NativeLinearColor(Color c,float intensity){return new Vector4(Mathf.GammaToLinearSpace(c.r)*intensity,Mathf.GammaToLinearSpace(c.g)*intensity,Mathf.GammaToLinearSpace(c.b)*intensity,1);}
 public void RefreshCasters(){lastFrame=-1;renderers=FindObjectsByType<Renderer>(FindObjectsInactive.Include,FindObjectsSortMode.None);}
 void OnEnable(){RefreshCasters();if(sim)sim.reconstructedRenderer=this;}
 void OnPreCull(){Prepare();}
 public void Prepare(){
  if(!sim||!depthShader)return;
  var character=sim.model.GetComponent<DollCharacterRenderer>();if(character)character.Prepare();
  float night=sim.environment?sim.environment.NightWeight:0;
  Shader.SetGlobalFloat("_DollDayFill",1-night);
  if(Mathf.Abs(lastNight-night)>.0001f){foreach(var pair in materials)pair.Apply(night);lastNight=night;lastFrame=-1;}


  Vector4 mainDirection=NativeDirection(sim.sun.transform);
  Vector4 mainColor=(Vector4)(sim.sun.color.linear*sim.sun.intensity);mainColor.w=1;
  for(int i=0;i<4;i++){lightDirections[i]=mainDirection;lightColors[i]=mainColor;}
  lightDirections[1]=Vector4.Lerp(dayDirection,nightDirection,night);
  lightColors[1]=Vector4.Lerp(NativeLinearColor(dayVirtualColor,dayVirtualIntensity),NativeLinearColor(nightVirtualColor,nightVirtualIntensity),night);


  Vector3 faceView=(sim.view.transform.position-sim.motion.head.position).normalized;
  Vector3 faceKey=Vector3.Slerp(((Vector3)lightDirections[1]).normalized,faceView,.65f).normalized;
  lightDirections[2]=new Vector4(faceKey.x,faceKey.y,faceKey.z,0);lightColors[2]=lightColors[1];
  Shader.SetGlobalVectorArray("_VirtualLightDir",lightDirections);Shader.SetGlobalVectorArray("_VirtualLightColor",lightColors);
  if(nightIrradianceR){Shader.SetGlobalTexture("_RecoveredProbeR",nightIrradianceR);Shader.SetGlobalTexture("_RecoveredProbeG",nightIrradianceG);Shader.SetGlobalTexture("_RecoveredProbeB",nightIrradianceB);Shader.SetGlobalTexture("_RecoveredProbeCoverage",nightIrradianceCoverage);Vector3 size=probeMaximum-probeMinimum;Shader.SetGlobalVector("_RecoveredProbeMin",probeMinimum);Shader.SetGlobalVector("_RecoveredProbeScale",new Vector4((nightIrradianceR.width-1)/(size.x*nightIrradianceR.width),(nightIrradianceR.height-1)/(size.y*nightIrradianceR.height),(nightIrradianceR.depth-1)/(size.z*nightIrradianceR.depth),0));Shader.SetGlobalVector("_RecoveredProbeOffset",new Vector4(.5f/nightIrradianceR.width,.5f/nightIrradianceR.height,.5f/nightIrradianceR.depth,0));Shader.SetGlobalFloat("_RecoveredProbeNight",night);}else Shader.SetGlobalFloat("_RecoveredProbeNight",0);
  Shader.SetGlobalVector("_GlobalMipBias",Vector4.zero);
  int lightCount=0;foreach(var light in sim.environment.nightLights){if(!light||!light.isActiveAndEnabled||lightCount==32||(light.type!=LightType.Point&&light.type!=LightType.Spot))continue;Vector3 p=light.transform.position;pointPositions[lightCount]=new Vector4(p.x,p.y,p.z,1);pointColors[lightCount]=(Vector4)(light.color.linear*light.intensity);Vector3 direction=-light.transform.forward;pointDirections[lightCount]=new Vector4(direction.x,direction.y,direction.z,0);float z=0,w=1;if(light.type==LightType.Spot){float outer=Mathf.Cos(light.spotAngle*.5f*Mathf.Deg2Rad),inner=Mathf.Cos(light.innerSpotAngle*.5f*Mathf.Deg2Rad);z=1/Mathf.Max(.001f,inner-outer);w=-outer*z;}pointAttenuation[lightCount]=new Vector4(1/Mathf.Max(.001f,light.range*light.range),0,z,w);lightCount++;}
  Shader.SetGlobalVector("_FPParams0",new Vector4(0,0,0,lightCount));Shader.SetGlobalVector("_FPParams1",Vector4.zero);Shader.SetGlobalVector("_FPParams2",Vector4.zero);
  Shader.SetGlobalVectorArray("_AdditionalLightsPosition",pointPositions);Shader.SetGlobalVectorArray("_AdditionalLightsColor",pointColors);Shader.SetGlobalVectorArray("_AdditionalLightsAttenuation",pointAttenuation);Shader.SetGlobalVectorArray("_AdditionalLightsSpotDir",pointDirections);
  Shader.SetGlobalVector("_RecoveredFogColor",RenderSettings.fogColor.linear);
  Shader.SetGlobalVector("_RecoveredFogRange",new Vector4(RenderSettings.fogStartDistance,RenderSettings.fogEndDistance,0,0));
  Shader.SetGlobalVector("_ScaledScreenParams",new Vector4(GetComponent<Camera>().pixelWidth,GetComponent<Camera>().pixelHeight,0,0));
  RenderShadow();
 }
 void RenderShadow(){
  if(!shadowMap){shadowMap=new RenderTexture(shadowResolution,shadowResolution,24,RenderTextureFormat.RFloat,RenderTextureReadWrite.Linear){name="Reconstructed park shadow depth",filterMode=FilterMode.Point,wrapMode=TextureWrapMode.Clamp,hideFlags=HideFlags.DontSave};shadowMap.Create();}
  Vector3 center=sim.doll.position+Vector3.up;
  Quaternion rotation=sim.sun.transform.rotation;

  float texel=shadowExtent*2/shadowResolution;Vector3 lightCenter=Quaternion.Inverse(rotation)*center;
  lightCenter.x=Mathf.Round(lightCenter.x/texel)*texel;lightCenter.y=Mathf.Round(lightCenter.y/texel)*texel;center=rotation*lightCenter;
  if(lastFrame==Time.frameCount && center==lastCenter && rotation==lastRotation)return;
  lastFrame=Time.frameCount;lastCenter=center;lastRotation=rotation;
  Matrix4x4 view=Matrix4x4.Scale(new Vector3(1,1,-1))*Matrix4x4.TRS(center-rotation*Vector3.forward*45,rotation,Vector3.one).inverse;
  Matrix4x4 projection=GL.GetGPUProjectionMatrix(Matrix4x4.Ortho(-shadowExtent,shadowExtent,-shadowExtent,shadowExtent,.1f,90),true);

  Matrix4x4 texture=Matrix4x4.identity;texture.m00=.5f;texture.m11=SystemInfo.graphicsUVStartsAtTop?-.5f:.5f;texture.m03=.5f;texture.m13=.5f;
  Matrix4x4 worldToShadow=texture*projection*view;
  WorldToShadow=worldToShadow;
  for(int cascade=0;cascade<5;cascade++)for(int column=0;column<4;column++)shadowColumns[cascade*4+column]=worldToShadow.GetColumn(column);
  Shader.SetGlobalVectorArray("_MainLightWorldToShadow",shadowColumns);
  Shader.SetGlobalVector("_CascadeShadowSplitSpheres0",new Vector4(center.x,center.y,center.z,0));
  Shader.SetGlobalVector("_CascadeShadowSplitSpheres1",Vector4.zero);Shader.SetGlobalVector("_CascadeShadowSplitSpheres2",Vector4.zero);Shader.SetGlobalVector("_CascadeShadowSplitSpheres3",Vector4.zero);
  Shader.SetGlobalVector("_CascadeShadowSplitSphereRadii",new Vector4(10000,0,0,0));
  Shader.SetGlobalVector("_MainLightShadowParams",new Vector4(sim.sun.shadowStrength,0,0,0));
  Shader.SetGlobalVector("_RecoveredShadowSettings",new Vector4(1f/shadowResolution,depthBias,SystemInfo.usesReversedZBuffer?1:0,0));
  if(commands==null)commands=new CommandBuffer{name="Reconstructed park shadow casters"};commands.Clear();commands.SetRenderTarget(shadowMap);commands.SetViewport(new Rect(0,0,shadowResolution,shadowResolution));
  float clear=SystemInfo.usesReversedZBuffer?0:1;commands.ClearRenderTarget(true,true,new Color(clear,clear,clear,1));commands.SetViewProjectionMatrices(view,projection);
  commands.SetGlobalMatrix("_RecoveredShadowVP",projection*view);
  ShadowDraws=0;
  if(renderers==null)renderers=FindObjectsByType<Renderer>(FindObjectsInactive.Include,FindObjectsSortMode.None);
  foreach(var renderer in renderers){
   if(!renderer||!renderer.enabled||!renderer.gameObject.activeInHierarchy||renderer.shadowCastingMode==ShadowCastingMode.Off)continue;
   string name=renderer.name;if(name.Contains("Cloud")||name.Contains("Star")||name.Contains("Background")||name.Contains("Sky"))continue;
   if(Vector3.Distance(renderer.bounds.ClosestPoint(center),center)>shadowExtent*1.5f)continue;
   var sourceMaterials=renderer.sharedMaterials;
   for(int slot=0;slot<sourceMaterials.Length;slot++){
    var source=sourceMaterials[slot];if(!source)continue;
    if(!casters.TryGetValue(source,out var caster)){
     caster=new Material(depthShader){hideFlags=HideFlags.HideAndDontSave};bool recovered=source.shader.name.StartsWith("DollLife/Reconstructed");string textureName=source.HasProperty("_BaseMap")?"_BaseMap":"_MainTex";
     caster.SetTexture("_MainTex",source.HasProperty(textureName)?source.GetTexture(textureName):Texture2D.whiteTexture);
     caster.SetTextureScale("_MainTex",source.HasProperty(textureName)?source.GetTextureScale(textureName):Vector2.one);
     float cutoff=source.HasProperty("_AlphaClip")&&source.GetFloat("_AlphaClip")>.5f?(source.HasProperty("_Cutoff")?source.GetFloat("_Cutoff"):.5f):(!recovered&&source.HasProperty("_Cutoff")?source.GetFloat("_Cutoff"):0);
     caster.SetFloat("_Cutoff",cutoff);casters[source]=caster;
    }
    commands.DrawRenderer(renderer,caster,slot);ShadowDraws++;
   }
  }
  var camera=GetComponent<Camera>();commands.SetViewProjectionMatrices(camera.worldToCameraMatrix,GL.GetGPUProjectionMatrix(camera.projectionMatrix,true));Graphics.ExecuteCommandBuffer(commands);
  Shader.SetGlobalTexture("_RecoveredShadowMap",shadowMap);ShadowVersion++;
 }
 void OnDisable(){if(commands!=null){commands.Release();commands=null;}foreach(var material in casters.Values)if(material)DestroyImmediate(material);casters.Clear();if(shadowMap){shadowMap.Release();DestroyImmediate(shadowMap);shadowMap=null;}}
}
