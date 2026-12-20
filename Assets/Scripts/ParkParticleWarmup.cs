using UnityEngine;
[ExecuteAlways]
public class ParkParticleWarmup:MonoBehaviour {
 public static void Configure(ParticleSystem ps){var renderer=ps.GetComponent<ParticleSystemRenderer>();if(renderer&&System.Array.Exists(renderer.sharedMaterials,m=>m&&m.name.Contains("Boke"))){var main=ps.main;main.maxParticles=1;main.ringBufferMode=ParticleSystemRingBufferMode.Disabled;main.startLifetime=1000000;var color=ps.colorOverLifetime;color.enabled=false;var size=ps.sizeOverLifetime;size.enabled=false;}}
 void OnEnable(){Warm();}
 public void Warm(){foreach(var ps in GetComponentsInChildren<ParticleSystem>(true)){Configure(ps);ps.Simulate(5,false,true,true);ps.Play(false);}}
}



