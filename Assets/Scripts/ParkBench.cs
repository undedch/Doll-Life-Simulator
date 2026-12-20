using UnityEngine;

public class ParkBench : MonoBehaviour {
 public Vector3 seatLocal;
 public Vector3 facingLocal=Vector3.forward;
 public Vector3 SeatPosition=>transform.TransformPoint(seatLocal);


 public bool Backless {get{var mesh=GetComponent<MeshFilter>();return mesh&&mesh.sharedMesh&&mesh.sharedMesh.name.Contains("Bench_01");}}
 public Vector3 Facing {get{Vector3 f=transform.TransformDirection(Backless?-facingLocal:facingLocal);f.y=0;return f.normalized;}}
}
