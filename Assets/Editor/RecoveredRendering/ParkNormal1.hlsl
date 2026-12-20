cbuffer UnityPerMaterial
{
    float _ToggleIgnoreLightColor : packoffset(c0);
    float _VirtualLightIndex : packoffset(c0.y);
    float _EnvLightStrength : packoffset(c0.z);
    float4 _BaseMap_ST : packoffset(c1);
    float4 _17_m4 : packoffset(c2);
    float4 _17_m5 : packoffset(c3);
    float4 _17_m6 : packoffset(c4);
    float4 _BaseColor : packoffset(c5);
    float _Saturation : packoffset(c6);
    float4 _17_m9 : packoffset(c7);
    float4 _17_m10 : packoffset(c8);
    float _17_m11 : packoffset(c9);
    float _17_m12 : packoffset(c9.y);
    float _Smoothness : packoffset(c9.z);
    float _17_m14 : packoffset(c9.w);
    float _BumpScale : packoffset(c10);
    float _17_m16 : packoffset(c10.y);
    float _17_m17 : packoffset(c10.z);
    float _17_m18 : packoffset(c10.w);
    float _17_m19 : packoffset(c11);
    float _17_m20 : packoffset(c11.y);
    float _17_m21 : packoffset(c11.z);
    float _Surface : packoffset(c11.w);
    float _ShadeThreshold : packoffset(c12);
    float _ShadeSharpness : packoffset(c12.y);
    float3 _ShadeColor : packoffset(c13);
    float _ToggleReceiveShadowGMask : packoffset(c13.w);
    float _ToggleSpecular : packoffset(c14);
    float3 _SpecTintColor : packoffset(c15);
    float3 _SpecDirAdj : packoffset(c16);
    float _SpecExp : packoffset(c16.w);
    float _SpecThreshold : packoffset(c17);
    float _SpecSharpness : packoffset(c17.y);
    float _SpecStrength : packoffset(c17.z);
    float _ToggleInvSpecular : packoffset(c17.w);
    float3 _InvSpecDirAdj : packoffset(c18);
    float _InvSpecExp : packoffset(c18.w);
    float _InvSpecThreshold : packoffset(c19);
    float _InvSpecSharpness : packoffset(c19.y);
    float3 _InvSpecColor : packoffset(c20);
    float _InvSpecStrength : packoffset(c20.w);
    float _AdditionalLightThreshold : packoffset(c21);
    float _AdditionalLightSharpness : packoffset(c21.y);
    float _AdditionalLightStrength : packoffset(c21.z);
    float _17_m44 : packoffset(c21.w);
    float _17_m45 : packoffset(c22);
    float _17_m46 : packoffset(c22.y);
    float _17_m47 : packoffset(c22.z);
    float _DirectionalFresnel : packoffset(c22.w);
    float _FresnelThreshold : packoffset(c23);
    float _FresnelSmooth : packoffset(c23.y);
    float _FresnelIntensity : packoffset(c23.z);
    float _ReflProbeIntensity : packoffset(c23.w);
    float _MetalReflProbeIntensity : packoffset(c24);
    float _CustomShadow : packoffset(c24.y);
    float _CustomShadowBlendWeight : packoffset(c24.z);
    float3 _CustomShadowColor : packoffset(c25);
    float _17_m57 : packoffset(c25.w);
    float4 _17_m58 : packoffset(c26);
    float4 _17_m59 : packoffset(c27);
    float4 _17_m60 : packoffset(c28);
    float4 _17_m61 : packoffset(c29);
};

cbuffer UnityPerDraw
{
    float4 unity_ObjectToWorld[4] : packoffset(c0);
    float4 unity_WorldToObject[4] : packoffset(c4);
    float4 _45_m2 : packoffset(c8);
    float4 unity_WorldTransformParams : packoffset(c9);
    float4 unity_RenderingLayer : packoffset(c10);
    float4 _45_m5 : packoffset(c11);
    float4 _45_m6[2] : packoffset(c12);
    float4 _45_m7 : packoffset(c14);
    float4 unity_SpecCube0_HDR : packoffset(c15);
    float4 _45_m9 : packoffset(c16);
    float4 _45_m10 : packoffset(c17);
    float4 _45_m11 : packoffset(c18);
    float4 _45_m12 : packoffset(c19);
    float4 _45_m13 : packoffset(c20);
    float4 _45_m14 : packoffset(c21);
    float4 _45_m15 : packoffset(c22);
    float4 _45_m16 : packoffset(c23);
    float4 _45_m17 : packoffset(c24);
    float4 _45_m18 : packoffset(c25);
    float4 _45_m19 : packoffset(c26);
    float4 unity_SHAr : packoffset(c27);
    float4 unity_SHAg : packoffset(c28);
    float4 unity_SHAb : packoffset(c29);
    float4 unity_SHBr : packoffset(c30);
    float4 unity_SHBg : packoffset(c31);
    float4 unity_SHBb : packoffset(c32);
    float4 unity_SHC : packoffset(c33);
    float4 _45_m27 : packoffset(c34);
    float4 _45_m28 : packoffset(c35);
    float4 _45_m29[4] : packoffset(c36);
    float4 _45_m30[4] : packoffset(c40);
    float4 _45_m31 : packoffset(c44);
    float4 _45_m32 : packoffset(c45);
    float4 _45_m33 : packoffset(c46);
};

