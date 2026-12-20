using System;
using System.Globalization;
using UnityEngine;
public sealed class CalendarHUD {
 GUIStyle micro,day;Font font;
 readonly Color cyan=new Color(.37f,.91f,.97f,.95f),white=new Color(.91f,.97f,1,.96f);
 void Styles(){if(font)return;font=Font.CreateDynamicFontFromOSFont(new[]{"Bahnschrift","Consolas","Segoe UI"},16);micro=new GUIStyle(GUI.skin.label){font=font,fontSize=10,alignment=TextAnchor.MiddleLeft};day=new GUIStyle(micro){fontSize=10,alignment=TextAnchor.MiddleCenter};}
 void Fill(float x,float y,float w,float h,Color c){Color old=GUI.color;GUI.color=c;GUI.DrawTexture(new Rect(x,y,w,h),Texture2D.whiteTexture);GUI.color=old;}
 void Line(Vector2 a,Vector2 b,Color c,float width=1){var matrix=GUI.matrix;GUI.matrix=matrix*Matrix4x4.TRS(a,Quaternion.Euler(0,0,Mathf.Atan2(b.y-a.y,b.x-a.x)*Mathf.Rad2Deg),Vector3.one);Fill(0,-width*.5f,(b-a).magnitude,width,c);GUI.matrix=matrix;}
 float Coordinate(char c)=>c=='5'?.5f:c=='2'?.2f:c-'0';
 void Digit(int number,float x,float y,float w,float h){
  string[] shapes={"00 10 11 01 00|01 10","02 50 51","00 10 15 05 01 11","00 10 11 01|05 15","00 05 15|10 11","10 00 05 15 11 01","10 00 01 11 15 05","00 10 01","00 10 11 01 00|05 15","11 10 00 05 15"};
  foreach(string stroke in shapes[number].Split('|')){Vector2 previous=Vector2.zero;bool first=true;foreach(string point in stroke.Split(' ')){Vector2 p=new Vector2(x+Coordinate(point[0])*w,y+Coordinate(point[1])*h);if(!first)Line(previous,p,white,Mathf.Max(1,h*.055f));previous=p;first=false;}}
 }
 float Tech(string text,float x,float y,float w,float h){float start=x;foreach(char c in text){if(c>='0'&&c<='9'){Digit(c-'0',x,y,w,h);x+=w+h*.22f;}else if(c==':'){Fill(x+2,y+h*.28f,2,2,white);Fill(x+2,y+h*.7f,2,2,white);x+=h*.32f;}else if(c=='.'){Fill(x,y+h-2,2,2,white);x+=h*.3f;}}return x-start;}
 public void Draw(DateTime time){
  Styles();Matrix4x4 matrix=GUI.matrix;float scale=1f;GUI.matrix=matrix*Matrix4x4.TRS(new Vector3(18*scale,22*scale,0),Quaternion.identity,new Vector3(scale,scale,1));
  var offset=TimeZoneInfo.Local.GetUtcOffset(time);string zone="UTC"+(offset<TimeSpan.Zero?"-":"+")+Math.Abs(offset.Hours)+(offset.Minutes==0?"":":"+Math.Abs(offset.Minutes).ToString("00"));
  Fill(-8,-8,246,174,new Color(.015f,.045f,.065f,.28f));Fill(0,1,3,6,cyan);micro.normal.textColor=white;GUI.Label(new Rect(8,-4,140,18),"LOCAL TIME",micro);micro.alignment=TextAnchor.MiddleRight;GUI.Label(new Rect(150,-4,80,18),zone,micro);micro.alignment=TextAnchor.MiddleLeft;Fill(0,17,230,1,cyan);Fill(222,-10,8,1,cyan);Fill(229,-10,1,8,cyan);
  Tech(time.ToString("HH:mm",CultureInfo.InvariantCulture),3,29,27,43);micro.normal.textColor=cyan;GUI.Label(new Rect(185,24,44,15),"SEC",micro);Tech(time.Second.ToString("00"),187,45,12,18);
  for(int tick=0;tick<=46;tick++){float height=tick%10==0?10:tick%5==0?6:3;Fill(tick*5,93-height,1,height,new Color(cyan.r,cyan.g,cyan.b,.7f));}Fill((float)(time.TimeOfDay.TotalMinutes%60)/60*230,79,2,15,white);micro.normal.textColor=new Color(.8f,.91f,.96f,.8f);for(int n=0;n<3;n++)GUI.Label(new Rect(n*83,93,50,14),((n+1)*100).ToString(),micro);Fill(0,110,230,1,new Color(cyan.r,cyan.g,cyan.b,.5f));
  Tech(time.ToString("yyyy.MM.dd",CultureInfo.InvariantCulture),0,120,13,17);int week=CultureInfo.InvariantCulture.Calendar.GetWeekOfYear(time,CalendarWeekRule.FirstFourDayWeek,DayOfWeek.Monday);GUI.Label(new Rect(190,119,45,21),"W"+week.ToString("00"),micro);
  string[] names={"SUN","MON","TUE","WED","THU","FRI","SAT"};for(int i=0;i<7;i++){bool selected=(int)time.DayOfWeek==i;float left=i*33;if(selected)Fill(left,147,31,17,cyan);day.normal.textColor=selected?new Color(.025f,.09f,.12f):i==0?new Color(.86f,.55f,.63f):new Color(.8f,.9f,.94f,.9f);GUI.Label(new Rect(left,147,31,17),names[i],day);}
  GUI.matrix=matrix;
 }
}

