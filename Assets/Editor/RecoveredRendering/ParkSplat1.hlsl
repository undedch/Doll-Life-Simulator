cbuffer UnityPerDraw
{
    float4 unity_ObjectToWorld[4] : packoffset(c0);
    float4 unity_WorldToObject[4] : packoffset(c4);
    float4 _31_m2 : packoffset(c8);
    float4 unity_WorldTransformParams : packoffset(c9);
    float4 unity_RenderingLayer : packoffset(c10);
    float4 _31_m5 : packoffset(c11);
    float4 _31_m6[2] : packoffset(c12);
    float4 _31_m7 : packoffset(c14);
    float4 unity_SpecCube0_HDR : packoffset(c15);
    float4 _31_m9 : packoffset(c16);
    float4 _31_m10 : packoffset(c17);
    float4 _31_m11 : packoffset(c18);
    float4 _31_m12 : packoffset(c19);
    float4 _31_m13 : packoffset(c20);
    float4 _31_m14 : packoffset(c21);
    float4 _31_m15 : packoffset(c22);
    float4 _31_m16 : packoffset(c23);
    float4 _31_m17 : packoffset(c24);
    float4 _31_m18 : packoffset(c25);
    float4 _31_m19 : packoffset(c26);
    float4 unity_SHAr : packoffset(c27);
    float4 unity_SHAg : packoffset(c28);
    float4 unity_SHAb : packoffset(c29);
    float4 unity_SHBr : packoffset(c30);
    float4 unity_SHBg : packoffset(c31);
    float4 unity_SHBb : packoffset(c32);
    float4 unity_SHC : packoffset(c33);
    float4 _31_m27 : packoffset(c34);
    float4 _31_m28 : packoffset(c35);
    float4 _31_m29[4] : packoffset(c36);
    float4 _31_m30[4] : packoffset(c40);
    float4 _31_m31 : packoffset(c44);
    float4 _31_m32 : packoffset(c45);
    float4 _31_m33 : packoffset(c46);
};

cbuffer UnityPerMaterial
{
    float _ToggleIgnoreLightColor : packoffset(c0);
    float4 _SplatMap0_ST : packoffset(c1);
    float4 _SplatMap1_ST : packoffset(c2);
    float4 _SplatMap2_ST : packoffset(c3);
    float4 _SplatMap3_ST : packoffset(c4);
    float4 _SplatColor0 : packoffset(c5);
    float4 _SplatColor1 : packoffset(c6);
    float4 _SplatColor2 : packoffset(c7);
    float4 _SplatColor3 : packoffset(c8);
    float _Saturation0 : packoffset(c9);
    float _Saturation1 : packoffset(c9.y);
    float _Saturation2 : packoffset(c9.z);
    float _Saturation3 : packoffset(c9.w);
    float4 _195_m13 : packoffset(c10);
    float4 _195_m14 : packoffset(c11);
    float4 _195_m15 : packoffset(c12);
    float4 _195_m16 : packoffset(c13);
    float4 _195_m17 : packoffset(c14);
    float4 _195_m18 : packoffset(c15);
    float4 _195_m19 : packoffset(c16);
    float4 _195_m20 : packoffset(c17);
    float _Smoothness0 : packoffset(c18);
    float _Smoothness1 : packoffset(c18.y);
    float _Smoothness2 : packoffset(c18.z);
    float _Smoothness3 : packoffset(c18.w);
    float _195_m25 : packoffset(c19);
    float _195_m26 : packoffset(c19.y);
    float _195_m27 : packoffset(c19.z);
    float _195_m28 : packoffset(c19.w);
    float _BumpScale0 : packoffset(c20);
    float _BumpScale1 : packoffset(c20.y);
    float _BumpScale2 : packoffset(c20.z);
    float _BumpScale3 : packoffset(c20.w);
    float _195_m33 : packoffset(c21);
    float _VirtualLightIndex : packoffset(c21.y);
    float _CustomShadow : packoffset(c21.z);
    float3 _CustomShadowColor : packoffset(c22);
    float3 _SpecDirAdj : packoffset(c23);
    float _195_m38 : packoffset(c23.w);
    float4 _195_m39 : packoffset(c24);
    float4 _195_m40 : packoffset(c25);
    float4 _195_m41 : packoffset(c26);
    float4 _195_m42 : packoffset(c27);
};