cbuffer VGlobals3795990476
{
    float4 unity_MatrixVP[4] : packoffset(c0);
};


static float4 gl_Position;
static float2 vs_TEXCOORD0;
static float2 _11;
static float4 _32;
static float3 vs_TEXCOORD1;
static float3 _91;
static float3 vs_TEXCOORD2;
static float4 _134;
static float4 vs_TEXCOORD3;
static float vs_TEXCOORD5;
static float3 vs_TEXCOORD8;
static float4 vs_TEXCOORD10;
static float3 vs_TEXCOORD11;

struct SPIRV_Cross_Input
{
    float4 _32 : POSITION;
    float3 _91 : NORMAL;
    float4 _134 : TEXCOORD2;
    float2 _11 : TEXCOORD3;
};

struct SPIRV_Cross_Output
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD2 : TEXCOORD2;
    float4 vs_TEXCOORD3 : TEXCOORD3;
    float vs_TEXCOORD5 : TEXCOORD4;
    float3 vs_TEXCOORD8 : TEXCOORD5;
    float4 vs_TEXCOORD10 : TEXCOORD6;
    float3 vs_TEXCOORD11 : TEXCOORD7;
    float4 gl_Position : SV_Position;
};

static float4 _30;
static float4 _89;
static float _113;
static bool _183;

void vert_main()
{
    vs_TEXCOORD0 = (_11 * _BaseMap_ST.xy) + _BaseMap_ST.zw;
    float3 _51 = _32.yyy * unity_ObjectToWorld[1].xyz;
    _30 = float4(_51.x, _51.y, _51.z, _30.w);
    float3 _62 = (unity_ObjectToWorld[0].xyz * _32.xxx) + _30.xyz;
    _30 = float4(_62.x, _62.y, _62.z, _30.w);
    float3 _74 = (unity_ObjectToWorld[2].xyz * _32.zzz) + _30.xyz;
    _30 = float4(_74.x, _74.y, _74.z, _30.w);
    float3 _82 = _30.xyz + unity_ObjectToWorld[3].xyz;
    _30 = float4(_82.x, _82.y, _82.z, _30.w);
    vs_TEXCOORD1 = _30.xyz;
    _89.x = dot(_91, unity_WorldToObject[0].xyz);
    _89.y = dot(_91, unity_WorldToObject[1].xyz);
    _89.z = dot(_91, unity_WorldToObject[2].xyz);
    _113 = dot(_89.xyz, _89.xyz);
    _113 = max(_113, 1.1754943508222875079687365372222e-38f);
    _113 = rsqrt(_113);
    float3 _128 = _113.xxx * _89.xyz;
    _89 = float4(_128.x, _128.y, _128.z, _89.w);
    vs_TEXCOORD2 = _89.xyz;
    float3 _140 = _134.yyy * unity_ObjectToWorld[1].xyz;
    _89 = float4(_140.x, _140.y, _140.z, _89.w);
    float3 _151 = (unity_ObjectToWorld[0].xyz * _134.xxx) + _89.xyz;
    _89 = float4(_151.x, _151.y, _151.z, _89.w);
    float3 _162 = (unity_ObjectToWorld[2].xyz * _134.zzz) + _89.xyz;
    _89 = float4(_162.x, _162.y, _162.z, _89.w);
    _113 = dot(_89.xyz, _89.xyz);
    _113 = max(_113, 1.1754943508222875079687365372222e-38f);
    _113 = rsqrt(_113);
    float3 _178 = _113.xxx * _89.xyz;
    _89 = float4(_178.x, _178.y, _178.z, _89.w);
    _183 = unity_WorldTransformParams.w >= 0.0f;
    _113 = _183 ? 1.0f : (-1.0f);
    _89.w = _113 * _134.w;
    vs_TEXCOORD3 = _89;
    vs_TEXCOORD5 = 0.0f;
    vs_TEXCOORD8 = 0.0f.xxx;
    vs_TEXCOORD10 = 0.0f.xxxx;
    vs_TEXCOORD11 = 0.0f.xxx;
    _89 = _30.yyyy * unity_MatrixVP[1];
    _89 = (unity_MatrixVP[0] * _30.xxxx) + _89;
    _30 = (unity_MatrixVP[2] * _30.zzzz) + _89;
    gl_Position = _30 + unity_MatrixVP[3];
    
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    _11 = stage_input._11;
    _32 = stage_input._32;
    _91 = stage_input._91;
    _134 = stage_input._134;
    vert_main();
    SPIRV_Cross_Output stage_output;
    stage_output.gl_Position = gl_Position;
    stage_output.vs_TEXCOORD0 = vs_TEXCOORD0;
    stage_output.vs_TEXCOORD1 = vs_TEXCOORD1;
    stage_output.vs_TEXCOORD2 = vs_TEXCOORD2;
    stage_output.vs_TEXCOORD3 = vs_TEXCOORD3;
    stage_output.vs_TEXCOORD5 = vs_TEXCOORD5;
    stage_output.vs_TEXCOORD8 = vs_TEXCOORD8;
    stage_output.vs_TEXCOORD10 = vs_TEXCOORD10;
    stage_output.vs_TEXCOORD11 = vs_TEXCOORD11;
    return stage_output;
}
