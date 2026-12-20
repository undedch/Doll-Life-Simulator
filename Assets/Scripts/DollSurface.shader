Shader "DollLife/Soft Surface" {
 Properties { _MainTex("Original texture",2D)="white"{} _Color("Tint",Color)=(1,1,1,1) _NightTex("Original night texture",2D)="white"{} _NightColor("Night tint",Color)=(1,1,1,1) _NightBlend("Night mix",Range(0,1))=0 _Cutoff("Cutout",Range(0,1))=0 }
 SubShader { Tags { "RenderType"="Opaque" } Cull Off
 CGPROGRAM
 #pragma surface surf Lambert alphatest:_Cutoff addshadow fullforwardshadows
 #pragma target 3.0
 sampler2D _MainTex,_NightTex; fixed4 _Color,_NightColor;half _NightBlend;
 struct Input { float2 uv_MainTex;float2 uv_NightTex; };
 void surf(Input IN,inout SurfaceOutput o){fixed4 c=lerp(tex2D(_MainTex,IN.uv_MainTex)*_Color,tex2D(_NightTex,IN.uv_NightTex)*_NightColor,_NightBlend);o.Albedo=c.rgb;o.Alpha=c.a;}
 ENDCG
 } Fallback "Diffuse"
}
