using System;
using UnityEngine;

[Serializable] public class ParkLightProfile {
 public Color sky,equator,ground,fog,key;
 public float intensity,fogStart,fogEnd;
 public Quaternion rotation;
}
[Serializable] public class ParkMaterialVariant {
 public Renderer renderer;public int slot;public Material day,night;
 public void Apply(float nightWeight){if(!renderer)return;Material selected=nightWeight>=.5f?night:day;var current=renderer.sharedMaterials;if(current[slot]==selected)return;current[slot]=selected;renderer.sharedMaterials=current;}
}
public class ParkEnvironment : MonoBehaviour {
 public ParkLightProfile day,night;
 public Material[] blendedMaterials;
 public Light[] nightLights;
 public float[] nightIntensities;
 public bool[] nightRealtime;
 public GameObject nightDecor;
 public GameObject dayVfx,nightVfx;public int restoredDayParticles,restoredNightParticles;
 public Renderer[] dayOnlyRenderers,nightSwitchedRenderers;
 public ParkMaterialVariant[] materialVariants;
 public int matchedRenderers,nightOnlyRenderers,sourceNightLights;
 public float NightWeight {get;private set;}
 public void Apply(float hour,Light key,Camera camera){
  float morning=Mathf.SmoothStep(0,1,Mathf.InverseLerp(6,8,hour)),evening=1-Mathf.SmoothStep(0,1,Mathf.InverseLerp(17,19,hour));float daylight=morning*evening;NightWeight=1-daylight;
  RenderSettings.ambientMode=UnityEngine.Rendering.AmbientMode.Trilight;RenderSettings.ambientIntensity=1;
  RenderSettings.ambientSkyColor=Color.Lerp(night.sky,day.sky,daylight);RenderSettings.ambientEquatorColor=Color.Lerp(night.equator,day.equator,daylight);RenderSettings.ambientGroundColor=Color.Lerp(night.ground,day.ground,daylight);
  RenderSettings.fog=true;RenderSettings.fogMode=FogMode.Linear;RenderSettings.fogColor=Color.Lerp(night.fog,day.fog,daylight);RenderSettings.fogStartDistance=Mathf.Lerp(night.fogStart,day.fogStart,daylight);RenderSettings.fogEndDistance=Mathf.Lerp(night.fogEnd,day.fogEnd,daylight);
  camera.backgroundColor=RenderSettings.fogColor;key.color=Color.Lerp(night.key,day.key,daylight);key.intensity=Mathf.Lerp(night.intensity,day.intensity,daylight);key.transform.rotation=Quaternion.Slerp(night.rotation,day.rotation,daylight);key.shadowStrength=Mathf.Lerp(.35f,.55f,daylight);
  foreach(var material in blendedMaterials)if(material)material.SetFloat("_NightBlend",NightWeight);
  for(int i=0;i<nightLights.Length;i++){if(!nightLights[i])continue;bool realtime=nightRealtime==null||nightRealtime.Length!=nightLights.Length||nightRealtime[i];nightLights[i].enabled=realtime&&NightWeight>.001f;nightLights[i].intensity=nightIntensities[i]*NightWeight;}
  if(nightDecor)nightDecor.SetActive(NightWeight>.5f);
  if(dayVfx&&dayVfx.activeSelf!=(NightWeight<.5f))dayVfx.SetActive(NightWeight<.5f);
  if(nightVfx&&nightVfx.activeSelf!=(NightWeight>=.5f))nightVfx.SetActive(NightWeight>=.5f);
  if(dayOnlyRenderers!=null)foreach(var renderer in dayOnlyRenderers)if(renderer)renderer.enabled=NightWeight<.5f;
  if(nightSwitchedRenderers!=null)foreach(var renderer in nightSwitchedRenderers)if(renderer)renderer.enabled=NightWeight>=.5f;
  if(materialVariants!=null)foreach(var variant in materialVariants)variant.Apply(NightWeight);
 }
}
