using System;
using System.Collections.Generic;
using UnityEngine;

public class DollHair : MonoBehaviour {
 [Serializable] public class Link {public Transform joint,tip;public Quaternion localRotation,bodyFrameRotation;public Vector3 direction,headOffset;public float length;public bool back,inner;[NonSerialized]public Vector3 position,previous;}
 public DollMotion motion;
 public Link[] links;
 bool initialized;
 Vector3 lastBody;
 Quaternion lastBodyRotation;
 public int SegmentCount=>links==null?0:links.Length;
 public float MaxLengthError {get;private set;}
 public float MaxBendAngle {get;private set;}
 public void Configure(DollMotion source){
  motion=source;var list=new List<Link>();
  foreach(var root in source.bones){bool back=root.name.StartsWith("Bone_Hair_B_")||root.name.StartsWith("Bone_Hair_BB_");bool side=root.name=="Bone_Hair_L_R_00"||root.name=="Bone_Hair_R_R_00";if(!root.name.EndsWith("_00")||(!back&&!side))continue;
   Transform current=root;while(current.childCount>0){Transform child=current.GetChild(0);if(!child.name.StartsWith("Bone_Hair_"))break;list.Add(new Link{joint=current,tip=child,localRotation=current.localRotation,bodyFrameRotation=Quaternion.Inverse(source.body.rotation)*current.rotation,headOffset=source.body.InverseTransformDirection(current.position-source.head.position),direction=source.body.InverseTransformDirection(child.position-current.position).normalized,length=Vector3.Distance(child.position,current.position),back=back,inner=root.name.Contains("_BB_")});current=child;}
  }links=list.ToArray();
 }
 float drift,driftVelocity;
 int updatedFrame=-1;
 void UpdateDrift(float dt){
  if(dt<=0||updatedFrame==Time.frameCount)return;
  updatedFrame=Time.frameCount;
  var body=motion.body;
  Vector3 travel=body.position-lastBody;
  if(!initialized||dt>.12f||travel.sqrMagnitude>.64f){
   drift=driftVelocity=0;
  }else{
   float sideways=Vector3.Dot(travel,body.right)/dt;
   float turn=Vector3.SignedAngle(lastBodyRotation*Vector3.forward,body.forward,body.up)/dt;
   float target=Mathf.Clamp(-sideways*1.8f+turn*.009f,-2.2f,2.2f);
   drift=Mathf.SmoothDamp(drift,target,ref driftVelocity,.19f,20,dt);
  }
  initialized=true;lastBody=body.position;lastBodyRotation=body.rotation;
 }
 public void Simulate(float dt){PoseHair(dt,null);}
 internal void PoseHair(float dt,float? testAngle){
  if(links==null||links.Length==0||!motion)return;
  MaxLengthError=0;MaxBendAngle=0;
  UpdateDrift(dt);
  for(int i=0;i<motion.bones.Length;i++)if(motion.bones[i].name.StartsWith("Bone_Hair_")){
   motion.bones[i].localPosition=motion.positions[i];motion.bones[i].localRotation=motion.rotations[i];motion.bones[i].localScale=motion.scales[i];
  }



  foreach(var link in links){


   if(link.joint.parent!=motion.head)link.joint.rotation=motion.body.rotation*link.bodyFrameRotation;


   if(link.back && link.joint.name.EndsWith("_02",StringComparison.Ordinal)){
    float t=Time.time-(link.inner?.14f:0);
    float idle=1.45f*Mathf.Sin(t*1.92f)+.48f*Mathf.Sin(t*3.17f+.65f);
    float angle=testAngle??Mathf.Clamp(idle+drift,-2.6f,2.6f);
    float arc=1.23f*(Mathf.Sqrt(angle*angle+.04f)-.2f);
    link.joint.rotation=Quaternion.AngleAxis(arc,motion.body.right)*Quaternion.AngleAxis(angle,motion.body.forward)*link.joint.rotation;
    MaxBendAngle=Mathf.Max(MaxBendAngle,Mathf.Abs(angle));
   }
   link.position=link.previous=link.tip.position;
   MaxLengthError=Mathf.Max(MaxLengthError,Mathf.Abs(Vector3.Distance(link.joint.position,link.tip.position)-link.length));
  }

 }
 public void ResetSimulation(){initialized=false;updatedFrame=-1;drift=driftVelocity=0;}
}