cbuffer VGlobals2360832583
{
    float4 unity_MatrixVP[4] : packoffset(c0);
    float3 _VirtualLightDir[4] : packoffset(c4);
};


static float4 gl_Position;
static float2 vs_TEXCOORD0;
static float2 _11;
static float4 _17;
static float3 vs_TEXCOORD1;
static float3 _80;
static float3 vs_TEXCOORD2;
static float4 _123;
static float4 vs_TEXCOORD3;
static float3 vs_TEXCOORD4;
static float vs_TEXCOORD5;
static float3 vs_TEXCOORD8;
static float4 vs_TEXCOORD10;
static float4 vs_TEXCOORD11;
static float4 vs_TEXCOORD12;

struct SPIRV_Cross_Input
{
    float4 _17 : TEXCOORD0;
    float3 _80 : TEXCOORD1;
    float4 _123 : TEXCOORD2;
    float2 _11 : TEXCOORD3;
};

struct SPIRV_Cross_Output
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD2 : TEXCOORD2;
    float4 vs_TEXCOORD3 : TEXCOORD3;
    nointerpolation float3 vs_TEXCOORD4 : TEXCOORD4;
    float4 vs_TEXCOORD11 : TEXCOORD5;
    float4 vs_TEXCOORD12 : TEXCOORD6;
    float vs_TEXCOORD5 : TEXCOORD7;
    float3 vs_TEXCOORD8 : TEXCOORD8;
    float4 vs_TEXCOORD10 : TEXCOORD9;
    float4 gl_Position : SV_Position;
};

static float4 _15;
static float4 _78;
static float _102;
static bool _172;
static float4 _192;
static float3 _204;
static float3 _217;
static int _241;
static float _256;

