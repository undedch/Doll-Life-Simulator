Shader "Hidden/DollLife/ReconstructedDepth" {
 Properties {_MainTex("Albedo",2D)="white"{} _Cutoff("Cutout",Float)=0}
 SubShader { Cull Off ZWrite On ZTest LEqual Pass {
 CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 sampler2D _MainTex;float4 _MainTex_ST;float _Cutoff;float4x4 _RecoveredShadowVP;
 struct Input {float4 vertex:POSITION;float2 uv:TEXCOORD0;};
 struct Output {float4 position:SV_POSITION;float2 uv:TEXCOORD0;float depth:TEXCOORD1;};
 Output vert(Input i){Output o;o.position=mul(_RecoveredShadowVP,mul(unity_ObjectToWorld,i.vertex));o.uv=i.uv*_MainTex_ST.xy+_MainTex_ST.zw;o.depth=o.position.z/o.position.w;return o;}
 float frag(Output i):SV_Target {clip(tex2D(_MainTex,i.uv).a-_Cutoff);return i.depth;}
 ENDCG
 } }
}
