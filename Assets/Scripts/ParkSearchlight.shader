Shader "DollLife/Park Searchlight" {
 Properties {_MainTex("Recovered beam texture",2D)="white"{} _Color("Tint",Color)=(.65,.75,1,.5) _Strength("Beam strength",Float)=.35}
 SubShader {Tags {"Queue"="Transparent" "RenderType"="Transparent"} Cull Off ZWrite Off Blend One One
 Pass {CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 sampler2D _MainTex;float4 _Color;float _Strength;
 struct I {float4 vertex:POSITION;float2 uv:TEXCOORD0;float4 color:COLOR;};struct O {float4 pos:SV_POSITION;float2 uv:TEXCOORD0;float4 color:COLOR;};
 O vert(I i){O o;o.pos=UnityObjectToClipPos(i.vertex);o.uv=i.uv;o.color=i.color*_Color;return o;}
 float4 frag(O i):SV_Target{float4 t=tex2D(_MainTex,i.uv);float along=saturate(1-i.uv.x);float width=lerp(.025,.5,along);float transverse=(i.uv.y-.5)/width;float edge=pow(saturate(1-transverse*transverse),2);float fade=smoothstep(0,.08,along)*(1-smoothstep(.55,1,along));return float4(i.color.rgb*i.color.a*edge*fade*lerp(.8,1,t.r)*_Strength,0);} ENDCG}
 }}

