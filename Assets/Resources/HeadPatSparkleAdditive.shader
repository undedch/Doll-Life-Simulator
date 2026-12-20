Shader "DollLife/Head Pat Sparkle" {
 Properties {_MainTex("UI quad",2D)="white"{}}
 SubShader {Tags {"Queue"="Overlay"} Cull Off ZWrite Off ZTest Always Blend One One
 Pass {CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 sampler2D _MainTex;
 struct V {float4 vertex:POSITION;float2 uv:TEXCOORD0;float4 color:COLOR;};
 struct F {float4 pos:SV_POSITION;float2 uv:TEXCOORD0;float4 color:COLOR;};
 F vert(V v){F o;o.pos=UnityObjectToClipPos(v.vertex);o.uv=v.uv;o.color=v.color;return o;}
 float4 frag(F i):SV_Target{
float2 p=abs(i.uv*2-1);float vertical=pow(saturate(1-p.x),18)*pow(saturate(1-p.y),1.7);float horizontal=pow(saturate(1-p.y),18)*pow(saturate(1-p.x),1.7);
float glow=exp(-dot(p,p)*13)*.24;return float4(i.color.rgb*i.color.a*(vertical+horizontal+glow),0);
}
 ENDCG}
 }
}
