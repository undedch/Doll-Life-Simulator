Shader "DollLife/Original Park Particles" {
 Properties {_MainTex("Original particle",2D)="white"{} _MaskTex("Original mask",2D)="white"{} _Color("Original tint",Color)=(1,1,1,1) _Glow("Additive glow",Float)=0}
 SubShader {Tags {"Queue"="Transparent" "RenderType"="Transparent"} Cull Off ZWrite Off Blend One OneMinusSrcAlpha
 Pass {CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 sampler2D _MainTex,_MaskTex;float4 _Color;float _Glow;
 struct I {float4 vertex:POSITION;float2 uv:TEXCOORD0;float4 color:COLOR;};
 struct O {float4 pos:SV_POSITION;float2 uv:TEXCOORD0;float4 color:COLOR;};
 O vert(I i){O o;o.pos=UnityObjectToClipPos(i.vertex);o.uv=i.uv;o.color=i.color*_Color;return o;}
 float4 frag(O i):SV_Target{float4 c=tex2D(_MainTex,i.uv)*i.color;c.a*=tex2D(_MaskTex,i.uv).r;return float4(c.rgb*c.a,c.a*(1-saturate(_Glow)));}
 ENDCG}
 } }

