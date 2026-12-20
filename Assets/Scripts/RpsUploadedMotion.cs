using System;
using UnityEngine;
public class RpsUploadedMotion:ScriptableObject {
 [Serializable]public class Side {
 public Quaternion shoulder,foot;
 public Vector3 upper,lower,forward,across,thigh,shin;
 public Vector3[] digits=new Vector3[15];
 }
 [Serializable] public class Frame {
 public Vector3 hip;
 public Quaternion pelvis,chest,neck,head;
 public Side r=new Side(),l=new Side();
 }
 [Serializable] public class Gesture { public Frame[] frames;public AnimationCurve[] fingers=new AnimationCurve[15];public AnimationCurve lift=new AnimationCurve();}
 public Gesture[] gestures=new Gesture[3];
 public float Curl(int gesture,int digit,int segment,float time){return gestures[gesture].fingers[digit*3+Mathf.Clamp(segment,0,2)].Evaluate(time);}
 public float Lift(int gesture,float time)=>gestures[gesture].lift.Evaluate(time);
}