void vert_main()
{
    vs_TEXCOORD0 = _11;
    float3 _39 = _17.yyy * unity_ObjectToWorld[1].xyz;
    _15 = float4(_39.x, _39.y, _39.z, _15.w);
    float3 _50 = (unity_ObjectToWorld[0].xyz * _17.xxx) + _15.xyz;
    _15 = float4(_50.x, _50.y, _50.z, _15.w);
    float3 _62 = (unity_ObjectToWorld[2].xyz * _17.zzz) + _15.xyz;
    _15 = float4(_62.x, _62.y, _62.z, _15.w);
    float3 _71 = _15.xyz + unity_ObjectToWorld[3].xyz;
    _15 = float4(_71.x, _71.y, _71.z, _15.w);
    vs_TEXCOORD1 = _15.xyz;
    _78.x = dot(_80, unity_WorldToObject[0].xyz);
    _78.y = dot(_80, unity_WorldToObject[1].xyz);
    _78.z = dot(_80, unity_WorldToObject[2].xyz);
    _102 = dot(_78.xyz, _78.xyz);
    _102 = max(_102, 1.1754943508222875079687365372222e-38f);
    _102 = rsqrt(_102);
    float3 _117 = _102.xxx * _78.xyz;
    _78 = float4(_117.x, _117.y, _117.z, _78.w);
    vs_TEXCOORD2 = _78.xyz;
    float3 _129 = _123.yyy * unity_ObjectToWorld[1].xyz;
    _78 = float4(_129.x, _129.y, _129.z, _78.w);
    float3 _140 = (unity_ObjectToWorld[0].xyz * _123.xxx) + _78.xyz;
    _78 = float4(_140.x, _140.y, _140.z, _78.w);
    float3 _151 = (unity_ObjectToWorld[2].xyz * _123.zzz) + _78.xyz;
    _78 = float4(_151.x, _151.y, _151.z, _78.w);
    _102 = dot(_78.xyz, _78.xyz);
    _102 = max(_102, 1.1754943508222875079687365372222e-38f);
    _102 = rsqrt(_102);
    float3 _167 = _102.xxx * _78.xyz;
    _78 = float4(_167.x, _167.y, _167.z, _78.w);
    _172 = unity_WorldTransformParams.w >= 0.0f;
    _102 = _172 ? 1.0f : (-1.0f);
    _78.w = _102 * _123.w;
    vs_TEXCOORD3 = _78;
    _192 = _SpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
    _204 = _192.zzw + _192.xyy;
    _204 = (_SpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _204;
    _217 = _204.yyy * unity_ObjectToWorld[1].xyz;
    _217 = (unity_ObjectToWorld[0].xyz * _204.xxx) + _217;
    _217 = (unity_ObjectToWorld[2].xyz * _204.zzz) + _217;
    _241 = int(_VirtualLightIndex);
    _204 = _217 + _VirtualLightDir[_241];
    _256 = dot(_204, _204);
    _256 = max(_256, 6.103515625e-05f);
    _256 = rsqrt(_256);
    vs_TEXCOORD4 = _256.xxx * _204;
    vs_TEXCOORD5 = 0.0f;
    vs_TEXCOORD8 = 0.0f.xxx;
    vs_TEXCOORD10 = 0.0f.xxxx;
    float2 _285 = (_11 * _SplatMap0_ST.xy) + _SplatMap0_ST.zw;
    vs_TEXCOORD11 = float4(_285.x, _285.y, vs_TEXCOORD11.z, vs_TEXCOORD11.w);
    float2 _296 = (_11 * _SplatMap1_ST.xy) + _SplatMap1_ST.zw;
    vs_TEXCOORD11 = float4(vs_TEXCOORD11.x, vs_TEXCOORD11.y, _296.x, _296.y);
    float2 _308 = (_11 * _SplatMap2_ST.xy) + _SplatMap2_ST.zw;
    vs_TEXCOORD12 = float4(_308.x, _308.y, vs_TEXCOORD12.z, vs_TEXCOORD12.w);
    float2 _320 = (_11 * _SplatMap3_ST.xy) + _SplatMap3_ST.zw;
    vs_TEXCOORD12 = float4(vs_TEXCOORD12.x, vs_TEXCOORD12.y, _320.x, _320.y);
    _78 = _15.yyyy * unity_MatrixVP[1];
    _78 = (unity_MatrixVP[0] * _15.xxxx) + _78;
    _15 = (unity_MatrixVP[2] * _15.zzzz) + _78;
    gl_Position = _15 + unity_MatrixVP[3];
    
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    _11 = stage_input._11;
    _17 = stage_input._17;
    _80 = stage_input._80;
    _123 = stage_input._123;
    vert_main();
    SPIRV_Cross_Output stage_output;
    stage_output.gl_Position = gl_Position;
    stage_output.vs_TEXCOORD0 = vs_TEXCOORD0;
    stage_output.vs_TEXCOORD1 = vs_TEXCOORD1;
    stage_output.vs_TEXCOORD2 = vs_TEXCOORD2;
    stage_output.vs_TEXCOORD3 = vs_TEXCOORD3;
    stage_output.vs_TEXCOORD4 = vs_TEXCOORD4;
    stage_output.vs_TEXCOORD5 = vs_TEXCOORD5;
    stage_output.vs_TEXCOORD8 = vs_TEXCOORD8;
    stage_output.vs_TEXCOORD10 = vs_TEXCOORD10;
    stage_output.vs_TEXCOORD11 = vs_TEXCOORD11;
    stage_output.vs_TEXCOORD12 = vs_TEXCOORD12;
    return stage_output;
}
