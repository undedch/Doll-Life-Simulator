using UnityEngine;
[RequireComponent(typeof(Camera))]
public class DollToneMapping : MonoBehaviour {
 public Shader shader;
 Material material;
 void OnRenderImage(RenderTexture source,RenderTexture destination){if(!shader){Graphics.Blit(source,destination);return;}if(!material)material=new Material(shader){hideFlags=HideFlags.HideAndDontSave};Graphics.Blit(source,destination,material);}
 void OnDestroy(){if(material)Destroy(material);}
}
