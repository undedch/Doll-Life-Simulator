using UnityEngine;
[ExecuteAlways]
public class DollCharacterRenderer:MonoBehaviour {
 public DollHeadPat patting;public DollMotion motion;public Material[] materials;
 public void Prepare(){
  if(!motion||materials==null)return;
  Quaternion gaze=Quaternion.AngleAxis(motion.AttentionYaw*.85f,motion.body.up)*Quaternion.AngleAxis(-motion.AttentionPitch*.85f,motion.body.right)*motion.body.rotation;
  if(patting)gaze=patting.PoseDelta*gaze;
  if(motion.minigame&&motion.minigame.Active)gaze=motion.minigame.HeadDelta*gaze;
  foreach(var material in materials)if(material){
   if(material.HasProperty("_HeadBoneForward"))material.SetVector("_HeadBoneForward",gaze*Vector3.forward);
   if(material.HasProperty("_HeadBoneRight"))material.SetVector("_HeadBoneRight",gaze*Vector3.right);
   if(material.HasProperty("_HeadBoneUp"))material.SetVector("_HeadBoneUp",gaze*Vector3.up);
  }
 }
 void LateUpdate(){Prepare();}
}
