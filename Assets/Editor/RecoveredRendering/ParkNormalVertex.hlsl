
struct Input { float4 vertex : POSITION; float3 normal : NORMAL; float2 uv : TEXCOORD0; float4 tangent:TANGENT; };
SPIRV_Cross_Input vert(Input input) { SPIRV_Cross_Input o; float4 world=mul(unity_ObjectToWorld,input.vertex);o.gl_FragCoord=UnityObjectToClipPos(input.vertex); o.vs_TEXCOORD0=input.uv*_BaseMap_ST.xy+_BaseMap_ST.zw; o.vs_TEXCOORD1=world.xyz; o.vs_TEXCOORD2=UnityObjectToWorldNormal(input.normal); o.vs_TEXCOORD3=float4(normalize(UnityObjectToWorldDir(input.tangent.xyz)),input.tangent.w*unity_WorldTransformParams.w); return o; }
