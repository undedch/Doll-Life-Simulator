cbuffer UnityPerDraw
{
    float4 unity_ObjectToWorld[4] : packoffset(c0);
    float4 unity_WorldToObject[4] : packoffset(c4);
    float4 _31_m2 : packoffset(c8);
    float4 _31_m3 : packoffset(c9);
    float4 unity_RenderingLayer : packoffset(c10);
    float4 _31_m5 : packoffset(c11);
    float4 _31_m6[2] : packoffset(c12);
    float4 _31_m7 : packoffset(c14);
    float4 _31_m8 : packoffset(c15);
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

cbuffer VGlobals3346165257
{
    float3 _WorldSpaceCameraPos : packoffset(c0);
    float4 unity_OrthoParams : packoffset(c1);
    float4 unity_MatrixV[4] : packoffset(c2);
    float4 unity_MatrixVP[4] : packoffset(c6);
    float3 _VirtualLightDir[4] : packoffset(c10);
};

cbuffer UnityPerMaterial
{
    float _ToggleIgnoreLightColor : packoffset(c0);
    float _VirtualLightIndex : packoffset(c0.y);
    float4 _190_m2 : packoffset(c1);
    float4 _BaseColor : packoffset(c2);
    float4 _BackFaceColor : packoffset(c3);
    float _EnvLightStrength : packoffset(c4);
    float _ShadeThreshold : packoffset(c4.y);
    float _ShadeSharpness : packoffset(c4.z);
    float3 _ShadeColor : packoffset(c5);
    float _190_m9 : packoffset(c5.w);
    float _190_m10 : packoffset(c6);
    float _190_m11 : packoffset(c6.y);
    float _NormalUnmap : packoffset(c6.z);
    float3 _NormalUnmapCenterOffset : packoffset(c7);
    float _SDFBrightnessOffset : packoffset(c7.w);
    float _SDFFeather : packoffset(c8);
    float _SDFViewDirAmount : packoffset(c8.y);
    float _SDFPitch : packoffset(c8.z);
    float _SDFBackLightLimit : packoffset(c8.w);
    float _RimLitThreshold : packoffset(c9);
    float3 _RimLitColor : packoffset(c10);
    float _RimLitStrength : packoffset(c10.w);
    float _RimShadeThreshold : packoffset(c11);
    float3 _RimShadeColor : packoffset(c12);
    float _RimShadeStrength : packoffset(c12.w);
    float _ToggleIgnoreNormalUnmapInRim : packoffset(c13);
    float _RimBlendSharpness : packoffset(c13.y);
    float _RimWidth : packoffset(c13.z);
    float _RimEdgeSoftness : packoffset(c13.w);
    float _RimIntensity : packoffset(c14);
    float _ToggleIgnoreMainLightInRim : packoffset(c14.y);
    float _ModelScale : packoffset(c14.z);
    float _ToggleSpecular : packoffset(c14.w);
    float3 _SpecDirAdj : packoffset(c15);
    float _SpecExp : packoffset(c15.w);
    float _SpecThreshold : packoffset(c16);
    float _SpecSharpness : packoffset(c16.y);
    float3 _SpecColor : packoffset(c17);
    float _SpecStrength : packoffset(c17.w);
    float _ToggleIgnoreSpecularInShadow : packoffset(c18);
    float _ToggleInvSpecular : packoffset(c18.y);
    float _InvSpecExp : packoffset(c18.z);
    float _InvSpecThreshold : packoffset(c18.w);
    float _InvSpecSharpness : packoffset(c19);
    float3 _InvSpecColor : packoffset(c20);
    float _InvSpecStrength : packoffset(c20.w);
    float _UseEmissionScreenUV : packoffset(c21);
    float _UseEmissionMapAlpha : packoffset(c21.y);
    float _EmissionBlendType : packoffset(c21.z);
    float4 _EmissionMap_ST : packoffset(c22);
    float3 _EmissionColor : packoffset(c23);
    float _EmissionStrength : packoffset(c23.w);
    float _AdditionalLightIntensity : packoffset(c24);
    float _190_m53 : packoffset(c24.y);
    float _190_m54 : packoffset(c24.z);
    float _AdditionalLightStrength : packoffset(c24.w);
    float _AdditionalLightApplyToSpec : packoffset(c25);
    float _AdditionalLightSpecSpread : packoffset(c25.y);
    float _AdditionalLightSumLimit : packoffset(c25.z);
    float _AdditionalRimLightThreshold : packoffset(c25.w);
    float _AdditionalRimLightMultply : packoffset(c26);
    float _ToggleAdditionalLightCurve : packoffset(c26.y);
    float _190_m62 : packoffset(c26.z);
    float _190_m63 : packoffset(c26.w);
    float _190_m64 : packoffset(c27);
    float _190_m65 : packoffset(c27.y);
    float _190_m66 : packoffset(c27.z);
    float4 _190_m67 : packoffset(c28);
    float4 _190_m68 : packoffset(c29);
    float _190_m69 : packoffset(c30);
    float3 _190_m70 : packoffset(c31);
    float3 _190_m71 : packoffset(c32);
    float _190_m72 : packoffset(c32.w);
    float _190_m73 : packoffset(c33);
    float _190_m74 : packoffset(c33.y);
    float _190_m75 : packoffset(c33.z);
    float _190_m76 : packoffset(c33.w);
    float _190_m77 : packoffset(c34);
    float4 _190_m78 : packoffset(c35);
    float4 _190_m79 : packoffset(c36);
    float4 _190_m80 : packoffset(c37);
    float4 _ExCheekColor : packoffset(c38);
    float _ExCheekIntensity : packoffset(c39);
    float4 _ExShyColor : packoffset(c40);
    float _ExShyIntensity : packoffset(c41);
    float4 _ExShadowColor : packoffset(c42);
    float _ExShadowIntensity : packoffset(c43);
    float4 _HeadBoneForward : packoffset(c44);
    float4 _HeadBoneUp : packoffset(c45);
    float4 _HeadBoneRight : packoffset(c46);
    float _190_m90 : packoffset(c47);
    float _190_m91 : packoffset(c47.y);
    float _OuterGlowStrength : packoffset(c47.z);
    float _OuterGlowSourceGroupId : packoffset(c47.w);
};


static float4 gl_Position;
static float2 vs_TEXCOORD0;
static float2 _11;
static float3 _18;
static float3 vs_TEXCOORD1;
static float4 vs_TEXCOORD2;
static float3 _83;
static float3 vs_TEXCOORD3;
static float3 vs_TEXCOORD4;
static float3 vs_TEXCOORD6;
static float4 vs_TEXCOORD8;
static float3 vs_TEXCOORD10;
static float4 vs_TEXCOORD11;
static float3 vs_TEXCOORD12;

struct SPIRV_Cross_Input
{
    float3 _18 : TEXCOORD0;
    float3 _83 : TEXCOORD1;
    float2 _11 : TEXCOORD0;
};

struct SPIRV_Cross_Output
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD3 : TEXCOORD2;
    float3 vs_TEXCOORD4 : TEXCOORD3;
    float3 vs_TEXCOORD6 : TEXCOORD4;
    float3 vs_TEXCOORD10 : TEXCOORD5;
    float4 vs_TEXCOORD11 : TEXCOORD6;
    float3 vs_TEXCOORD12 : TEXCOORD7;
    float4 vs_TEXCOORD2 : TEXCOORD8;
    float4 vs_TEXCOORD8 : TEXCOORD9;
    float4 gl_Position : SV_Position;
};

