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

cbuffer VGlobals1453165499
{
    float3 _WorldSpaceCameraPos : packoffset(c0);
    float4 unity_OrthoParams : packoffset(c1);
    float4 unity_MatrixV[4] : packoffset(c2);
    float4 unity_MatrixVP[4] : packoffset(c6);
    float3 _VirtualLightDir[4] : packoffset(c10);
};

cbuffer UnityPerMaterial
{
    float _190_m0 : packoffset(c0);
    float _ToggleIgnoreLightColor : packoffset(c0.y);
    float _VirtualLightIndex : packoffset(c0.z);
    float _EnvLightStrength : packoffset(c0.w);
    float4 _190_m4 : packoffset(c1);
    float4 _BaseColor : packoffset(c2);
    float4 _BackFaceColor : packoffset(c3);
    float4 _ShadeColor0 : packoffset(c4);
    float4 _ShadeColor1 : packoffset(c5);
    float4 _ShadeColor2 : packoffset(c6);
    float4 _ShadeColor3 : packoffset(c7);
    float4 _ShadeColor4 : packoffset(c8);
    float4 _ShadeColor5 : packoffset(c9);
    float4 _ShadeColor6 : packoffset(c10);
    float4 _ShadeColor7 : packoffset(c11);
    float4 _ShadeThresholdVec0 : packoffset(c12);
    float4 _ShadeThresholdVec1 : packoffset(c13);
    float4 _ShadeSharpnessVec0 : packoffset(c14);
    float4 _ShadeSharpnessVec1 : packoffset(c15);
    float4 _ReceiveShadowThresholdVec0 : packoffset(c16);
    float4 _ReceiveShadowThresholdVec1 : packoffset(c17);
    float _ReceiveShadowSharpness : packoffset(c18);
    float4 _190_m22 : packoffset(c19);
    float4 _190_m23 : packoffset(c20);
    float _190_m24 : packoffset(c21);
    float4 _NormalUnmapVec0 : packoffset(c22);
    float4 _NormalUnmapVec1 : packoffset(c23);
    float3 _NormalUnmapCenterOffset : packoffset(c24);
    float4 _RimWidthVec0 : packoffset(c25);
    float4 _RimWidthVec1 : packoffset(c26);
    float4 _RimEdgeSoftnessVec0 : packoffset(c27);
    float4 _RimEdgeSoftnessVec1 : packoffset(c28);
    float4 _RimIntensityVec0 : packoffset(c29);
    float4 _RimIntensityVec1 : packoffset(c30);
    float4 _RimLitThresholdVec0 : packoffset(c31);
    float4 _RimLitThresholdVec1 : packoffset(c32);
    float4 _RimLitColor0 : packoffset(c33);
    float4 _RimLitColor1 : packoffset(c34);
    float4 _RimLitColor2 : packoffset(c35);
    float4 _RimLitColor3 : packoffset(c36);
    float4 _RimLitColor4 : packoffset(c37);
    float4 _RimLitColor5 : packoffset(c38);
    float4 _RimLitColor6 : packoffset(c39);
    float4 _RimLitColor7 : packoffset(c40);
    float4 _RimLitStrengthVec0 : packoffset(c41);
    float4 _RimLitStrengthVec1 : packoffset(c42);
    float4 _RimShadeThresholdVec0 : packoffset(c43);
    float4 _RimShadeThresholdVec1 : packoffset(c44);
    float4 _RimShadeColor0 : packoffset(c45);
    float4 _RimShadeColor1 : packoffset(c46);
    float4 _RimShadeColor2 : packoffset(c47);
    float4 _RimShadeColor3 : packoffset(c48);
    float4 _RimShadeColor4 : packoffset(c49);
    float4 _RimShadeColor5 : packoffset(c50);
    float4 _RimShadeColor6 : packoffset(c51);
    float4 _RimShadeColor7 : packoffset(c52);
    float4 _RimShadeStrengthVec0 : packoffset(c53);
    float4 _RimShadeStrengthVec1 : packoffset(c54);
    float _ToggleIgnoreMainLightInRim : packoffset(c55);
    float _ToggleIgnoreNormalUnmapInRim : packoffset(c55.y);
    float _RimBlendSharpness : packoffset(c55.z);
    float _ToggleSpecular : packoffset(c55.w);
    float3 _SpecDirAdj : packoffset(c56);
    float4 _SpecExpVec0 : packoffset(c57);
    float4 _SpecExpVec1 : packoffset(c58);
    float4 _SpecThresholdVec0 : packoffset(c59);
    float4 _SpecThresholdVec1 : packoffset(c60);
    float4 _SpecSharpnessVec0 : packoffset(c61);
    float4 _SpecSharpnessVec1 : packoffset(c62);
    float4 _SpecColor0 : packoffset(c63);
    float4 _SpecColor1 : packoffset(c64);
    float4 _SpecColor2 : packoffset(c65);
    float4 _SpecColor3 : packoffset(c66);
    float4 _SpecColor4 : packoffset(c67);
    float4 _SpecColor5 : packoffset(c68);
    float4 _SpecColor6 : packoffset(c69);
    float4 _SpecColor7 : packoffset(c70);
    float _ToggleIgnoreSpecularInShadow : packoffset(c71);
    float4 _SpecStrengthVec0 : packoffset(c72);
    float4 _SpecStrengthVec1 : packoffset(c73);
    float4 _InvSpecExpVec0 : packoffset(c74);
    float4 _InvSpecExpVec1 : packoffset(c75);
    float4 _InvSpecThresholdVec0 : packoffset(c76);
    float4 _InvSpecThresholdVec1 : packoffset(c77);
    float4 _InvSpecSharpnessVec0 : packoffset(c78);
    float4 _InvSpecSharpnessVec1 : packoffset(c79);
    float _ToggleInvSpecular : packoffset(c80);
    float4 _InvSpecColor0 : packoffset(c81);
    float4 _InvSpecColor1 : packoffset(c82);
    float4 _InvSpecColor2 : packoffset(c83);
    float4 _InvSpecColor3 : packoffset(c84);
    float4 _InvSpecColor4 : packoffset(c85);
    float4 _InvSpecColor5 : packoffset(c86);
    float4 _InvSpecColor6 : packoffset(c87);
    float4 _InvSpecColor7 : packoffset(c88);
    float4 _InvSpecStrengthVec0 : packoffset(c89);
    float4 _InvSpecStrengthVec1 : packoffset(c90);
    float _UseEmissionScreenUV : packoffset(c91);
    float _UseEmissionMapAlpha : packoffset(c91.y);
    float _EmissionBlendType : packoffset(c91.z);
    float4 _EmissionMap_ST : packoffset(c92);
    float4 _EmissionColor0 : packoffset(c93);
    float4 _EmissionColor1 : packoffset(c94);
    float4 _EmissionColor2 : packoffset(c95);
    float4 _EmissionColor3 : packoffset(c96);
    float4 _EmissionColor4 : packoffset(c97);
    float4 _EmissionColor5 : packoffset(c98);
    float4 _EmissionColor6 : packoffset(c99);
    float4 _EmissionColor7 : packoffset(c100);
    float4 _EmissionStrengthVec0 : packoffset(c101);
    float4 _EmissionStrengthVec1 : packoffset(c102);
    float4 _190_m111 : packoffset(c103);
    float4 _190_m112 : packoffset(c104);
    float4 _190_m113 : packoffset(c105);
    float _190_m114 : packoffset(c106);
    float _190_m115 : packoffset(c106.y);
    float4 _190_m116 : packoffset(c107);
    float4 _190_m117 : packoffset(c108);
    float _190_m118 : packoffset(c109);
    float _190_m119 : packoffset(c109.y);
    float _190_m120 : packoffset(c109.z);
    float _190_m121 : packoffset(c109.w);
    float _190_m122 : packoffset(c110);
    float _190_m123 : packoffset(c110.y);
    float _190_m124 : packoffset(c110.z);
    float _190_m125 : packoffset(c110.w);
    float _190_m126 : packoffset(c111);
    float _190_m127 : packoffset(c111.y);
    float _190_m128 : packoffset(c111.z);
    float _190_m129 : packoffset(c111.w);
    float _190_m130 : packoffset(c112);
    float _190_m131 : packoffset(c112.y);
    float _190_m132 : packoffset(c112.z);
    float _190_m133 : packoffset(c112.w);
    float _190_m134 : packoffset(c113);
    float _190_m135 : packoffset(c113.y);
    float4 _190_m136 : packoffset(c114);
    float _190_m137 : packoffset(c115);
    float4 _190_m138 : packoffset(c116);
    float4 _190_m139 : packoffset(c117);
    float _190_m140 : packoffset(c118);
    float _190_m141 : packoffset(c118.y);
    float _190_m142 : packoffset(c118.z);
    float _190_m143 : packoffset(c118.w);
    float _190_m144 : packoffset(c119);
    float _190_m145 : packoffset(c119.y);
    float4 _AdditionalLightIntensityVec0 : packoffset(c120);
    float4 _AdditionalLightIntensityVec1 : packoffset(c121);
    float _AdditionalLightThreshold : packoffset(c122);
    float _AdditionalLightSharpness : packoffset(c122.y);
    float _AdditionalLightStrength : packoffset(c122.z);
    float _AdditionalLightApplyToSpec : packoffset(c122.w);
    float _AdditionalLightSpecSpread : packoffset(c123);
    float _AdditionalLightSumLimit : packoffset(c123.y);
    float _AdditionalRimLightThreshold : packoffset(c123.z);
    float _AdditionalRimLightMultply : packoffset(c123.w);
    float _ToggleAdditionalLightCurve : packoffset(c124);
    float _Cutoff : packoffset(c124.y);
    float _190_m158 : packoffset(c124.z);
    float _190_m159 : packoffset(c124.w);
    float _190_m160 : packoffset(c125);
    float _190_m161 : packoffset(c125.y);
    float4 _190_m162 : packoffset(c126);
    float4 _190_m163 : packoffset(c127);
    float _190_m164 : packoffset(c128);
    float3 _190_m165 : packoffset(c129);
    float3 _190_m166 : packoffset(c130);
    float _190_m167 : packoffset(c130.w);
    float _190_m168 : packoffset(c131);
    float _190_m169 : packoffset(c131.y);
    float _190_m170 : packoffset(c131.z);
    float _OuterGlowStrength : packoffset(c131.w);
    float _OuterGlowSourceGroupId : packoffset(c132);
    float4 _190_m173 : packoffset(c133);
    float4 _190_m174 : packoffset(c134);
    float4 _190_m175 : packoffset(c135);
    float _190_m176 : packoffset(c136);
    float _ModelScale : packoffset(c136.y);
    float _190_m178 : packoffset(c136.z);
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
    float4 vs_TEXCOORD2 : TEXCOORD6;
    float4 vs_TEXCOORD8 : TEXCOORD7;
    float4 gl_Position : SV_Position;
};

