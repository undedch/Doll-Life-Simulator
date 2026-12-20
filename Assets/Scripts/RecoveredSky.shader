
Shader "DollLife/Reconstructed Three Color Sky" {
 Properties {
 [HDR]_TopColor("Top",Color)=(.1,.3,.8,1)
 [HDR]_MiddleColor("Middle",Color)=(.5,.7,.9,1)
 [HDR]_BottomColor("Bottom",Color)=(.9,.6,.4,1)
 _TopPosition("Top start",Float)=.7 _BottomPosition("Bottom end",Float)=.3
 _Smoothness("Smoothness",Float)=.1 _Exposure("Exposure",Float)=1
 }
 SubShader {Tags {"Queue"="Background" "RenderType"="Background" "PreviewType"="Skybox"} Cull Off ZWrite Off
 Pass {
 CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 float4 _TopColor,_MiddleColor,_BottomColor;float _TopPosition,_BottomPosition,_Smoothness,_Exposure;
 struct IO {float4 position:SV_POSITION;float3 direction:TEXCOORD0;};
 IO vert(float4 v:POSITION){IO o;o.position=UnityObjectToClipPos(v);o.direction=v.xyz;return o;}
 float4 frag(IO i):SV_Target {float h=normalize(i.direction).y*.5+.5;float bottom=smoothstep(_BottomPosition-_Smoothness,_BottomPosition+_Smoothness,h);float top=smoothstep(_TopPosition-_Smoothness,_TopPosition+_Smoothness,h);return lerp(lerp(_BottomColor,_MiddleColor,bottom),_TopColor,top)*_Exposure;}
 ENDCG
 } } }
