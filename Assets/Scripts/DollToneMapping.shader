Shader "Hidden/DollLife/SoftExposure" {
 Properties { _MainTex("Source",2D)="white"{} }
 SubShader { Cull Off ZWrite Off ZTest Always Pass {
 CGPROGRAM
 #pragma vertex vert_img
 #pragma fragment frag
 #include "UnityCG.cginc"
 sampler2D _MainTex;
 fixed4 frag(v2f_img i):SV_Target {float3 c=max(0,tex2D(_MainTex,i.uv).rgb)*1.12;float3 mapped=c*(1+c/9)/(1+c);return float4(saturate(mapped),1);}
 ENDCG
 } } }