static float4 _15;
static float4 _82;
static float _105;
static bool _143;
static float3 _150;
static float4 _187;
static float3 _198;
static float3 _212;
static int _236;
static float _246;
static float _407;
static bool _414;

void vert_main()
{
    vs_TEXCOORD0 = _11;
    float3 _39 = _18.yyy * unity_ObjectToWorld[1].xyz;
    _15 = float4(_39.x, _39.y, _39.z, _15.w);
    float3 _50 = (unity_ObjectToWorld[0].xyz * _18.xxx) + _15.xyz;
    _15 = float4(_50.x, _50.y, _50.z, _15.w);
    float3 _62 = (unity_ObjectToWorld[2].xyz * _18.zzz) + _15.xyz;
    _15 = float4(_62.x, _62.y, _62.z, _15.w);
    float3 _71 = _15.xyz + unity_ObjectToWorld[3].xyz;
    _15 = float4(_71.x, _71.y, _71.z, _15.w);
    vs_TEXCOORD1 = _15.xyz;
    vs_TEXCOORD2 = 0.0f.xxxx;
    _82.x = dot(_83, unity_WorldToObject[0].xyz);
    _82.y = dot(_83, unity_WorldToObject[1].xyz);
    _82.z = dot(_83, unity_WorldToObject[2].xyz);
    _105 = dot(_82.xyz, _82.xyz);
    _105 = max(_105, 1.1754943508222875079687365372222e-38f);
    _105 = rsqrt(_105);
    float3 _120 = _105.xxx * _82.xyz;
    _82 = float4(_120.x, _120.y, _120.z, _82.w);
    vs_TEXCOORD3 = _82.xyz;
    float3 _138 = (-_15.xyz) + _WorldSpaceCameraPos;
    _82 = float4(_138.x, _138.y, _138.z, _82.w);
    _143 = unity_OrthoParams.w == 0.0f;
    float _153;
    if (_143)
    {
        _153 = _82.x;
    }
    else
    {
        _153 = unity_MatrixV[0].z;
    }
    _150.x = _153;
    float _164;
    if (_143)
    {
        _164 = _82.y;
    }
    else
    {
        _164 = unity_MatrixV[1].z;
    }
    _150.y = _164;
    float _175;
    if (_143)
    {
        _175 = _82.z;
    }
    else
    {
        _175 = unity_MatrixV[2].z;
    }
    _150.z = _175;
    vs_TEXCOORD4 = _150;
    _187 = _SpecDirAdj.xxyy * float4(0.0f, -1.0f, -1.0f, 0.0f);
    _198 = _187.zww + _187.xxy;
    _198 = (_SpecDirAdj.zzz * float3(0.0f, 1.0f, 0.0f)) + _198;
    _212 = _198.yyy * unity_ObjectToWorld[1].xyz;
    _212 = (unity_ObjectToWorld[0].xyz * _198.xxx) + _212;
    _212 = (unity_ObjectToWorld[2].xyz * _198.zzz) + _212;
    _236 = int(_VirtualLightIndex);
    _198 = _212 + _VirtualLightDir[_236];
    _246 = dot(_198, _198);
    _246 = max(_246, 6.103515625e-05f);
    _246 = rsqrt(_246);
    vs_TEXCOORD6 = _246.xxx * _198;
    vs_TEXCOORD8 = 1.0f.xxxx;
    _187 = _NormalUnmapCenterOffset.xxyy * float4(0.0f, -1.0f, -1.0f, 0.0f);
    _198 = _187.zww + _187.xxy;
    _198 = (_NormalUnmapCenterOffset.zzz * float3(0.0f, 1.0f, 0.0f)) + _198;
    _212 = _198.yyy * unity_ObjectToWorld[1].xyz;
    _212 = (unity_ObjectToWorld[0].xyz * _198.xxx) + _212;
    _212 = (unity_ObjectToWorld[2].xyz * _198.zzz) + _212;
    _212 += unity_ObjectToWorld[3].xyz;
    _212 = _15.xyz + (-_212);
    vs_TEXCOORD10 = _212;
    _198.x = dot(_150, _150);
    _198.x = max(_198.x, 6.103515625e-05f);
    _198.x = rsqrt(_198.x);
    _198 = _150 * _198.xxx;
    _150.x = dot(_HeadBoneForward.xyz, _198);
    vs_TEXCOORD11.z = _150.x * 0.5f;
    _198.x = dot(_VirtualLightDir[_236], _VirtualLightDir[_236]);
    _198.x = max(_198.x, 6.103515625e-05f);
    _198.x = rsqrt(_198.x);
    _198 = _198.xxx * _VirtualLightDir[_236];
    _105 = dot(_HeadBoneForward.xyz, _198);
    _150.x = dot(_198, _HeadBoneUp.xyz);
    _150 = ((-_150.xxx) * _HeadBoneUp.xyz) + _198;
    _198.x = dot(_150, _150);
    _198.x = max(_198.x, 6.103515625e-05f);
    _198.x = rsqrt(_198.x);
    _198 = _150 * _198.xxx;
    _150.x = dot(_HeadBoneForward.xyz, _198);
    _407 = dot(_HeadBoneRight.xyz, _198);
    _414 = _407 >= 0.0f;
    vs_TEXCOORD11.x = _414 ? (-1.0f) : 1.0f;
    _105 += (-_150.x);
    _105 = (_SDFPitch * _105) + _150.x;
    _198.x = (_105 * 0.5f) + 0.5f;
    _198.x = max(_198.x, _SDFBackLightLimit);
    vs_TEXCOORD11.y = (-_198.x) + 1.0f;
    vs_TEXCOORD11.w = 0.0f;
    vs_TEXCOORD12 = _HeadBoneForward.xyz;
    _82 = _15.yyyy * unity_MatrixVP[1];
    _82 = (unity_MatrixVP[0] * _15.xxxx) + _82;
    _15 = (unity_MatrixVP[2] * _15.zzzz) + _82;
    gl_Position = _15 + unity_MatrixVP[3];
    
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    _11 = stage_input._11;
    _18 = stage_input._18;
    _83 = stage_input._83;
    vert_main();
    SPIRV_Cross_Output stage_output;
    stage_output.gl_Position = gl_Position;
    stage_output.vs_TEXCOORD0 = vs_TEXCOORD0;
    stage_output.vs_TEXCOORD1 = vs_TEXCOORD1;
    stage_output.vs_TEXCOORD2 = vs_TEXCOORD2;
    stage_output.vs_TEXCOORD3 = vs_TEXCOORD3;
    stage_output.vs_TEXCOORD4 = vs_TEXCOORD4;
    stage_output.vs_TEXCOORD6 = vs_TEXCOORD6;
    stage_output.vs_TEXCOORD8 = vs_TEXCOORD8;
    stage_output.vs_TEXCOORD10 = vs_TEXCOORD10;
    stage_output.vs_TEXCOORD11 = vs_TEXCOORD11;
    stage_output.vs_TEXCOORD12 = vs_TEXCOORD12;
    return stage_output;
}
