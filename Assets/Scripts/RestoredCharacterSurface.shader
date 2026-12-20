

Shader "DollLife/Restored Character Surface" {
 Properties {_MainTex("Original texture",2D)="white"{} _Color("Tint",Color)=(1,1,1,1) _Cutoff("Cutout",Range(0,1))=0}
 SubShader {Tags {"RenderType"="Opaque"} Cull Off
 CGPROGRAM
 #pragma surface surf Lambert alphatest:_Cutoff addshadow fullforwardshadows finalcolor:CharacterResponse
 #pragma target 3.0
 sampler2D _MainTex;fixed4 _Color;
 struct Input {float2 uv_MainTex;};
 void surf(Input i,inout SurfaceOutput o){fixed4 c=tex2D(_MainTex,i.uv_MainTex)*_Color;o.Albedo=c.rgb;o.Alpha=c.a;}
 void CharacterResponse(Input i,SurfaceOutput o,inout fixed4 color){
  float3 c=max(0,color.rgb)*1.12;
  color.rgb=c*(1+c/9)/(1+c);
 }
 ENDCG
 } Fallback "Diffuse"
}
