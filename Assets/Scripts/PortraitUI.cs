using System;
using UnityEngine;
public static class PortraitUI {
 public static float Scale=>Mathf.Max(.25f,Mathf.Min(Screen.width/480f,Screen.height/854f));
 public const float MenuEnlargement=1.12f;public static float MenuScale=>Scale*MenuEnlargement;public static float MenuWidth=>Screen.width/MenuScale;public static float MenuHeight=>Screen.height/MenuScale;
 public static float Width=>Screen.width/Scale;public static float Height=>Screen.height/Scale;
 public sealed class Scope:IDisposable {readonly Matrix4x4 previous;public Scope(float enlargement=1){previous=GUI.matrix;float scale=Scale*enlargement;GUI.matrix=previous*Matrix4x4.Scale(new Vector3(scale,scale,1));}public void Dispose(){GUI.matrix=previous;}}
}
public class PortraitWindow:MonoBehaviour {
 int width,height,observedWidth,observedHeight;float changed;
 [RuntimeInitializeOnLoadMethod]static void Begin(){new GameObject("Portrait window").AddComponent<PortraitWindow>();}
 void Start(){width=observedWidth=Screen.width;height=observedHeight=Screen.height;}
 void Update(){if(Screen.fullScreen)return;if(Screen.width!=observedWidth||Screen.height!=observedHeight){observedWidth=Screen.width;observedHeight=Screen.height;changed=Time.unscaledTime;return;}if(Time.unscaledTime-changed<.25f||(width==observedWidth&&height==observedHeight))return;
  bool horizontal=Mathf.Abs(observedWidth-width)/(float)Mathf.Max(1,width)>=Mathf.Abs(observedHeight-height)/(float)Mathf.Max(1,height);int h=horizontal?Mathf.RoundToInt(observedWidth*16f/9):observedHeight;h=Mathf.Max(320,h);int w=Mathf.RoundToInt(h*9f/16);width=observedWidth=w;height=observedHeight=h;if(Screen.width!=w||Screen.height!=h)Screen.SetResolution(w,h,FullScreenMode.Windowed);
 }
}


