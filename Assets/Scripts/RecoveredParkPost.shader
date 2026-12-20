Shader "Hidden/DollLife/ReconstructedBloom" {
 Properties {_MainTex("Source",2D)="white"{} }
 SubShader {Cull Off ZWrite Off ZTest Always
 CGINCLUDE
 #include "UnityCG.cginc"
 sampler2D _MainTex,_BloomTex,_GrainTex;float4 _BloomParams,_BlurOffset,_FinishParams,_GrainTiling;
 float4 extract(v2f_img i):SV_Target {float3 c=min(max(0,tex2D(_MainTex,i.uv).rgb),_BloomParams.w);float brightness=max(c.r,max(c.g,c.b));float knee=max(.00001,_BloomParams.x*_BloomParams.y);float soft=clamp(brightness-_BloomParams.x+knee,0,2*knee);soft=soft*soft/(4*knee+.00001);return float4(c*(max(brightness-_BloomParams.x,soft)/max(brightness,.00001)),1);}
 float4 blur(v2f_img i):SV_Target {float2 d=_BlurOffset.xy;return tex2D(_MainTex,i.uv)*.375+(tex2D(_MainTex,i.uv-d)+tex2D(_MainTex,i.uv+d))*.25+(tex2D(_MainTex,i.uv-d*2)+tex2D(_MainTex,i.uv+d*2))*.0625;}
 float3 scene(float2 uv){return tex2D(_MainTex,uv).rgb+tex2D(_BloomTex,uv).rgb*_BloomParams.z;}
 
 float4 combine(v2f_img i):SV_Target {
  float2 d=i.uv-.5;float2 shift=d*dot(d,d)*_FinishParams.z;
  float3 c=float3(scene(i.uv-shift).r,scene(i.uv).g,scene(i.uv+shift).b)*_FinishParams.x;
  
  float day=saturate(1-_FinishParams.y/.6);
  float luma=dot(c,float3(.2126,.7152,.0722));
  float mids=smoothstep(.025,.16,luma)*(1-smoothstep(.44,.82,luma));
  c+=day*mids*float3(.002,.014,.034);
  float3 excess=max(0,c-.80);
  c-=day*(excess-excess/(1+excess*1.4));
  float2 edge=abs(i.uv-float2(.5,.55))*_FinishParams.y;c*=saturate(1-dot(edge,edge));
  float noise=(tex2D(_GrainTex,i.uv*_GrainTiling.xy+_GrainTiling.zw).a-.5)*2;
  float response=lerp(1,1-sqrt(max(0,dot(c,float3(.2126729,.7151522,.072175)))),.2);
  c+=c*noise*_FinishParams.w*response;
  return float4(max(0,c),1);
 }
 ENDCG
 Pass {CGPROGRAM
 #pragma vertex vert_img
 #pragma fragment extract
 ENDCG}
 Pass {CGPROGRAM
 #pragma vertex vert_img
 #pragma fragment blur
 ENDCG}
 Pass {CGPROGRAM
 #pragma vertex vert_img
 #pragma fragment combine
 ENDCG}
 } }
