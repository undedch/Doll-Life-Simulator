using UnityEngine;
using UnityEngine.AI;

[DefaultExecutionOrder(-100)]
public class ParkNavigation : MonoBehaviour {
 public NavMeshData data;
 NavMeshDataInstance instance;
 void Awake(){if(data)instance=NavMesh.AddNavMeshData(data);}
 void OnDestroy(){if(instance.valid)instance.Remove();}
}
