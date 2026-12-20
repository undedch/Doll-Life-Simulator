using UnityEngine;
public class PlayerBenchSeat:MonoBehaviour {
 public DollLife sim;public bool Seated {get;private set;}public Vector3 StandPosition {get;private set;}public ParkBench Bench {get;private set;}
 Vector3 cameraHome;Quaternion cameraRotation;Quaternion standRotation;
 public bool Sit(ParkBench bench){if(Seated){Stand();return true;}if(!bench||sim.handling.IsInMotion||Vector3.Distance(sim.player.position,bench.SeatPosition)>4)return false;
  var controller=sim.player.GetComponent<CharacterController>();StandPosition=sim.player.position;standRotation=sim.player.rotation;cameraHome=sim.view.transform.localPosition;cameraRotation=sim.view.transform.localRotation;Bench=bench;Seated=true;controller.enabled=false;
  Vector3 side=Vector3.Cross(Vector3.up,bench.Facing).normalized;float sign=Vector3.Dot(sim.player.position-bench.SeatPosition,side)>=0?1:-1;sim.player.position=bench.SeatPosition+side*(sign*.7f)+bench.Facing*.06f;sim.player.rotation=Quaternion.LookRotation(bench.Facing);sim.view.transform.localPosition=Vector3.up*.65f;sim.view.transform.localRotation=Quaternion.identity;return true;
 }
 public void Stand(){if(!Seated)return;Seated=false;Bench=null;sim.player.position=StandPosition;sim.player.rotation=standRotation;sim.view.transform.localPosition=cameraHome;sim.view.transform.localRotation=cameraRotation;sim.player.GetComponent<CharacterController>().enabled=true;sim.ResetLook();}
}
