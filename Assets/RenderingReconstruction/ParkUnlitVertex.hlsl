struct Input {float4 vertex:POSITION;float3 normal:NORMAL;float2 uv:TEXCOORD0;};
SPIRV_Cross_Input vert(Input input){SPIRV_Cross_Input o;o.gl_FragCoord=UnityObjectToClipPos(input.vertex);o.vs_TEXCOORD0=input.uv*_BaseMap_ST.xy+_BaseMap_ST.zw;o.vs_TEXCOORD2=mul(unity_ObjectToWorld,input.vertex).xyz;o.vs_TEXCOORD3=UnityObjectToWorldNormal(input.normal);return o;}
