using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations;
using UnityEngine.Playables;
public class DollMotion : MonoBehaviour {
 internal ParkRoutine routine;
 public Transform body,model,viewerTarget,head,neck,leftEye,rightEye,leftThigh,rightThigh,leftCalf,rightCalf,leftFoot,rightFoot,leftArm,rightArm,leftForearm,rightForearm,leftHand,rightHand,spine;
 public Transform[] bones; public Vector3[] positions,scales; public Quaternion[] rotations;
 public AnimationClip idleClip,walkClip;
 public DollRps minigame;public DollHair hair;public DollHeadPat patting;public float PettingBlend {get;private set;}
 Vector3[] quietPositions;Quaternion[] quietRotations;
 PlayableGraph graph;AnimationMixerPlayable mixer;AnimationClipPlayable idlePlayer,walkPlayer;
 double idleTime,walkTime;
 Vector2 headGoal,eyeOffset;
 public Vector2 EyeOffset=>eyeOffset;
 public bool UsingAnimationBlend=>graph.IsValid()&&idleClip&&walkClip;
 public Vector3 leftFootHome,rightFootHome;public Quaternion leftFootRotation,rightFootRotation;
 public float WalkBlend {get;private set;}public float AttentionYaw {get;private set;}public float AttentionPitch {get;private set;}
 float cycle,blendVelocity;NavMeshAgent agent;public Transform hips;
 public bool HasLegBones=>leftThigh&&rightThigh&&leftCalf&&rightCalf&&leftFoot&&rightFoot;
 public void CaptureBindPose(){
  bones=model.GetComponentsInChildren<Transform>(true);positions=new Vector3[bones.Length];rotations=new Quaternion[bones.Length];scales=new Vector3[bones.Length];
  for(int i=0;i<bones.Length;i++){var bone=bones[i];positions[i]=bone.localPosition;rotations[i]=bone.localRotation;scales[i]=bone.localScale;
   if(bone.name=="Bip001 Pelvis")hips=bone;
   switch(bone.name){
    case "Bip001 Head":head=bone;break;case "Bip001 Neck":neck=bone;break;case "Bip001 Eye_L_00":leftEye=bone;break;case "Bip001 Eye_R_00":rightEye=bone;break;
    case "Bip001 L Thigh":leftThigh=bone;break;case "Bip001 R Thigh":rightThigh=bone;break;case "Bip001 L Calf":leftCalf=bone;break;case "Bip001 R Calf":rightCalf=bone;break;
    case "Bip001 L Foot":leftFoot=bone;break;case "Bip001 R Foot":rightFoot=bone;break;case "Bip001 L UpperArm":leftArm=bone;break;case "Bip001 R UpperArm":rightArm=bone;break;
    case "Bip001 L Forearm":leftForearm=bone;break;case "Bip001 R Forearm":rightForearm=bone;break;case "Bip001 L Hand":leftHand=bone;break;case "Bip001 R Hand":rightHand=bone;break;case "Bip001 Spine1":spine=bone;break;
   }}
  leftFootHome=body.InverseTransformPoint(leftFoot.position);rightFootHome=body.InverseTransformPoint(rightFoot.position);leftFootRotation=Quaternion.Inverse(body.rotation)*leftFoot.rotation;rightFootRotation=Quaternion.Inverse(body.rotation)*rightFoot.rotation;
 }
 public void RestoreBind(){if(bones==null)return;for(int i=0;i<bones.Length;i++)if(bones[i]){bones[i].localPosition=positions[i];bones[i].localRotation=rotations[i];bones[i].localScale=scales[i];}}
 public void ConfigurePettingPose(){
  if(!idleClip||bones==null)return;quietPositions=new Vector3[bones.Length];quietRotations=new Quaternion[bones.Length];var savedPositions=new Vector3[bones.Length];var savedRotations=new Quaternion[bones.Length];
  for(int i=0;i<bones.Length;i++){savedPositions[i]=bones[i].localPosition;savedRotations[i]=bones[i].localRotation;}
  idleClip.SampleAnimation(model.gameObject,0);for(int i=0;i<bones.Length;i++){quietPositions[i]=bones[i].localPosition;quietRotations[i]=bones[i].localRotation;bones[i].localPosition=savedPositions[i];bones[i].localRotation=savedRotations[i];}
 }
 public void QuietBase(float weight){if(quietRotations==null)return;for(int i=0;i<bones.Length;i++){bones[i].localPosition=Vector3.Lerp(bones[i].localPosition,quietPositions[i],weight);bones[i].localRotation=Quaternion.Slerp(bones[i].localRotation,quietRotations[i],weight);}}
 public void QuietArms(float weight){if(quietRotations==null)return;for(int i=0;i<bones.Length;i++){string n=bones[i].name;if(n.StartsWith("Bip001")&&(n.Contains("UpperArm")||n.Contains("Forearm")||n.Contains("Hand")||n.Contains("Finger")))bones[i].localRotation=Quaternion.Slerp(bones[i].localRotation,quietRotations[i],weight);}}
 void CalmPetting(float dt){
  float target=patting&&patting.IsActive?1:0;PettingBlend=Mathf.Lerp(PettingBlend,target,1-Mathf.Exp(-(target>PettingBlend?12:8)*dt));if(PettingBlend<.001f)PettingBlend=0;
  if(quietPositions==null||PettingBlend<=0)return;for(int i=0;i<bones.Length;i++){bones[i].localPosition=Vector3.Lerp(bones[i].localPosition,quietPositions[i],PettingBlend);bones[i].localRotation=Quaternion.Slerp(bones[i].localRotation,quietRotations[i],PettingBlend);}
 }
 public void Evaluate(float dt){
  if(!agent&&body)agent=body.GetComponent<NavMeshAgent>();float speed=agent&&agent.enabled&&agent.isOnNavMesh?agent.velocity.magnitude:0;
  WalkBlend=Mathf.SmoothDamp(WalkBlend,speed>.06f?Mathf.Clamp01(speed/.7f):0,ref blendVelocity,.18f,10,dt);
  if(Application.isPlaying&&idleClip&&walkClip){
   if(!graph.IsValid()){var animator=model.GetComponent<Animator>();animator.applyRootMotion=false;animator.cullingMode=AnimatorCullingMode.AlwaysAnimate;graph=PlayableGraph.Create("Doll idle-walk blend");graph.SetTimeUpdateMode(DirectorUpdateMode.Manual);mixer=AnimationMixerPlayable.Create(graph,2);idlePlayer=AnimationClipPlayable.Create(graph,idleClip);walkPlayer=AnimationClipPlayable.Create(graph,walkClip);idlePlayer.SetApplyFootIK(false);walkPlayer.SetApplyFootIK(false);graph.Connect(idlePlayer,0,mixer,0);graph.Connect(walkPlayer,0,mixer,1);var output=AnimationPlayableOutput.Create(graph,"Doll",animator);output.SetSourcePlayable(mixer);graph.Play();}
   if(!(patting&&patting.IsActive)&&!(minigame&&minigame.Active)&&PettingBlend<.01f)idleTime+=dt;walkTime+=speed*dt*1.2;idlePlayer.SetTime(idleTime%idleClip.length);walkPlayer.SetTime(walkTime%walkClip.length);mixer.SetInputWeight(0,1-WalkBlend);mixer.SetInputWeight(1,WalkBlend);graph.Evaluate(0);CalmPetting(dt);if(minigame&&minigame.Active)QuietBase(Mathf.SmoothStep(0,1,minigame.PoseBlend));routine?.Pose(dt);ApplyAttention(dt);if(hair)hair.Simulate(dt);return;
  }
  cycle=Mathf.Repeat(cycle+speed*dt*1.2f,1);SampleWalkPose(cycle,WalkBlend);CalmPetting(dt);if(minigame&&minigame.Active)QuietBase(Mathf.SmoothStep(0,1,minigame.PoseBlend));routine?.Pose(dt);ApplyAttention(dt);if(hair)hair.Simulate(dt);
 }
 public void SampleWalkPose(float phase,float amount){
  RestoreBind();float previous=WalkBlend;WalkBlend=amount;cycle=Mathf.Repeat(phase,1);if(hips)hips.position+=(-body.up*(.045f+.006f*Mathf.Cos(cycle*Mathf.PI*4))+body.right*Mathf.Sin(cycle*Mathf.PI*2)*.008f)*WalkBlend;
  RelaxArm(leftArm,leftForearm,leftHand,-1);RelaxArm(rightArm,rightForearm,rightHand,1);float swing=Mathf.Sin(cycle*Mathf.PI*2)*12*WalkBlend;
  if(leftArm)leftArm.Rotate(body.right,swing,Space.World);if(rightArm)rightArm.Rotate(body.right,-swing,Space.World);
  if(HasLegBones){Step(leftThigh,leftCalf,leftFoot,leftFootHome,leftFootRotation,cycle);Step(rightThigh,rightCalf,rightFoot,rightFootHome,rightFootRotation,Mathf.Repeat(cycle+.5f,1));}
  if(spine)spine.Rotate(body.right,Mathf.Sin(phase*Mathf.PI*2)*.35f,Space.World);WalkBlend=previous;
 }
 public void PreviewIdle(){if(idleClip)idleClip.SampleAnimation(model.gameObject,0);ApplyAttention(1);}
 void OnDestroy(){if(graph.IsValid())graph.Destroy();}
 void RelaxArm(Transform upper,Transform lower,Transform hand,float side){if(!upper||!lower||!hand)return;Vector3 direction=(-body.up+body.right*side*.12f+body.forward*.05f).normalized;upper.rotation=Quaternion.FromToRotation(lower.position-upper.position,direction)*upper.rotation;direction=(-body.up+body.forward*.12f).normalized;lower.rotation=Quaternion.FromToRotation(hand.position-lower.position,direction)*lower.rotation;}
 void Step(Transform thigh,Transform calf,Transform foot,Vector3 home,Quaternion rotation,float phase){
  float z,lift;if(phase<.6f){z=Mathf.Lerp(.25f,-.25f,phase/.6f);lift=0;}else{float t=(phase-.6f)/.4f;z=Mathf.Lerp(-.25f,.25f,Mathf.SmoothStep(0,1,t));lift=Mathf.Sin(t*Mathf.PI)*.045f;}
  Vector3 target=body.TransformPoint(home+new Vector3(0,lift,z)*WalkBlend),hip=thigh.position;float a=Vector3.Distance(hip,calf.position),b=Vector3.Distance(calf.position,foot.position);
  Vector3 direction=target-hip;float distance=Mathf.Clamp(direction.magnitude,.03f,a+b-.001f);direction.Normalize();float along=(a*a+distance*distance-b*b)/(2*distance),perpendicular=Mathf.Sqrt(Mathf.Max(0,a*a-along*along));
  Vector3 bend=Vector3.ProjectOnPlane(body.forward,direction).normalized,knee=hip+direction*along+bend*perpendicular;
  thigh.rotation=Quaternion.FromToRotation(calf.position-hip,knee-hip)*thigh.rotation;calf.rotation=Quaternion.FromToRotation(foot.position-calf.position,target-calf.position)*calf.rotation;foot.rotation=body.rotation*rotation;
 }
 public void ApplyAttention(float dt,float samplePhase=-1){


  for(int i=0;i<bones.Length;i++)if(bones[i].name.StartsWith("Bip001 Eye_")){bones[i].localPosition=positions[i];bones[i].localScale=scales[i];if(bones[i]==leftEye||bones[i]==rightEye)bones[i].localRotation=rotations[i];}
  if(!head||!viewerTarget)return;Vector3 focus=viewerTarget.position,aim=focus;bool observing=routine!=null&&routine.Gaze(out aim);if(observing)focus=aim;Vector3 target=body.InverseTransformDirection(focus-head.position);float yaw=Mathf.Atan2(target.x,target.z)*Mathf.Rad2Deg,pitch=Mathf.Atan2(target.y,new Vector2(target.x,target.z).magnitude)*Mathf.Rad2Deg;bool attentive=target.magnitude<9&&Mathf.Abs(yaw)<115;

  Vector2 desired=attentive?new Vector2(Mathf.Clamp(yaw,-65,65),Mathf.Clamp(pitch,-25,30)):Vector2.zero;
  bool snap=samplePhase>=0||dt>=.9f;
  headGoal=Vector2.Lerp(headGoal,desired,snap?1:1-Mathf.Exp(-9*dt));
  float blend=snap?1:1-Mathf.Exp(-5*dt);
  AttentionYaw=Mathf.Lerp(AttentionYaw,headGoal.x,blend);
  AttentionPitch=Mathf.Lerp(AttentionPitch,headGoal.y,blend);

  float idle=hair&&hair.TryGetComponent<DollHems>(out var hems)?hems.IdleFit:0;
  float phase=samplePhase>=0?samplePhase:idleClip?Mathf.Repeat((float)idleTime/idleClip.length,1):0;
  float room=Mathf.SmoothStep(0,1,Mathf.InverseLerp(.12f,.28f,Mathf.Abs(phase-.5f)));
  if(observing)idle=0;
  float lookYaw=Mathf.Lerp(AttentionYaw,Mathf.Clamp(AttentionYaw,-15,15)*room,idle);
  float lookPitch=Mathf.Lerp(AttentionPitch,Mathf.Clamp(AttentionPitch,-7,7)*room,idle);
  Turn(neck,lookYaw*.25f,lookPitch*.25f);Turn(head,lookYaw*.6f,lookPitch*.6f);float eyeYaw=attentive?Mathf.Clamp(yaw-lookYaw*.85f,-5,5):0,eyePitch=attentive?Mathf.Clamp(pitch-lookPitch*.85f,-4,4):0;eyeOffset=Vector2.Lerp(eyeOffset,new Vector2(eyeYaw,eyePitch),snap?1:1-Mathf.Exp(-32*dt));
  Turn(leftEye,eyeOffset.x,eyeOffset.y);Turn(rightEye,eyeOffset.x,eyeOffset.y);
 }
 void Turn(Transform bone,float yaw,float pitch){if(bone)bone.rotation=Quaternion.AngleAxis(yaw,body.up)*Quaternion.AngleAxis(-pitch,body.right)*bone.rotation;}
}