static float4 _15;
static float4 _82;
static float _105;
static bool _143;
static float3 _150;
static float4 _187;
static float3 _198;
static int _235;
static float _245;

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
    _187 = _SpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
    _198 = _187.zzw + _187.xyy;
    _198 = (_SpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _198;
    _150 = _198.yyy * unity_ObjectToWorld[1].xyz;
    _150 = (unity_ObjectToWorld[0].xyz * _198.xxx) + _150;
    _150 = (unity_ObjectToWorld[2].xyz * _198.zzz) + _150;
    _235 = int(_VirtualLightIndex);
    _198 = _150 + _VirtualLightDir[_235];
    _245 = dot(_198, _198);
    _245 = max(_245, 6.103515625e-05f);
    _245 = rsqrt(_245);
    vs_TEXCOORD6 = _245.xxx * _198;
    vs_TEXCOORD8 = 1.0f.xxxx;
    _187 = _NormalUnmapCenterOffset.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
    _198 = _187.zzw + _187.xyy;
    _198 = (_NormalUnmapCenterOffset.zzz * float3(0.0f, -1.0f, 0.0f)) + _198;
    _150 = _198.yyy * unity_ObjectToWorld[1].xyz;
    _150 = (unity_ObjectToWorld[0].xyz * _198.xxx) + _150;
    _150 = (unity_ObjectToWorld[2].xyz * _198.zzz) + _150;
    _150 += unity_ObjectToWorld[3].xyz;
    _150 = _15.xyz + (-_150);
    vs_TEXCOORD10 = _150;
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
    return stage_output;
}
