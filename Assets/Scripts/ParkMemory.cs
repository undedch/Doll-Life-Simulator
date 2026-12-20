using System;
using UnityEngine;
using UnityEngine.AI;

[Serializable]
public class ParkMemory {
 public CompanionMode mode;
 public Vector3 position,seat;
 public float yaw,remaining;
 public bool seated,automatic,arrived;
 public string stop;
}

public partial class ParkActivities {
 bool initialized;
 internal void ResumeOnce(LifeSave state,int phase,bool restore){
  if(initialized||routine==null||!agent||!agent.enabled||!agent.isOnNavMesh)return;
  initialized=true;
  if(restore)RestoreActivity(state.companion,phase);
 }
 internal void Remember(LifeSave state){
  if(!initialized||!sim.handling||sim.handling.IsInMotion||(sim.rps&&sim.rps.Active))return;
  var pos=Seated?StandPosition:sim.doll.position;
  if(!sim.ValidPosition(pos)||(!Seated&&(!agent.enabled||!agent.isOnNavMesh)))return;
  var memory=new ParkMemory{mode=Mode,position=pos,yaw=sim.doll.eulerAngles.y,seated=Seated&&CurrentBench};
  if(memory.seated)memory.seat=CurrentBench.SeatPosition;
  if(Mode==CompanionMode.Routine)routine.Remember(memory);
  state.companion=memory;
 }
 internal void RestoreActivity(ParkMemory m,int phase){
  if(m==null||!Enum.IsDefined(typeof(CompanionMode),m.mode)||!sim.ValidPosition(m.position)||
     !float.IsFinite(m.yaw)||!NavMesh.SamplePosition(m.position,out var hit,1.25f,agent.areaMask))return;
  if(!agent.Warp(hit.position))return;
  routine.Cancel();agent.ResetPath();Mode=m.mode;pathTimer=0;
  sim.doll.rotation=Quaternion.Euler(0,m.yaw,0);
  agent.isStopped=Mode==CompanionMode.Wait;
  if(m.seated&&sim.ValidPosition(m.seat)){
   foreach(var b in benches){
    if(!b||!b.isActiveAndEnabled||Vector3.Distance(m.seat,b.SeatPosition)>.3f||
       Vector3.Distance(hit.position,b.SeatPosition)>5.5f)continue;
    previousMode=Mode;StandPosition=hit.position;CurrentBench=b;Seated=true;
    sim.handling.BeginSeat(b);
    if(m.automatic&&Mode==CompanionMode.Routine)routine.ResumeBench(m,b);
    return;
   }
  }
  if(Mode==CompanionMode.Routine)routine.ResumeStop(m,phase);
 }
}

internal sealed partial class ParkRoutine {
 internal void Remember(ParkMemory m){
  m.automatic=ownSeat;
  m.stop=active?Current.ToString():order[index%order.Length].ToString();
  m.arrived=active&&Arrived;
  m.remaining=Mathf.Max(0,limit-elapsed);
 }
 static float Remaining(ParkMemory m,float max)=>float.IsFinite(m.remaining)?Mathf.Clamp(m.remaining,1,max):max;
 internal void ResumeBench(ParkMemory m,ParkBench saved){
  bench=saved;Current=Stop.Bench;index=Array.IndexOf(order,Current)+1;
  active=Arrived=ownSeat=true;elapsed=0;limit=Remaining(m,91);
 }
 internal void ResumeStop(ParkMemory m,int phase){
  if(!Enum.TryParse(m.stop,out Stop stop)||Array.IndexOf(order,stop)<0)return;
  index=Array.IndexOf(order,stop);
  active=Plan(phase);
  if(!active||!m.arrived||stop==Stop.Bench||stop==Stop.Visit)return;
  agent.ResetPath();agent.isStopped=true;agent.updateRotation=false;
  Arrived=true;limit=Remaining(m,stop==Stop.Tower?25:stop==Stop.Blossoms?22:limit);
 }
}
