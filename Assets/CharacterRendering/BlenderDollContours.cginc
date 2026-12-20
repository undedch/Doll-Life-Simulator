#ifndef DOLL_BLENDER_CONTOURS
#define DOLL_BLENDER_CONTOURS
#include "UnityCG.cginc"
sampler2D _BaseMap;float _AlphaTest,_Cutoff,_DollContourStrength;float4 _DollContourColor;
struct InkOutput {float4 position:SV_POSITION;float3 normal:TEXCOORD0;float3 view:TEXCOORD1;float2 uv:TEXCOORD2;};
InkOutput inkVertex(appdata_base v){InkOutput o;o.position=UnityObjectToClipPos(v.vertex);o.normal=UnityObjectToWorldNormal(v.normal);o.view=_WorldSpaceCameraPos-mul(unity_ObjectToWorld,v.vertex).xyz;o.uv=v.texcoord;return o;}
float4 inkFragment(InkOutput i):SV_Target{if(_AlphaTest>.5)clip(tex2D(_BaseMap,i.uv).a-_Cutoff);float facing=abs(dot(normalize(i.normal),normalize(i.view)));float edge=saturate((.17-facing)*10);return float4(_DollContourColor.rgb,edge*_DollContourStrength);}
#endif
