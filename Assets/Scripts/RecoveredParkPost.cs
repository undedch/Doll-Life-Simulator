using UnityEngine;
[ExecuteAlways,RequireComponent(typeof(Camera))]
public class RecoveredParkPost:MonoBehaviour {
 public Shader shader;

 public float threshold=1.6f,softKnee=.3f,intensity=.28f,scatter=.9f,clamp=4;
 public Texture2D grain;
 Material material;
 void OnRenderImage(RenderTexture source,RenderTexture destination){
  if(!shader){Graphics.Blit(source,destination);return;}
  if(!material)material=new Material(shader){hideFlags=HideFlags.HideAndDontSave};
  var renderer=GetComponent<RecoveredParkRenderer>();float night=renderer&&renderer.sim&&renderer.sim.environment?renderer.sim.environment.NightWeight:0;


  material.SetVector("_BloomParams",new Vector4(Mathf.GammaToLinearSpace(Mathf.Lerp(threshold,.9f,night)),Mathf.Lerp(softKnee,.7f,night),Mathf.Lerp(intensity,1,night),Mathf.Lerp(clamp,10,night)));
  material.SetVector("_FinishParams",new Vector4(Mathf.Pow(2,.1f*night),.6f*night,Mathf.Lerp(.02f,.05f,night)*.05f,grain?Mathf.Lerp(.055f,.10f,night):0));
  if(grain){material.SetTexture("_GrainTex",grain);material.SetVector("_GrainTiling",new Vector4((float)source.width/grain.width,(float)source.height/grain.height,0,0));}
  var a=RenderTexture.GetTemporary(Mathf.Max(1,source.width/2),Mathf.Max(1,source.height/2),0,RenderTextureFormat.ARGBHalf);var b=RenderTexture.GetTemporary(a.width,a.height,0,RenderTextureFormat.ARGBHalf);
  Graphics.Blit(source,a,material,0);
  for(int i=0;i<4;i++){material.SetVector("_BlurOffset",new Vector4((1+i*scatter)/a.width,0,0,0));Graphics.Blit(a,b,material,1);material.SetVector("_BlurOffset",new Vector4(0,(1+i*scatter)/a.height,0,0));Graphics.Blit(b,a,material,1);}
  material.SetTexture("_BloomTex",a);Graphics.Blit(source,destination,material,2);RenderTexture.ReleaseTemporary(a);RenderTexture.ReleaseTemporary(b);
 }
 void OnDisable(){if(material){DestroyImmediate(material);material=null;}}
}
