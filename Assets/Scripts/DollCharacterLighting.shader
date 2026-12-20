

Shader "DollLife/Character Toon Lighting" {
 Properties {
 _BaseMap("Original base",2D)="white"{} _ShadeMap("Original shade",2D)="white"{}
 _BaseColor("Base tint",Color)=(1,1,1,1) _ShadeColor("Shade tint",Color)=(1,1,1,1)
 _ShadeThreshold("Shade threshold",Float)=.45 _ShadeSharpness("Shade sharpness",Float)=20
 _VirtualLightIndex("Virtual light",Float)=1 _Cutoff("Cutout",Float)=0 _Cull("Cull",Float)=2
 }
 SubShader {Tags {"RenderType"="Opaque"} Cull [_Cull] ZWrite On
 Pass {Tags {"LightMode"="ForwardBase"}
 CGPROGRAM
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 sampler2D _BaseMap,_ShadeMap;float4 _BaseMap_ST,_BaseColor,_ShadeColor;
 float4 _VirtualLightDir[4],_VirtualLightColor[4];float _ShadeThreshold,_ShadeSharpness,_VirtualLightIndex,_Cutoff;
 struct IO {float4 position:SV_POSITION;float2 uv:TEXCOORD0;float3 normal:TEXCOORD1;};
 IO vert(appdata_base v){IO o;o.position=UnityObjectToClipPos(v.vertex);o.uv=TRANSFORM_TEX(v.texcoord,_BaseMap);o.normal=UnityObjectToWorldNormal(v.normal);return o;}
 float4 frag(IO i):SV_Target {
  float4 base=tex2D(_BaseMap,i.uv)*_BaseColor;clip(base.a-_Cutoff);
  float3 shade=tex2D(_ShadeMap,i.uv).rgb*_ShadeColor.rgb;
  int index=clamp((int)_VirtualLightIndex,0,3);
  float ndl=dot(normalize(i.normal),normalize(_VirtualLightDir[index].xyz));
  float width=1/max(1,_ShadeSharpness);
  float lit=smoothstep(_ShadeThreshold-width,_ShadeThreshold+width,ndl);
  
  return float4(lerp(shade,base.rgb,lit)*_VirtualLightColor[index].rgb,base.a);
 }
 ENDCG
 }
 UsePass "Legacy Shaders/VertexLit/SHADOWCASTER"
 } }
