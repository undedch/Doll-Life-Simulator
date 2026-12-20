float _DollDayFill;
Texture2D<float> _RecoveredShadowMap;
SamplerState sampler_point_clamp;
float4 _RecoveredShadowSettings,_RecoveredFogColor,_RecoveredFogRange;
float RecoveredShadow(float2 uv,float depth){
 if(any(uv<0)||any(uv>1)||depth<0||depth>1)return 1;
 
 float texel=_RecoveredShadowSettings.x;
 float2 cell=uv/texel;
 float2 f=frac(cell)-.5;
 float2 baseUV=(floor(cell)+.5)*texel;
 float2 lo=.5*(.5-f)*(.5-f),hi=.5*(.5+f)*(.5+f);
 float3 wx=float3(lo.x,.75-f.x*f.x,hi.x);
 float3 wy=float3(lo.y,.75-f.y*f.y,hi.y);
 float lit=0;
 [unroll]for(int x=-1;x<=1;x++)[unroll]for(int y=-1;y<=1;y++){
  float stored=_RecoveredShadowMap.SampleLevel(sampler_point_clamp,baseUV+float2(x,y)*texel,0);
  float delta=(_RecoveredShadowSettings.z>.5?depth-stored:stored-depth)+_RecoveredShadowSettings.y;
  lit+=wx[x+1]*wy[y+1]*smoothstep(-.00032,.00032,delta);
 }
 return lit;
}
struct _1092
{
    uint _m0[3];
};

struct _1265
{
    uint _m0[1];
};

struct _1555
{
    uint _m0[1];
};

struct _1706
{
    uint _m0[3];
};

#ifndef SPIRV_CROSS_CONSTANT_ID_1
#define SPIRV_CROSS_CONSTANT_ID_1 0
#endif
static const int _4761 = SPIRV_CROSS_CONSTANT_ID_1;
static const uint _4762 = (uint(_4761) + 0u);
static const uint _4764 = (_4762 & 2147483648u);
static const int _4765 = int(_4764 + 0u);
static const int _4766 = (-_4761);

static const uint4 _410[4] = { uint4(1065353216u, 0u, 0u, 0u), uint4(0u, 1065353216u, 0u, 0u), uint4(0u, 0u, 1065353216u, 0u), uint4(0u, 0u, 0u, 1065353216u) };


    float4 _ScaledScreenParams;
    float2 _GlobalMipBias;
    static const uint _EnableProbeVolumes=0;
    float4 _FPParams0;
    float4 _FPParams1;
    float4 _FPParams2;



    float4 _ScaleBiasRt;



    float3 _VirtualLightDir[4];
    float3 _VirtualLightColor[4];
    float _OuterGlowSingleMrtMode;



    float _308_m0;
    float _ToggleIgnoreLightColor;
    float _VirtualLightIndex;
    float _EnvLightStrength;
    float4 _308_m4;
    float4 _BaseColor;
    float4 _BackFaceColor;
    float4 _ShadeColor0;
    float4 _ShadeColor1;
    float4 _ShadeColor2;
    float4 _ShadeColor3;
    float4 _ShadeColor4;
    float4 _ShadeColor5;
    float4 _ShadeColor6;
    float4 _ShadeColor7;
    float4 _ShadeThresholdVec0;
    float4 _ShadeThresholdVec1;
    float4 _ShadeSharpnessVec0;
    float4 _ShadeSharpnessVec1;
    float4 _ReceiveShadowThresholdVec0;
    float4 _ReceiveShadowThresholdVec1;
    float _ReceiveShadowSharpness;
    float4 _308_m22;
    float4 _308_m23;
    float _308_m24;
    float4 _NormalUnmapVec0;
    float4 _NormalUnmapVec1;
    float3 _NormalUnmapCenterOffset;
    float4 _RimWidthVec0;
    float4 _RimWidthVec1;
    float4 _RimEdgeSoftnessVec0;
    float4 _RimEdgeSoftnessVec1;
    float4 _RimIntensityVec0;
    float4 _RimIntensityVec1;
    float4 _RimLitThresholdVec0;
    float4 _RimLitThresholdVec1;
    float4 _RimLitColor0;
    float4 _RimLitColor1;
    float4 _RimLitColor2;
    float4 _RimLitColor3;
    float4 _RimLitColor4;
    float4 _RimLitColor5;
    float4 _RimLitColor6;
    float4 _RimLitColor7;
    float4 _RimLitStrengthVec0;
    float4 _RimLitStrengthVec1;
    float4 _RimShadeThresholdVec0;
    float4 _RimShadeThresholdVec1;
    float4 _RimShadeColor0;
    float4 _RimShadeColor1;
    float4 _RimShadeColor2;
    float4 _RimShadeColor3;
    float4 _RimShadeColor4;
    float4 _RimShadeColor5;
    float4 _RimShadeColor6;
    float4 _RimShadeColor7;
    float4 _RimShadeStrengthVec0;
    float4 _RimShadeStrengthVec1;
    float _ToggleIgnoreMainLightInRim;
    float _ToggleIgnoreNormalUnmapInRim;
    float _RimBlendSharpness;
    float _ToggleSpecular;
    float3 _SpecDirAdj;
    float4 _SpecExpVec0;
    float4 _SpecExpVec1;
    float4 _SpecThresholdVec0;
    float4 _SpecThresholdVec1;
    float4 _SpecSharpnessVec0;
    float4 _SpecSharpnessVec1;
    float4 _SpecColor0;
    float4 _SpecColor1;
    float4 _SpecColor2;
    float4 _SpecColor3;
    float4 _SpecColor4;
    float4 _SpecColor5;
    float4 _SpecColor6;
    float4 _SpecColor7;
    float _ToggleIgnoreSpecularInShadow;
    float4 _SpecStrengthVec0;
    float4 _SpecStrengthVec1;
    float4 _InvSpecExpVec0;
    float4 _InvSpecExpVec1;
    float4 _InvSpecThresholdVec0;
    float4 _InvSpecThresholdVec1;
    float4 _InvSpecSharpnessVec0;
    float4 _InvSpecSharpnessVec1;
    float _ToggleInvSpecular;
    float4 _InvSpecColor0;
    float4 _InvSpecColor1;
    float4 _InvSpecColor2;
    float4 _InvSpecColor3;
    float4 _InvSpecColor4;
    float4 _InvSpecColor5;
    float4 _InvSpecColor6;
    float4 _InvSpecColor7;
    float4 _InvSpecStrengthVec0;
    float4 _InvSpecStrengthVec1;
    float _UseEmissionScreenUV;
    float _UseEmissionMapAlpha;
    float _EmissionBlendType;
    float4 _EmissionMap_ST;
    float4 _EmissionColor0;
    float4 _EmissionColor1;
    float4 _EmissionColor2;
    float4 _EmissionColor3;
    float4 _EmissionColor4;
    float4 _EmissionColor5;
    float4 _EmissionColor6;
    float4 _EmissionColor7;
    float4 _EmissionStrengthVec0;
    float4 _EmissionStrengthVec1;
    float4 _308_m111;
    float4 _308_m112;
    float4 _308_m113;
    float _308_m114;
    float _308_m115;
    float4 _308_m116;
    float4 _308_m117;
    float _308_m118;
    float _308_m119;
    float _308_m120;
    float _308_m121;
    float _308_m122;
    float _308_m123;
    float _308_m124;
    float _308_m125;
    float _308_m126;
    float _308_m127;
    float _308_m128;
    float _308_m129;
    float _308_m130;
    float _308_m131;
    float _308_m132;
    float _308_m133;
    float _308_m134;
    float _308_m135;
    float4 _308_m136;
    float _308_m137;
    float4 _308_m138;
    float4 _308_m139;
    float _308_m140;
    float _308_m141;
    float _308_m142;
    float _308_m143;
    float _308_m144;
    float _308_m145;
    float4 _AdditionalLightIntensityVec0;
    float4 _AdditionalLightIntensityVec1;
    float _AdditionalLightThreshold;
    float _AdditionalLightSharpness;
    float _AdditionalLightStrength;
    float _AdditionalLightApplyToSpec;
    float _AdditionalLightSpecSpread;
    float _AdditionalLightSumLimit;
    float _AdditionalRimLightThreshold;
    float _AdditionalRimLightMultply;
    float _ToggleAdditionalLightCurve;
    float _Cutoff;
    float _308_m158;
    float _308_m159;
    float _308_m160;
    float _308_m161;
    float4 _308_m162;
    float4 _308_m163;
    float _308_m164;
    float3 _308_m165;
    float3 _308_m166;
    float _308_m167;
    float _308_m168;
    float _308_m169;
    float _308_m170;
    float _OuterGlowStrength;
    float _OuterGlowSourceGroupId;
    float4 _308_m173;
    float4 _308_m174;
    float4 _308_m175;
    float _308_m176;
    float _ModelScale;
    float _308_m178;



    float4 _MainLightWorldToShadow[20];
    float4 _CascadeShadowSplitSpheres0;
    float4 _CascadeShadowSplitSpheres1;
    float4 _CascadeShadowSplitSpheres2;
    float4 _CascadeShadowSplitSpheres3;
    float4 _CascadeShadowSplitSphereRadii;
    float4 _735_m6;
    float4 _735_m7;
    float4 _MainLightShadowParams;
    float4 _735_m9;
    float4 _735_m10;
    float4 _735_m11;
    float4 _735_m12;
    float4 _735_m13;



    float4 _Offset_LayerCount;
    float4 _MinLoadedCellInEntries_IndirectionEntryDim;
    float4 _MaxLoadedCellInEntries_RcpIndirectionEntryDim;
    float4 _PoolDim_MinBrickSize;
    float4 _RcpPoolDim_XY;
    float4 _MinEntryPos_Noise;
    uint4 _EntryCount_X_XY_LeakReduction;
    float4 _Biases_NormalizationClamp;
    float4 _FrameIndex_Weights;
    uint4 _ProbeVolumeLayerMask;


ByteAddressBuffer _APVResCellIndices;
ByteAddressBuffer _APVResIndex;


    float4 _1462_m2;
    float4 _1462_m3;

    float4 _1462_m5;
    float4 _1462_m6[2];
    float4 _1462_m7;
    float4 _1462_m8;
    float4 _1462_m9;
    float4 _1462_m10;
    float4 _1462_m11;
    float4 _1462_m12;
    float4 _1462_m13;
    float4 _1462_m14;
    float4 _1462_m15;
    float4 _1462_m16;
    float4 _1462_m17;
    float4 _1462_m18;
    float4 _1462_m19;







    float4 _1462_m27;
    float4 _1462_m28;
    float4 _1462_m29[4];
    float4 _1462_m30[4];
    float4 _1462_m31;
    float4 _1462_m32;
    float4 _1462_m33;


ByteAddressBuffer _AntiLeakData;
ByteAddressBuffer _SkyPrecomputedDirections;

    float4 _AdditionalLightsPosition[32];
    float4 _AdditionalLightsColor[32];
    float4 _AdditionalLightsAttenuation[32];
    float4 _AdditionalLightsSpotDir[32];
    float4 _4864_m4[32];
    float _4864_m5[32];



    float4 urp_ZBins[1024];



    float4 urp_Tiles[1024];


Texture2D<float4> _BaseMap;
SamplerState sampler_BaseMap;
Texture2D<float4> _MaskMap;
SamplerState sampler_MaskMap;
Texture2D<float4> _EmissionMap;
SamplerState sampler_EmissionMap;
Texture2D<float4> _ShadeMap;
SamplerState sampler_ShadeMap;
Texture3D<float4> _APVResValidity;
Texture3D<float4> _APVResL0_L1Rx;
SamplerState sampler_LinearClamp;
Texture3D<float4> _APVResL1G_L1Ry;
Texture3D<float4> _APVResL1B_L1Rz;
Texture3D<float4> _SkyOcclusionTexL0L1;
Texture3D<float4> _SkyShadingDirectionIndicesTex;
Texture2D<float4> _MainLightShadowmapTexture;
SamplerComparisonState sampler_MainLightShadowmapTexture;
Texture2D<float4> _CameraDepthTexture;
Texture2D<float4> _AdditionalLightCurveLUT;
SamplerState sampler_AdditionalLightCurveLUT;

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float2 vs_TEXCOORD0;
static float3 vs_TEXCOORD3;
static float3 vs_TEXCOORD4;
static float3 vs_TEXCOORD10;
static float3 vs_TEXCOORD1;
static float3 vs_TEXCOORD6;
static float4 _6070;
static float4 _6087;
static float4 _6123;

struct SPIRV_Cross_Input
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD3 : TEXCOORD2;
    float3 vs_TEXCOORD4 : TEXCOORD3;
    float3 vs_TEXCOORD6 : TEXCOORD4;
    float3 vs_TEXCOORD10 : TEXCOORD5;
    float4 gl_FragCoord : SV_Position;
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 _6070 : SV_Target0;
    float4 _6087 : SV_Target1;
    float4 _6123 : SV_Target2;
};

static float3 _74;
static bool _96;
static float _105;
static float4 _124;
static float4 _142;
static float _152;
static float4 _161;
static bool4 _171;
static float _180;
static float _184;
static float3 _189;
static bool3 _239;
static float3 _320;
static int _378;
static bool _381;
static float4 _385;
static int _398;
static bool _423;
static float3 _512;
static float _517;
static float _528;
static bool _542;
static float3 _562;
static float _567;
static float3 _576;
static float _593;
static float3 _601;
static float3 _629;
static float4 _722;
static float4 _728;
static float3 _743;
static float3 _750;
static float3 _757;
static float4 _764;
static float4 _787;
static float4 _804;
static uint _838;
static int _841;
static float _891;
static float3 _942;
static bool _963;
static bool3 _1013;
static bool _1021;
static float4 _1053;
static uint4 _1063;
static int _1070;
static uint _1109;
static uint4 _1123;
static uint4 _1132;
static uint3 _1182;
static int3 _1191;
static int _1238;
static int _1278;
static uint3 _1290;
static float2 _1301;
static float3 _1362;
static bool3 _1418;
static uint2 _1429;
static int _1434;
static float _1468;
static int4 _1480;
static float3 _1583;
static float4 _1637;
static bool2 _1646;
static float4 _1657;
static uint _1697;
static bool _1700;
static uint4 _1741;
static uint4 _1767;
static float4 _1775;
static int4 _1781;
static float4 _1786;
static uint4 _1821;
static uint4 _1828;
static uint4 _1866;
static float4 _1870;
static float3 _2002;
static float3 _2014;
static float3 _2020;
static float3 _2026;
static float4 _2110;
static float4 _2123;
static float4 _2145;
static float3 _2387;
static uint _2391;
static int2 _2396;
static float _2429;
static float _2525;
static float3 _2555;
static uint4 _2610;
static bool _2816;
static float4 _2886;
static float3 _2896;
static bool2 _2973;
static float _2979;
static float3 _3158;
static float _3237;
static bool _3259;
static bool _3263;
static float _3331;
static float _3335;
static float _3350;
static float _3369;
static float _3382;
static float _3392;
static float _3396;
static float3 _3570;
static float _3669;
static float _3772;
static float _3811;
static float _3830;
static bool _3854;
static float2 _3862;
static bool _3892;
static int _3957;
static int _3963;
static float _4094;
static bool2 _4154;
static float _4212;
static float _4343;
static int _4772;
static bool _4780;
static uint _4821;
static float2 _4833;
static float _4844;
static float3 _4951;
static float _4974;
static float3 _4992;
static uint2 _5064;
static float _5097;
static float _5105;
static uint3 _5122;
static uint _5126;
static int2 _5132;
static uint _5157;
static int3 _5160;
static int _5217;
static float3 _5244;
static uint4 _5248;
static uint2 _5265;
static uint _5277;
static int4 _5310;
static int4 _5356;
static int3 _5418;
static float3 _5668;
static float3 _5677;
static float3 _5716;

uint spvBitfieldUExtract(uint Base, uint Offset, uint Count)
{
    uint Mask = Count == 32 ? 0xffffffff : ((1 << Count) - 1);
    return (Base >> Offset) & Mask;
}

uint2 spvBitfieldUExtract(uint2 Base, uint Offset, uint Count)
{
    uint Mask = Count == 32 ? 0xffffffff : ((1 << Count) - 1);
    return (Base >> Offset) & Mask;
}

uint3 spvBitfieldUExtract(uint3 Base, uint Offset, uint Count)
{
    uint Mask = Count == 32 ? 0xffffffff : ((1 << Count) - 1);
    return (Base >> Offset) & Mask;
}

uint4 spvBitfieldUExtract(uint4 Base, uint Offset, uint Count)
{
    uint Mask = Count == 32 ? 0xffffffff : ((1 << Count) - 1);
    return (Base >> Offset) & Mask;
}

int spvBitfieldSExtract(int Base, int Offset, int Count)
{
    int Mask = Count == 32 ? -1 : ((1 << Count) - 1);
    int Masked = (Base >> Offset) & Mask;
    int ExtendShift = (32 - Count) & 31;
    return (Masked << ExtendShift) >> ExtendShift;
}

int2 spvBitfieldSExtract(int2 Base, int Offset, int Count)
{
    int Mask = Count == 32 ? -1 : ((1 << Count) - 1);
    int2 Masked = (Base >> Offset) & Mask;
    int ExtendShift = (32 - Count) & 31;
    return (Masked << ExtendShift) >> ExtendShift;
}

int3 spvBitfieldSExtract(int3 Base, int Offset, int Count)
{
    int Mask = Count == 32 ? -1 : ((1 << Count) - 1);
    int3 Masked = (Base >> Offset) & Mask;
    int ExtendShift = (32 - Count) & 31;
    return (Masked << ExtendShift) >> ExtendShift;
}

int4 spvBitfieldSExtract(int4 Base, int Offset, int Count)
{
    int Mask = Count == 32 ? -1 : ((1 << Count) - 1);
    int4 Masked = (Base >> Offset) & Mask;
    int ExtendShift = (32 - Count) & 31;
    return (Masked << ExtendShift) >> ExtendShift;
}

uint _14(uint _11, int _12, int _13)
{
    return (_11 >> uint(_12)) & uint(~((-1) << int(uint(_13))));
}

int _20(int _17, int _18, int _19)
{
    int _43;
    if ((_18 + _19) < 32)
    {
        _43 = _19;
    }
    else
    {
        _43 = 32 - _18;
    }
    return spvBitfieldSExtract(_17, _18, _43);
}

void frag_main()
{
    float4 _57 = float4(gl_FragCoord.xyz, 1.0f / gl_FragCoord.w);
    float2 _92 = _57.xy / _ScaledScreenParams.xy;
    _74 = float3(_92.x, _92.y, _74.z);
    _96 = 0.0f < _ProjectionParams.x;
    _105 = (-_74.y) + 1.0f;
    float _113;
    if (_96)
    {
        _113 = _105;
    }
    else
    {
        _113 = _74.y;
    }
    _74.z = _113;
    _124 = _BaseMap.SampleBias(sampler_BaseMap, vs_TEXCOORD0, _GlobalMipBias.x);
    _142 = _MaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x);
    _152 = asfloat((gl_FrontFacing ? 4294967295u : 0u) & 1065353216u);
    float3 _166 = _152.xxx * _142.xyz;
    _161 = float4(_166.x, _166.y, _166.z, _161.w);
    _171 = bool4(_142.wwww.x >= float4(0.125f, 0.25f, 0.375f, 0.5f).x, _142.wwww.y >= float4(0.125f, 0.25f, 0.375f, 0.5f).y, _142.wwww.z >= float4(0.125f, 0.25f, 0.375f, 0.5f).z, _142.wwww.w >= float4(0.125f, 0.25f, 0.375f, 0.5f).w);
    _180 = float(_171.x);
    _184 = _171.x ? 1.0f : 2.0f;
    _189.x = _171.y ? _184 : 0.0f;
    _180 += _189.x;
    _189.x = (-_180) + 3.0f;
    float _206;
    if (_171.z)
    {
        _206 = _189.x;
    }
    else
    {
        _206 = 0.0f;
    }
    _189.x = _206;
    _180 += _189.x;
    _189.x = (-_180) + 4.0f;
    float _225;
    if (_171.w)
    {
        _225 = _189.x;
    }
    else
    {
        _225 = 0.0f;
    }
    _189.x = _225;
    _180 += _189.x;
    _239 = bool4(_142.wwww.x >= float4(0.625f, 0.75f, 0.875f, 0.0f).x, _142.wwww.y >= float4(0.625f, 0.75f, 0.875f, 0.0f).y, _142.wwww.z >= float4(0.625f, 0.75f, 0.875f, 0.0f).z, _142.wwww.w >= float4(0.625f, 0.75f, 0.875f, 0.0f).w).xyz;
    _189.x = (-_180) + 5.0f;
    float _255;
    if (_239.x)
    {
        _255 = _189.x;
    }
    else
    {
        _255 = 0.0f;
    }
    _189.x = _255;
    _180 += _189.x;
    _189.x = (-_180) + 6.0f;
    float _274;
    if (_239.y)
    {
        _274 = _189.x;
    }
    else
    {
        _274 = 0.0f;
    }
    _189.x = _274;
    _180 += _189.x;
    _189.x = (-_180) + 7.0f;
    float _293;
    if (_239.z)
    {
        _293 = _189.x;
    }
    else
    {
        _293 = 0.0f;
    }
    _189.x = _293;
    _180 += _189.x;
    _142 = _124 * _BaseColor;
    _189 = _142.xyz * _BackFaceColor.xyz;
    _320 = (_124.xyz * _BaseColor.xyz) + (-_189);
    _189 = (_152.xxx * _320) + _189;
    float2 _340 = _74.xz + (-vs_TEXCOORD0);
    _320 = float3(_340.x, _340.y, _320.z);
    float2 _351 = (_UseEmissionScreenUV.xx * _320.xy) + vs_TEXCOORD0;
    _320 = float3(_351.x, _351.y, _320.z);
    float2 _364 = (_320.xy * _EmissionMap_ST.xy) + _EmissionMap_ST.zw;
    _320 = float3(_364.x, _364.y, _320.z);
    _124 = _EmissionMap.SampleBias(sampler_EmissionMap, _320.xy, _GlobalMipBias.x);
    _378 = int(_180);
    _381 = _378 < 4;
    float4 _387;
    if (_381)
    {
        _387 = _EmissionStrengthVec0;
    }
    else
    {
        _387 = _EmissionStrengthVec1;
    }
    _385 = _387;
    _398 = int(uint(_378) & 3u);
    _180 = dot(_385, asfloat(_410[_398]));
    if (_378 != 0)
    {
        _423 = _378 != 1;
        if (_423)
        {
            _423 = _378 != 2;
            if (_423)
            {
                int4 _437 = _378.xxxx;
                _171 = bool4(_437.x == int4(3, 4, 5, 6).x, _437.y == int4(3, 4, 5, 6).y, _437.z == int4(3, 4, 5, 6).z, _437.w == int4(3, 4, 5, 6).w);
                float3 _444;
                if (_171.w)
                {
                    _444 = _EmissionColor6.xyz;
                }
                else
                {
                    _444 = _EmissionColor7.xyz;
                }
                _320 = _444;
                float3 _459;
                if (_171.z)
                {
                    _459 = _EmissionColor5.xyz;
                }
                else
                {
                    _459 = _320;
                }
                _320 = _459;
                float3 _471;
                if (_171.y)
                {
                    _471 = _EmissionColor4.xyz;
                }
                else
                {
                    _471 = _320;
                }
                _320 = _471;
                float3 _483;
                if (_171.x)
                {
                    _483 = _EmissionColor3.xyz;
                }
                else
                {
                    _483 = _320;
                }
                _320 = _483;
            }
            else
            {
                _320 = _EmissionColor2.xyz;
            }
        }
        else
        {
            _320 = _EmissionColor1.xyz;
        }
    }
    else
    {
        _320 = _EmissionColor0.xyz;
    }
    _320 = _180.xxx * _320;
    _512 = _124.xyz * _320;
    _517 = _124.w + (-1.0f);
    _517 = (_UseEmissionMapAlpha * _517) + 1.0f;
    _528 = _517 * _142.w;
    _180 = (_142.w * _517) + (-_Cutoff);
    _542 = _180 < 0.0f;
    if ((int(_542) * (-1)) != 0)
    {
        discard;
    }
    _180 = dot(vs_TEXCOORD3, vs_TEXCOORD3);
    _180 = max(_180, 6.103515625e-05f);
    _180 = rsqrt(_180);
    _562 = _180.xxx * vs_TEXCOORD3;
    _567 = dot(vs_TEXCOORD4, vs_TEXCOORD4);
    _567 = max(_567, 6.103515625e-05f);
    _567 = rsqrt(_567);
    _576 = _567.xxx * vs_TEXCOORD4;
    float4 _582;
    if (_381)
    {
        _582 = _NormalUnmapVec0;
    }
    else
    {
        _582 = _NormalUnmapVec1;
    }
    _142 = _582;
    _593 = dot(_142, asfloat(_410[_398]));
    _601 = ((-vs_TEXCOORD3) * _180.xxx) + vs_TEXCOORD10;
    _601 = (_593.xxx * _601) + _562;
    _180 = dot(_601, _601);
    _180 = max(_180, 6.103515625e-05f);
    _180 = rsqrt(_180);
    float3 _626 = _180.xxx * _601;
    _142 = float4(_626.x, _626.y, _626.z, _142.w);
    _629 = _ShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x).xyz;
    if (_378 != 0)
    {
        _542 = _378 != 1;
        if (_542)
        {
            _542 = _378 != 2;
            if (_542)
            {
                int4 _655 = _378.xxxx;
                _171 = bool4(_655.x == int4(3, 4, 5, 6).x, _655.y == int4(3, 4, 5, 6).y, _655.z == int4(3, 4, 5, 6).z, _655.w == int4(3, 4, 5, 6).w);
                float3 _659;
                if (_171.w)
                {
                    _659 = _ShadeColor6.xyz;
                }
                else
                {
                    _659 = _ShadeColor7.xyz;
                }
                _601 = _659;
                float3 _674;
                if (_171.z)
                {
                    _674 = _ShadeColor5.xyz;
                }
                else
                {
                    _674 = _601;
                }
                _601 = _674;
                float3 _686;
                if (_171.y)
                {
                    _686 = _ShadeColor4.xyz;
                }
                else
                {
                    _686 = _601;
                }
                _601 = _686;
                float3 _698;
                if (_171.x)
                {
                    _698 = _ShadeColor3.xyz;
                }
                else
                {
                    _698 = _601;
                }
                _601 = _698;
            }
            else
            {
                _601 = _ShadeColor2.xyz;
            }
        }
        else
        {
            _601 = _ShadeColor1.xyz;
        }
    }
    else
    {
        _601 = _ShadeColor0.xyz;
    }
    float3 _725 = _629 * _601;
    _722 = float4(_725.x, _725.y, _725.z, _722.w);
    float3 _740 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres0.xyz);
    _728 = float4(_740.x, _740.y, _740.z, _728.w);
    _743 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres1.xyz);
    _750 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres2.xyz);
    _757 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres3.xyz);
    _764.x = dot(_728.xyz, _728.xyz);
    _764.y = dot(_743, _743);
    _764.z = dot(_750, _750);
    _764.w = dot(_757, _757);
    _171 = bool4(_764.x < _CascadeShadowSplitSphereRadii.x, _764.y < _CascadeShadowSplitSphereRadii.y, _764.z < _CascadeShadowSplitSphereRadii.z, _764.w < _CascadeShadowSplitSphereRadii.w);
    _787.x = float(_171.x);
    _787.y = float(_171.y);
    _787.z = float(_171.z);
    _787.w = float(_171.w);
    _804.x = _171.x ? (-1.0f) : (-0.0f);
    _804.y = _171.y ? (-1.0f) : (-0.0f);
    _804.z = _171.z ? (-1.0f) : (-0.0f);
    float3 _822 = _787.yzw + _804.xyz;
    _804 = float4(_822.x, _822.y, _822.z, _804.w);
    float3 _828 = max(_804.xyz, 0.0f.xxx);
    _787 = float4(_787.x, _828.x, _828.y, _828.z);
    _180 = dot(_787, float4(4.0f, 3.0f, 2.0f, 1.0f));
    _180 = (-_180) + 4.0f;
    _838 = uint(_180);
    _841 = int(_838) << 2;
    _743 = vs_TEXCOORD1.yyy * _MainLightWorldToShadow[_841 + 1].xyz;
    _743 = (_MainLightWorldToShadow[_841].xyz * vs_TEXCOORD1.xxx) + _743;
    _743 = (_MainLightWorldToShadow[_841 + 2].xyz * vs_TEXCOORD1.zzz) + _743;
    _743 += _MainLightWorldToShadow[_841 + 3].xyz;
    _542 = 0.0f < _EnvLightStrength;
    if (_542)
    {
        if (_EnableProbeVolumes != 0u)
        {
            _891 = trunc(_FrameIndex_Weights.x);
            float2 _906 = (_891.xx * float2(2.0829999446868896484375f, 4.867000102996826171875f)) + _57.xy;
            _750 = float3(_906.x, _906.y, _750.z);
            _891 = dot(_750.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f));
            _891 = frac(_891);
            _891 *= 52.98291778564453125f;
            _891 = frac(_891);
            float2 _927 = _891.xx * float2(100.0f, 1000.0f);
            _750 = float3(_927.x, _927.y, _750.z);
            float2 _932 = frac(_750.xy);
            _750 = float3(_932.x, _932.y, _750.z);
            float2 _939 = _750.xy + (-0.5f).xx;
            _750 = float3(_939.x, _939.y, _750.z);
            _942 = _750.yyy * unity_MatrixInvV[0].xyz;
            _750 = (unity_MatrixInvV[1].xyz * _750.xxx) + _942;
            _750 = (vs_TEXCOORD4 * _567.xxx) + _750;
            _963 = 0.0f < _MinEntryPos_Noise.w;
            _891 *= _MinEntryPos_Noise.w;
            _750 = (_891.xxx * _750) + vs_TEXCOORD1;
            float3 _978;
            if (_963)
            {
                _978 = _750;
            }
            else
            {
                _978 = vs_TEXCOORD1;
            }
            _750 = _978;
            _750 += (-_Offset_LayerCount.xyz);
            _750 = (_142.xyz * _Biases_NormalizationClamp.xxx) + _750;
            _750 = (_576 * _Biases_NormalizationClamp.yyy) + _750;
            _757 = _750 * _MaxLoadedCellInEntries_RcpIndirectionEntryDim.www;
            _757 = floor(_757);
            _1013 = bool4(_757.xyzx.x >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.x, _757.xyzx.y >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.y, _757.xyzx.z >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.z, _757.xyzx.w >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.w).xyz;
            _1021 = _1013.y && _1013.x;
            _1021 = _1013.z && _1021;
            _1013 = bool4(_MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.x >= _757.xyzx.x, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.y >= _757.xyzx.y, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.z >= _757.xyzx.z, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.w >= _757.xyzx.w).xyz;
            _963 = _1013.y && _1013.x;
            _963 = _1013.z && _963;
            _1021 = _1021 && _963;
            if (_1021)
            {
                float3 _1059 = _757 + (-_MinEntryPos_Noise.xyz);
                _1053 = float4(_1059.x, _1059.y, _1059.z, _1053.w);
                uint3 _1067 = uint3(_1053.xyz);
                _1063 = uint4(_1067.x, _1067.y, _1067.z, _1063.w);
                _1070 = (int(_1063.y) * int(_EntryCount_X_XY_LeakReduction.x)) + int(_1063.x);
                _1070 = (int(_1063.z) * int(_EntryCount_X_XY_LeakReduction.y)) + _1070;
                uint3 _1106 = uint3(_APVResCellIndices.Load(_1070 * 12 + 0), _APVResCellIndices.Load(_1070 * 12 + 4), _APVResCellIndices.Load(_1070 * 12 + 8));
                _1063 = uint4(_1106.x, _1106.y, _1106.z, _1063.w);
                _1109 = _1063.x >> 29u;
                _891 = float(_1109);
                _891 *= 1.58496248722076416015625f;
                _891 = exp2(_891);
                _891 = round(_891);
                uint3 _1129 = _1063.xyz & uint3(536870911u, 1023u, 1023u);
                _1123 = uint4(_1129.x, _1129.y, _1129.z, _1123.w);
                uint _1133 = _1063.y;
                int _1136 = 10;
                int _1137 = 10;
                uint _1139 = _1063.z;
                int _1142 = 10;
                int _1143 = 10;
                uint _1146 = _1063.z;
                int _1149 = 20;
                int _1150 = 10;
                uint _1152 = _1063.y;
                int _1155 = 20;
                int _1156 = 10;
                _1132 = uint4(_14(_1133, _1136, _1137), _14(_1139, _1142, _1143), _14(_1146, _1149, _1150), _14(_1152, _1155, _1156));
                _963 = int(_1063.x) != (-1);
                _757 = ((-_757) * _MinLoadedCellInEntries_IndirectionEntryDim.www) + _750;
                _891 *= _PoolDim_MinBrickSize.w;
                _757 /= _891.xxx;
                _757 = floor(_757);
                _1182 = uint3(_757);
                _1182 = min(_1182, uint3(26u, 26u, 26u));
                _1191.x = 0 - int(_1123.y);
                int2 _1203 = int2(0, 0) - int2(_1132.xw);
                _1191 = int3(_1191.x, _1203.x, _1203.y);
                _1182 += uint3(_1191);
                _1132.x = _1123.z;
                _1013 = bool4(_1182.xyzx.x < _1132.xyzx.x, _1182.xyzx.y < _1132.xyzx.y, _1182.xyzx.z < _1132.xyzx.z, _1182.xyzx.w < _1132.xyzx.w).xyz;
                _1021 = _1013.y && _1013.x;
                _1021 = _1013.z && _1021;
                if (_1021)
                {
                    _1070 = int(_1132.y) * int(_1123.z);
                    _1238 = (int(_1182.x) * int(_1132.y)) + int(_1182.y);
                    _1070 = (int(_1182.z) * _1070) + _1238;
                    _1070 = (int(_1123.x) * 243) + _1070;
                    _1109 = _APVResIndex.Load(_1070 * 4 + 0);
                }
                else
                {
                    _1109 = 4294967295u;
                }
                _1109 = _963 ? _1109 : 4294967295u;
            }
            else
            {
                _1109 = 4294967295u;
            }
            _1278 = int((int(_1109) != (-1)) ? 4294967295u : 0u);
            _1238 = ~_1278;
            if (_1278 != 0)
            {
                _1290.x = _1109 >> 28u;
                _1109 &= 268435455u;
                _891 = float(_1109);
                _1301.x = _891 * _RcpPoolDim_XY.w;
                _1053.z = floor(_1301.x);
                _1301.x = _PoolDim_MinBrickSize.y * _PoolDim_MinBrickSize.x;
                _891 = ((-_1053.z) * _1301.x) + _891;
                _1301.x = _891 * _RcpPoolDim_XY.x;
                _1053.y = floor(_1301.x);
                _891 = ((-_1053.y) * _PoolDim_MinBrickSize.x) + _891;
                _1053.x = floor(_891);
                _891 = float(_1290.x);
                _891 *= 1.58496248722076416015625f;
                _891 = exp2(_891);
                _891 *= _PoolDim_MinBrickSize.w;
                _750 /= _891.xxx;
                _750 = frac(_750);
                _1362 = _1053.xyz + 0.5f.xxx;
                _750 = (_750 * 3.0f.xxx) + _1362;
                _750 *= _RcpPoolDim_XY.xyz;
                _1021 = int(_EntryCount_X_XY_LeakReduction.z) == 2;
                if (_1021)
                {
                    _1362 = (_750 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    float3 _1393 = frac(_1362.yzx);
                    _1053 = float4(_1393.x, _1393.y, _1393.z, _1053.w);
                    uint3 _1398 = uint3(int3(_1362));
                    _1132 = uint4(_1398.x, _1398.y, _1398.z, _1132.w);
                    _1132.w = 0u;
                    _891 = _APVResValidity.Load(int4(int3(_1132.xyz), int(_1132.w))).x;
                    _1290.x = uint(_Offset_LayerCount.w);
                    _1418.x = int(_1290.x) == 1;
                    _1301.x = _891 * 255.0f;
                    _1429.x = uint(_1301.x);
                    _1434 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                    _1434 = int(uint(_1434) | _ProbeVolumeLayerMask.z);
                    _1434 = int(uint(_1434) | _ProbeVolumeLayerMask.w);
                    _1434 = int(uint(_1434) & asuint(unity_RenderingLayer.x));
                    float _1471;
                    if (_1434 != 0)
                    {
                        _1471 = unity_RenderingLayer.x;
                    }
                    else
                    {
                        _1471 = asfloat(-1);
                    }
                    _1468 = _1471;
                    _1480 = int4(asuint(_1468.xxxx) & _ProbeVolumeLayerMask);
                    _1468 = (_1480.x != 0) ? _891 : 0.0f;
                    uint3 _1501 = asuint(_891.xxx) >> uint3(8u, 16u, 24u);
                    _1123 = uint4(_1501.x, _1501.y, _1501.z, _1123.w);
                    _891 = asfloat(asuint(_1468) | _1123.x);
                    _891 = (_1480.y != 0) ? _891 : _1468;
                    _1468 = asfloat(_1123.y | asuint(_891));
                    _891 = (_1480.z != 0) ? _1468 : _891;
                    _1468 = asfloat(_1123.z | asuint(_891));
                    _891 = (_1480.w != 0) ? _1468 : _891;
                    _1109 = asuint(_891) & 255u;
                    uint _1546;
                    if (_1418.x)
                    {
                        _1546 = _1429.x;
                    }
                    else
                    {
                        _1546 = _1109;
                    }
                    _1109 = _1546;
                    _1290.x = _AntiLeakData.Load(_1109 * 4 + 0);
                    _1132 = _1290.xxxx & uint4(4u, 2u, 32u, 16u);
                    _764 = float4(_1132);
                    _764 = min(_764, 1.0f.xxxx);
                    _1301 = (_764.yw * _1053.zx) + (-_1053.zx);
                    float2 _1587 = _764.xz + _1301;
                    _1583 = float3(_1587.x, _1587.y, _1583.z);
                    _1429 = _1290.xx & uint2(256u, 128u);
                    _1301 = float2(_1429);
                    _1301 = min(_1301, 1.0f.xx);
                    _1468 = (_1301.y * _1053.y) + (-_1053.y);
                    _1583.z = _1468 + _1301.x;
                    _1583 = (_1583 * _RcpPoolDim_XY.xyz) + _750;
                    _764 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1583, 0.0f).wxyz;
                    _728 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1583, 0.0f);
                    _1637 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1583, 0.0f);
                    _1646 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzw.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzw.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzw.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzw.w).xy;
                    if (_1646.x)
                    {
                        _1657 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1583, 0.0f);
                    }
                    else
                    {
                        _1657.x = 0.0f;
                        _1657.y = 0.0f;
                        _1657.z = 0.0f;
                        _1657.w = 0.0f;
                    }
                    if (_1646.y)
                    {
                        _1583 = (_1583 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                        uint3 _1681 = uint3(int3(_1583));
                        _1123 = uint4(_1681.x, _1681.y, _1681.z, _1123.w);
                        _1123.w = 0u;
                        _1468 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_1123.xyz), int(_1123.w))).x;
                        _1468 *= 255.0f;
                        _1697 = uint(_1468);
                        _1700 = int(_1697) == 255;
                        _1583 = float3(asfloat(_SkyPrecomputedDirections.Load(_1697 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_1697 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_1697 * 12 + 8)));
                        float3 _1725;
                        if (_1700)
                        {
                            _1725 = 0.0f.xxx;
                        }
                        else
                        {
                            _1725 = _1583;
                        }
                        _1583 = _1725;
                    }
                    else
                    {
                        _1583.x = 0.0f;
                        _1583.y = 0.0f;
                        _1583.z = 0.0f;
                    }
                    _1021 = int(_1109) != 255;
                    if (_1021)
                    {
                        uint _1742 = _1290.x;
                        int _1745 = 1;
                        int _1746 = 2;
                        uint _1748 = _1290.x;
                        int _1751 = 4;
                        int _1752 = 2;
                        uint _1754 = _1290.x;
                        int _1757 = 7;
                        int _1758 = 2;
                        uint _1760 = _1290.x;
                        int _1763 = 10;
                        int _1764 = 2;
                        _1741 = uint4(_14(_1742, _1745, _1746), _14(_1748, _1751, _1752), _14(_1754, _1757, _1758), _14(_1760, _1763, _1764));
                        uint3 _1772 = _1290.xxx & uint3(1u, 8u, 64u);
                        _1767 = uint4(_1772.x, _1772.y, _1772.z, _1767.w);
                        float3 _1778 = float3(_1767.xyz);
                        _1775 = float4(_1778.x, _1778.y, _1778.z, _1775.w);
                        _1781 = int4(_1741) + int4(-1, -1, -1, -1);
                        _1786 = float4(_1781);
                        _891 = (_1786.x * _1053.z) + _1775.x;
                        float2 _1799 = min(_1775.yz, 1.0f.xx);
                        _1775 = float4(_1799.x, _1799.y, _1775.z, _1775.w);
                        float2 _1809 = (_1786.yz * _1053.xy) + _1775.xy;
                        _1786 = float4(_1809.x, _1809.y, _1786.z, _1786.w);
                        _891 *= _1786.x;
                        _1775.x = _1786.y * _891;
                        _1821 = _1290.xxxx >> uint4(9u, 9u, 18u, 18u);
                        uint _1829 = _1290.x;
                        int _1832 = 13;
                        int _1833 = 2;
                        uint _1836 = _1290.x;
                        int _1839 = 16;
                        int _1840 = 2;
                        uint _1842 = _1290.x;
                        int _1845 = 9;
                        int _1846 = 1;
                        uint _1849 = _1290.x;
                        int _1852 = 19;
                        int _1853 = 2;
                        _1828 = uint4(_14(_1829, _1832, _1833), _14(_1836, _1839, _1840), _14(_1842, _1845, _1846), _14(_1849, _1852, _1853));
                        _1468 = float(_1828.z);
                        _1468 = (_1786.w * _1053.z) + _1468;
                        _1866 = _1821 & uint4(8u, 64u, 8u, 64u);
                        _1870 = float4(_1866);
                        _1870 = min(_1870, 1.0f.xxxx);
                        int3 _1879 = int3(_1828.xyw) + int3(-1, -1, -1);
                        _1781 = int4(_1879.x, _1781.y, _1879.y, _1879.z);
                        float3 _1884 = float3(_1781.xzw);
                        _1786 = float4(_1884.x, _1786.y, _1884.y, _1884.z);
                        float2 _1894 = (_1786.xz * _1053.xy) + _1870.xy;
                        _1786 = float4(_1894.x, _1786.y, _1894.y, _1786.w);
                        _1468 *= _1786.x;
                        _1775.y = _1786.z * _1468;
                        uint _1907 = _1290.x;
                        int _1910 = 22;
                        int _1911 = 2;
                        uint _1913 = _1290.x;
                        int _1916 = 25;
                        int _1917 = 2;
                        uint _1920 = _1290.x;
                        int _1923 = 18;
                        int _1924 = 1;
                        uint3 _1926 = uint3(_14(_1907, _1910, _1911), _14(_1913, _1916, _1917), _14(_1920, _1923, _1924));
                        _1828 = uint4(_1926.x, _1926.y, _1926.z, _1828.w);
                        _1362.x = float(_1828.z);
                        _1362.x = (_1786.w * _1053.z) + _1362.x;
                        int2 _1946 = int2(_1828.xy) + int2(-1, -1);
                        _1781 = int4(_1946.x, _1781.y, _1946.y, _1781.w);
                        float2 _1951 = float2(_1781.xz);
                        _1786 = float4(_1951.x, _1786.y, _1951.y, _1786.w);
                        float2 _1961 = (_1786.xz * _1053.xy) + _1870.zw;
                        _1786 = float4(_1961.x, _1786.y, _1961.y, _1786.w);
                        _1362.x *= _1786.x;
                        _1775.z = _1786.z * _1362.x;
                        _891 = (_891 * _1786.y) + _1775.y;
                        _891 = (_1362.x * _1786.z) + _891;
                        _891 = max(_891, 9.9999997473787516355514526367188e-05f);
                        _891 = 1.0f / _891;
                        float3 _1999 = _891.xxx * _1775.xyz;
                        _1786 = float4(_1999.x, _1999.y, _1999.z, _1786.w);
                        _2002 = _764.yzw * _1786.xxx;
                        _764.y = _728.w;
                        _764.z = _1637.w;
                        _2014 = _1786.xxx * _764.xyz;
                        _2020 = _728.xyz * _1786.xxx;
                        _2026 = _1637.xyz * _1786.xxx;
                        _1657 *= _1786.xxxx;
                        bool2 _2039 = bool4(_1786.yyzz.x != 0.0f.xxxx.x, _1786.yyzz.y != 0.0f.xxxx.y, _1786.yyzz.z != 0.0f.xxxx.z, _1786.yyzz.w != 0.0f.xxxx.w).xz;
                        _1418 = bool3(_2039.x, _1418.y, _2039.y);
                        if (_1418.x)
                        {
                            _1767 = _1821.yyyy & uint4(4u, 2u, 32u, 16u);
                            _1775 = float4(_1767);
                            _1775 = min(_1775, 1.0f.xxxx);
                            float2 _2061 = (_1775.yw * _1053.zx) + (-_1053.zx);
                            _1786 = float4(_2061.x, _1786.y, _1786.z, _2061.y);
                            float2 _2068 = _1786.xw + _1775.xz;
                            _1775 = float4(_2068.x, _2068.y, _1775.z, _1775.w);
                            uint2 _2073 = _1821.yy & uint2(256u, 128u);
                            _1741 = uint4(_2073.x, _1741.y, _1741.z, _2073.y);
                            float2 _2078 = float2(_1741.xw);
                            _1786 = float4(_2078.x, _1786.y, _1786.z, _2078.y);
                            float2 _2083 = min(_1786.xw, 1.0f.xx);
                            _1786 = float4(_2083.x, _1786.y, _1786.z, _2083.y);
                            _891 = (_1786.w * _1053.y) + (-_1053.y);
                            _1775.z = _891 + _1786.x;
                            float3 _2107 = (_1775.xyz * _RcpPoolDim_XY.xyz) + _750;
                            _1775 = float4(_2107.x, _2107.y, _2107.z, _1775.w);
                            _2110 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1775.xyz, 0.0f);
                            _1870 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1775.xyz, 0.0f);
                            _2123 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1775.xyz, 0.0f);
                            if (_1646.x)
                            {
                                _1775 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1775.xyz, 0.0f);
                            }
                            else
                            {
                                _1775.x = 0.0f;
                                _1775.y = 0.0f;
                                _1775.z = 0.0f;
                                _1775.w = 0.0f;
                            }
                            _2145.x = _2110.w;
                            _2145.y = _1870.w;
                            _2145.z = _2123.w;
                            _2002 = (_2110.xyz * _1786.yyy) + _2002;
                            _2014 = (_2145.xyz * _1786.yyy) + _2014;
                            _2020 = (_1870.xyz * _1786.yyy) + _2020;
                            _2026 = (_2123.xyz * _1786.yyy) + _2026;
                            _1657 = (_1775 * _1786.yyyy) + _1657;
                        }
                        if (_1418.z)
                        {
                            _1767 = _1821.wwww & uint4(4u, 2u, 32u, 16u);
                            _1775 = float4(_1767);
                            _1775 = min(_1775, 1.0f.xxxx);
                            float2 _2208 = (_1775.yw * _1053.zx) + (-_1053.zx);
                            _1362 = float3(_2208.x, _1362.y, _2208.y);
                            float2 _2215 = _1362.xz + _1775.xz;
                            _1775 = float4(_2215.x, _2215.y, _1775.z, _1775.w);
                            uint2 _2220 = _1821.ww & uint2(256u, 128u);
                            _1290 = uint3(_2220.x, _1290.y, _2220.y);
                            float2 _2225 = float2(_1290.xz);
                            _1362 = float3(_2225.x, _1362.y, _2225.y);
                            float2 _2230 = min(_1362.xz, 1.0f.xx);
                            _1362 = float3(_2230.x, _1362.y, _2230.y);
                            _891 = (_1362.z * _1053.y) + (-_1053.y);
                            _1775.z = _891 + _1362.x;
                            float3 _2254 = (_1775.xyz * _RcpPoolDim_XY.xyz) + _750;
                            _1053 = float4(_2254.x, _2254.y, _2254.z, _1053.w);
                            _1775 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1053.xyz, 0.0f);
                            _2145 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1053.xyz, 0.0f);
                            _2110 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1053.xyz, 0.0f);
                            if (_1646.x)
                            {
                                _1053 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1053.xyz, 0.0f);
                            }
                            else
                            {
                                _1053.x = 0.0f;
                                _1053.y = 0.0f;
                                _1053.z = 0.0f;
                                _1053.w = 0.0f;
                            }
                            _1870.x = _1775.w;
                            _1870.y = _2145.w;
                            _1870.z = _2110.w;
                            _2002 = (_1775.xyz * _1786.zzz) + _2002;
                            _2014 = (_1870.xyz * _1786.zzz) + _2014;
                            _2020 = (_2145.xyz * _1786.zzz) + _2020;
                            _2026 = (_2110.xyz * _1786.zzz) + _2026;
                            _1657 = (_1053 * _1786.zzzz) + _1657;
                        }
                    }
                    else
                    {
                        _2002 = _764.yzw;
                        _2014.x = _764.x;
                        _2014.y = _728.w;
                        _2014.z = _1637.w;
                        _2020 = _728.xyz;
                        _2026 = _1637.xyz;
                    }
                }
                else
                {
                    _1021 = int(_EntryCount_X_XY_LeakReduction.z) == 1;
                    if (_1021)
                    {
                        _1362 = (_750 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                        uint3 _2365 = uint3(int3(_1362));
                        _1132 = uint4(_2365.x, _2365.y, _2365.z, _1132.w);
                        _1132.w = 0u;
                        _891 = _APVResValidity.Load(int4(int3(_1132.xyz), int(_1132.w))).x;
                        _1063.x = uint(_Offset_LayerCount.w);
                        _1013.x = int(_1063.x) == 1;
                        _2387.x = _891 * 255.0f;
                        _2391 = uint(_2387.x);
                        _2396.x = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                        _2396.x = int(uint(_2396.x) | _ProbeVolumeLayerMask.z);
                        _2396.x = int(uint(_2396.x) | _ProbeVolumeLayerMask.w);
                        _2396.x = int(uint(_2396.x) & asuint(unity_RenderingLayer.x));
                        float _2433;
                        if (_2396.x != 0)
                        {
                            _2433 = unity_RenderingLayer.x;
                        }
                        else
                        {
                            _2433 = asfloat(-1);
                        }
                        _2429 = _2433;
                        _1480 = int4(asuint(_2429.xxxx) & _ProbeVolumeLayerMask);
                        _2429 = (_1480.x != 0) ? _891 : 0.0f;
                        uint3 _2456 = asuint(_891.xxx) >> uint3(8u, 16u, 24u);
                        _1741 = uint4(_2456.x, _2456.y, _2456.z, _1741.w);
                        _891 = asfloat(asuint(_2429) | _1741.x);
                        _891 = (_1480.y != 0) ? _891 : _2429;
                        _2429 = asfloat(_1741.y | asuint(_891));
                        _891 = (_1480.z != 0) ? _2429 : _891;
                        _2429 = asfloat(_1741.z | asuint(_891));
                        _891 = (_1480.w != 0) ? _2429 : _891;
                        _1109 = asuint(_891) & 255u;
                        _1109 = _1013.x ? _2391 : _1109;
                        _1013.x = int(_1109) != 255;
                        if (_1013.x)
                        {
                            _1362 = frac(_1362);
                            float3 _2516 = (-_1362) + 1.0f.xxx;
                            _1053 = float4(_2516.x, _2516.y, _2516.z, _1053.w);
                            _2387.z = _1053.y * _1053.x;
                            _2525 = _1053.z * _2387.z;
                            _1132 = _1109.xxxx & uint4(1u, 2u, 4u, 8u);
                            _180 = float(int(_1132.x));
                            _728 = _1362.xxyy * _1053.yyxx;
                            _1637 = _1053.zzzz * _728.yyww;
                            uint3 _2552 = min(_1132.yzw, uint3(1u, 1u, 1u));
                            _1741 = uint4(_2552.x, _2552.y, _2552.z, _1741.w);
                            _2555 = float3(int3(_1741.xyz));
                            _764 = _1637 * _2555.xxyy;
                            _1053.x = (_2525 * _180) + _764.y;
                            _1053.x = (_1637.w * _2555.y) + _1053.x;
                            _2387.x = _1362.y * _1362.x;
                            _2429 = _1053.z * _2387.x;
                            _2525 = _2555.z * _2429;
                            _1053.x = (_2429 * _2555.z) + _1053.x;
                            float2 _2607 = _1362.zz * _2387.xz;
                            _2387 = float3(_2607.x, _2607.y, _2387.z);
                            _2610 = _1109.xxxx & uint4(16u, 32u, 64u, 128u);
                            _2610 = min(_2610, uint4(1u, 1u, 1u, 1u));
                            _804 = float4(int4(_2610));
                            _891 = _804.x * _2387.y;
                            _1053.x = (_2387.y * _804.x) + _1053.x;
                            _728 = _1362.zzzz * _728;
                            _1786 = _804.yyzz * _728;
                            _1053.x = (_728.y * _804.y) + _1053.x;
                            _1053.x = (_728.w * _804.z) + _1053.x;
                            _2429 = _804.w * _2387.x;
                            _1053.x = (_2387.x * _804.w) + _1053.x;
                            _1053.x = max(_1053.x, 9.9999997473787516355514526367188e-05f);
                            _1053.x = 1.0f / _1053.x;
                            _764 *= _1053.xxxx;
                            _1362 = (_764.xyy * float3(1.0f, 0.0f, 0.0f)) + (-_1362);
                            _1362 = (_764.zwz * float3(0.0f, 1.0f, 0.0f)) + _1362;
                            _2387.x = _1053.x * _2525;
                            _1362 = (_2387.xxx * float3(1.0f, 1.0f, 0.0f)) + _1362;
                            _891 *= _1053.x;
                            _1362 = (_891.xxx * float3(0.0f, 0.0f, 1.0f)) + _1362;
                            _764 = _1053.xxxx * _1786;
                            _1362 = (_764.xyx * float3(1.0f, 0.0f, 1.0f)) + _1362;
                            _1362 = (_764.zww * float3(0.0f, 1.0f, 1.0f)) + _1362;
                            _1362 = (_2429.xxx * _1053.xxx) + _1362;
                            _750 = (_1362 * _RcpPoolDim_XY.xyz) + _750;
                        }
                    }
                    _764 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _750, 0.0f);
                    _728 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _750, 0.0f);
                    _1637 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _750, 0.0f);
                    bool2 _2770 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                    _1418 = bool3(_2770.x, _2770.y, _1418.z);
                    if (_1418.x)
                    {
                        _1657 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _750, 0.0f);
                    }
                    else
                    {
                        _1657.x = 0.0f;
                        _1657.y = 0.0f;
                        _1657.z = 0.0f;
                        _1657.w = 0.0f;
                    }
                    if (_1418.y)
                    {
                        _750 = (_750 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                        uint3 _2799 = uint3(int3(_750));
                        _1063 = uint4(_2799.x, _2799.y, _2799.z, _1063.w);
                        _1063.w = 0u;
                        _891 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_1063.xyz), int(_1063.w))).x;
                        _891 *= 255.0f;
                        _1109 = uint(_891);
                        _2816 = int(_1109) == 255;
                        _1362 = float3(asfloat(_SkyPrecomputedDirections.Load(_1109 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_1109 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_1109 * 12 + 8)));
                        float3 _2834;
                        if (_2816)
                        {
                            _2834 = 0.0f.xxx;
                        }
                        else
                        {
                            _2834 = _1362;
                        }
                        _1583 = _2834;
                    }
                    else
                    {
                        _1583.x = 0.0f;
                        _1583.y = 0.0f;
                        _1583.z = 0.0f;
                    }
                    _2002 = _764.xyz;
                    _2014.x = _764.w;
                    _2014.y = _728.w;
                    _2014.z = _1637.w;
                    _2020 = _728.xyz;
                    _2026 = _1637.xyz;
                }
            }
            else
            {
                _2002.x = 0.0f;
                _2002.y = 0.0f;
                _2002.z = 0.0f;
                _2014.x = 0.0f;
                _2014.y = 0.0f;
                _2014.z = 0.0f;
                _2020.x = 0.0f;
                _2020.y = 0.0f;
                _2020.z = 0.0f;
                _2026.x = 0.0f;
                _2026.y = 0.0f;
                _2026.z = 0.0f;
                _1657.x = 0.0f;
                _1657.y = 0.0f;
                _1657.z = 0.0f;
                _1657.w = 0.0f;
                _1583.x = 0.0f;
                _1583.y = 0.0f;
                _1583.z = 0.0f;
            }
            _1021 = _1238 != (-1);
            if (_1021)
            {
                _2555 = _2014 + (-0.5f).xxx;
                float3 _2889 = _2002 * 4.0f.xxx;
                _2886 = float4(_2889.x, _2889.y, _2889.z, _2886.w);
                _2555 *= _2886.xxx;
                _2896 = _2020 + (-0.5f).xxx;
                float3 _2902 = _2886.yyy * _2896;
                _2886 = float4(_2902.x, _2902.y, _2886.z, _2902.z);
                _2896 = _2026 + (-0.5f).xxx;
                _2896 = _2886.zzz * _2896;
                float3 _2913;
                if (_1278 != 0)
                {
                    _2913 = _2555;
                }
                else
                {
                    _2913 = _2014;
                }
                _2014 = _2913;
                float3 _2922;
                if (_1278 != 0)
                {
                    _2922 = _2886.xyw;
                }
                else
                {
                    _2922 = _2020;
                }
                _2020 = _2922;
                float3 _2932;
                if (_1278 != 0)
                {
                    _2932 = _2896;
                }
                else
                {
                    _2932 = _2026;
                }
                _2026 = _2932;
                _2014.x = dot(_2014, _142.xyz);
                _2014.y = dot(_2020, _142.xyz);
                _2014.z = dot(_2026, _142.xyz);
                _750 = _2002 + _2014;
                float3 _2961 = _142.xyz * 0.48860251903533935546875f.xxx;
                _764 = float4(_764.x, _2961.x, _2961.y, _2961.z);
                _764.x = 0.2820948064327239990234375f;
                _891 = dot(_764, _1657);
                _891 *= _FrameIndex_Weights.z;
                _2973 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                _2979 = dot(_1583, _1583);
                _1646.x = _2979 < 0.20000000298023223876953125f;
                _2979 = rsqrt(_2979);
                _764 = _2979.xxxx * _1583.xyzz;
                float4 _2996;
                if (_1646.x)
                {
                    _2996 = _142.xyzz;
                }
                else
                {
                    _2996 = _764;
                }
                _764 = _2996;
                float4 _3006;
                if (_2973.y)
                {
                    _3006 = _764;
                }
                else
                {
                    _3006 = _142.xyzz;
                }
                _764 = _3006;
                _728 = float4(_764.xyw.x, _764.xyw.y, _764.xyw.z, _728.w);
                _728.w = 1.0f;
                _2002.x = dot(unity_SHAr, _728);
                _2002.y = dot(unity_SHAg, _728);
                _2002.z = dot(unity_SHAb, _728);
                _385 = _764.ywzx * _764;
                _2014.x = dot(unity_SHBr, _385);
                _2014.y = dot(unity_SHBg, _385);
                _2014.z = dot(unity_SHBb, _385);
                _180 = _728.y * _728.y;
                _180 = (_728.x * _728.x) + (-_180);
                _2014 = (unity_SHC.xyz * _180.xxx) + _2014;
                _2002 += _2014;
                _1362 = (_891.xxx * _2002) + _750;
                float3 _3088;
                if (_2973.x)
                {
                    _3088 = _1362;
                }
                else
                {
                    _3088 = _750;
                }
                _750 = _3088;
                _750 *= _FrameIndex_Weights.yyy;
            }
            else
            {
                _142.w = 1.0f;
                _2002.x = dot(unity_SHAr, _142);
                _2002.y = dot(unity_SHAg, _142);
                _2002.z = dot(unity_SHAb, _142);
                _385 = _142.yzzx * _142.xyzz;
                _2014.x = dot(unity_SHBr, _385);
                _2014.y = dot(unity_SHBg, _385);
                _2014.z = dot(unity_SHBb, _385);
                _180 = _142.y * _142.y;
                _180 = (_142.x * _142.x) + (-_180);
                _2014 = (unity_SHC.xyz * _180.xxx) + _2014;
                _3158 = _2002 + _2014;
                _750 = _3158;
            }
            _2002 = _750;
        }
        else
        {
            _142.w = 1.0f;
            _2014.x = dot(unity_SHAr, _142);
            _2014.y = dot(unity_SHAg, _142);
            _2014.z = dot(unity_SHAb, _142);
            _385 = _142.yzzx * _142.xyzz;
            _2020.x = dot(unity_SHBr, _385);
            _2020.y = dot(unity_SHBg, _385);
            _2020.z = dot(unity_SHBb, _385);
            _180 = _142.y * _142.y;
            _180 = (_142.x * _142.x) + (-_180);
            _2020 = (unity_SHC.xyz * _180.xxx) + _2020;
            _2002 = _2014 + _2020;
        }
    }
    else
    {
        _2002.x = 0.0f;
        _2002.y = 0.0f;
        _2002.z = 0.0f;
    }
    float3 _3229 = float3(_743.xy, _743.z);
    _3237 = RecoveredShadow(_3229.xy,_3229.z);
    _180 = (-_MainLightShadowParams.x) + 1.0f;
    _180 = (_3237 * _MainLightShadowParams.x) + _180;
    _3259 = 0.0f >= _743.z;
    _3263 = _743.z >= 1.0f;
    _3259 = _3263 || _3259;
    _180 = _3259 ? 1.0f : _180;
    _743 = vs_TEXCOORD1 + (-_WorldSpaceCameraPos);
    _891 = dot(_743, _743);
    _891 = (_891 * _MainLightShadowParams.z) + _MainLightShadowParams.w;
    _891 = clamp(_891, 0.0f, 1.0f);
    _593 = (-_180) + 1.0f;
    _180 = (_891 * _593) + _180;
    _1070 = int(_VirtualLightIndex);
    
    float3 bodyKey = normalize(lerp(_VirtualLightDir[_1070], _VirtualLightDir[2], _DollDayFill));
    _750 = 1.0f.xxx + (-_VirtualLightColor[_1070]);
    _750 = (float3(float3(_ToggleIgnoreLightColor, _ToggleIgnoreLightColor, _ToggleIgnoreLightColor)) * _750) + _VirtualLightColor[_1070];
    _593 = dot(_142.xyz, bodyKey);
    _3331 = dot(_562, _576);
    _3335 = dot(_142.xyz, _576);
    float4 _3341;
    if (_381)
    {
        _3341 = _ShadeThresholdVec0;
    }
    else
    {
        _3341 = _ShadeThresholdVec1;
    }
    _385 = _3341;
    _3350 = dot(_385, asfloat(_410[_398]));
    float4 _3359;
    if (_381)
    {
        _3359 = _ShadeSharpnessVec0;
    }
    else
    {
        _3359 = _ShadeSharpnessVec1;
    }
    _385 = _3359;
    _3369 = dot(_385, asfloat(_410[_398]));
    _2979 = (_3335 * 0.769999980926513671875f) + _593;
    _3382 = (_161.y * 1.545454502105712890625f) + (-0.515151500701904296875f);
    _3335 = _3382 * _3382;
    _3392 = _3382 * _3335;
    _3396 = min(abs(_3382), 1.0f);
    _3382 = ((-_3335) * _3382) + _3382;
    _3382 = (_3396 * _3382) + _3392;
    _3335 = (-_3350) + _2979;
    _3335 = min(_3335, 1.0f);
    _3335 = (-_3382) + _3335;
    
    _3335 = (_3335 - .5 / max(.001, _3369)) * min(_3369, 9.0) + .5;
    _3335 = clamp(_3335, 0.0f, 1.0f);
    _757.x = (_2979 * 0.5f) + 0.5f;
    _3369 = _757.x + (-0.4000000059604644775390625f);
    _3369 *= 4.999999523162841796875f;
    _3369 = clamp(_3369, 0.0f, 1.0f);
    _3392 = (_3369 * (-2.0f)) + 3.0f;
    _3369 *= _3369;
    _3396 = _180 + 0.00048828125f;
    _3396 = clamp(_3396, 0.0f, 1.0f);
    _757.x = (_3392 * _3369) + (-0.20000000298023223876953125f);
    _757.x = (_3396 * _757.x) + 0.20000000298023223876953125f;
    float4 _3464;
    if (_381)
    {
        _3464 = _ReceiveShadowThresholdVec0;
    }
    else
    {
        _3464 = _ReceiveShadowThresholdVec1;
    }
    _385 = _3464;
    _3369 = dot(_385, asfloat(_410[_398]));
    _3369 = (-_3369) + _757.x;
    _3369 = min(_3369, 1.0f);
    _3369 = (-_3382) + _3369;
    _3369 *= min(_ReceiveShadowSharpness, 6.0);
    _3369 = clamp(_3369, 0.0f, 1.0f);
    _3335 *= _3369;
    if (_542)
    {
        _2002 *= float3(float3(_EnvLightStrength, _EnvLightStrength, _EnvLightStrength));
    }
    else
    {
        _2002.x = 0.0f;
        _2002.y = 0.0f;
        _2002.z = 0.0f;
    }
    _189 = ((-_629) * _601) + _189;
    _189 = (_3335.xxx * _189) + _722.xyz;
    float4 _3534;
    if (_381)
    {
        _3534 = _RimLitThresholdVec0;
    }
    else
    {
        _3534 = _RimLitThresholdVec1;
    }
    _385 = _3534;
    _601.x = dot(_385, asfloat(_410[_398]));
    if (_378 != 0)
    {
        _542 = _378 != 1;
        if (_542)
        {
            _542 = _378 != 2;
            if (_542)
            {
                int4 _3568 = _378.xxxx;
                _171 = bool4(_3568.x == int4(3, 4, 5, 6).x, _3568.y == int4(3, 4, 5, 6).y, _3568.z == int4(3, 4, 5, 6).z, _3568.w == int4(3, 4, 5, 6).w);
                float3 _3573;
                if (_171.w)
                {
                    _3573 = _RimLitColor6.xyz;
                }
                else
                {
                    _3573 = _RimLitColor7.xyz;
                }
                _3570 = _3573;
                float3 _3588;
                if (_171.z)
                {
                    _3588 = _RimLitColor5.xyz;
                }
                else
                {
                    _3588 = _3570;
                }
                _3570 = _3588;
                float3 _3600;
                if (_171.y)
                {
                    _3600 = _RimLitColor4.xyz;
                }
                else
                {
                    _3600 = _3570;
                }
                _3570 = _3600;
                float3 _3612;
                if (_171.x)
                {
                    _3612 = _RimLitColor3.xyz;
                }
                else
                {
                    _3612 = _3570;
                }
                _3570 = _3612;
            }
            else
            {
                _3570 = _RimLitColor2.xyz;
            }
        }
        else
        {
            _3570 = _RimLitColor1.xyz;
        }
    }
    else
    {
        _3570 = _RimLitColor0.xyz;
    }
    float4 _3638;
    if (_381)
    {
        _3638 = _RimLitStrengthVec0;
    }
    else
    {
        _3638 = _RimLitStrengthVec1;
    }
    _385 = _3638;
    _722.x = dot(_385, asfloat(_410[_398]));
    float4 _3658;
    if (_381)
    {
        _3658 = _RimShadeThresholdVec0;
    }
    else
    {
        _3658 = _RimShadeThresholdVec1;
    }
    _385 = _3658;
    _3669 = dot(_385, asfloat(_410[_398]));
    if (_378 != 0)
    {
        _542 = _378 != 1;
        if (_542)
        {
            _542 = _378 != 2;
            if (_542)
            {
                int4 _3692 = _378.xxxx;
                _171 = bool4(_3692.x == int4(3, 4, 5, 6).x, _3692.y == int4(3, 4, 5, 6).y, _3692.z == int4(3, 4, 5, 6).z, _3692.w == int4(3, 4, 5, 6).w);
                float3 _3696;
                if (_171.w)
                {
                    _3696 = _RimShadeColor6.xyz;
                }
                else
                {
                    _3696 = _RimShadeColor7.xyz;
                }
                _2014 = _3696;
                float3 _3711;
                if (_171.z)
                {
                    _3711 = _RimShadeColor5.xyz;
                }
                else
                {
                    _3711 = _2014;
                }
                _2014 = _3711;
                float3 _3723;
                if (_171.y)
                {
                    _3723 = _RimShadeColor4.xyz;
                }
                else
                {
                    _3723 = _2014;
                }
                _2014 = _3723;
                float3 _3735;
                if (_171.x)
                {
                    _3735 = _RimShadeColor3.xyz;
                }
                else
                {
                    _3735 = _2014;
                }
                _2014 = _3735;
            }
            else
            {
                _2014 = _RimShadeColor2.xyz;
            }
        }
        else
        {
            _2014 = _RimShadeColor1.xyz;
        }
    }
    else
    {
        _2014 = _RimShadeColor0.xyz;
    }
    float4 _3761;
    if (_381)
    {
        _3761 = _RimShadeStrengthVec0;
    }
    else
    {
        _3761 = _RimShadeStrengthVec1;
    }
    _385 = _3761;
    _3772 = dot(_385, asfloat(_410[_398]));
    float4 _3781;
    if (_381)
    {
        _3781 = _RimWidthVec0;
    }
    else
    {
        _3781 = _RimWidthVec1;
    }
    _385 = _3781;
    _3396 = dot(_385, asfloat(_410[_398]));
    float4 _3800;
    if (_381)
    {
        _3800 = _RimEdgeSoftnessVec0;
    }
    else
    {
        _3800 = _RimEdgeSoftnessVec1;
    }
    _385 = _3800;
    _3811 = dot(_385, asfloat(_410[_398]));
    float4 _3820;
    if (_381)
    {
        _3820 = _RimIntensityVec0;
    }
    else
    {
        _3820 = _RimIntensityVec1;
    }
    _385 = _3820;
    _3830 = dot(_385, asfloat(_410[_398]));
    _2020.x = max(_ModelScale, 6.103515625e-05f);
    _2020.x = 1.0f / _2020.x;
    _3396 *= 0.0005000000237487256526947021484375f;
    _517 = _3396 * _ScaledScreenParams.y;
    _3854 = unity_OrthoParams.w == 0.0f;
    _517 *= transpose(unity_CameraProjection)[1].y;
    _3862 = _517.xx * float2(0.414200007915496826171875f, 0.625199973583221435546875f);
    float _3870;
    if (_3854)
    {
        _3870 = _3862.x;
    }
    else
    {
        _3870 = _3862.y;
    }
    _517 = _3870;
    _3862.x = (_ZBufferParams.z * _57.z) + _ZBufferParams.w;
    _3862.x = 1.0f / _3862.x;
    _3892 = unity_OrthoParams.w != 0.0f;
    _757.x = (-_ProjectionParams.y) + _ProjectionParams.z;
    _1362.x = ((-_757.x) * _57.z) + _ProjectionParams.z;
    float _3914;
    if (_3892)
    {
        _3914 = _1362.x;
    }
    else
    {
        _3914 = _3862.x;
    }
    _3862.x = _3914;
    _1362.x = _2020.x * _3862.x;
    _1362.x = rsqrt(_1362.x);
    _517 *= _1362.x;
    _517 *= 10.0f;
    _576.x = _562.z * _576.x;
    _576.x = (_576.z * _562.x) + (-_576.x);
    _3957 = int((0.0f < _576.x) ? 4294967295u : 0u);
    _3963 = int((_576.x < 0.0f) ? 4294967295u : 0u);
    _3957 += (-_3963);
    _1362.x = float(_3957);
    _1053.x = (_1362.x * _517) + _57.x;
    _1053.y = _57.y;
    float2 _3989 = _1053.xy + (-0.5f).xx;
    _1362 = float3(_3989.x, _3989.y, _1362.z);
    float2 _3996 = _ScaledScreenParams.xy + (-1.0f).xx;
    _1053 = float4(_3996.x, _3996.y, _1053.z, _1053.w);
    float2 _4002 = max(_1362.xy, 0.0f.xx);
    _1362 = float3(_4002.x, _4002.y, _1362.z);
    float2 _4009 = min(_1053.xy, _1362.xy);
    _1362 = float3(_4009.x, _4009.y, _1362.z);
    uint2 _4014 = uint2(_1362.xy);
    _1132 = uint4(_4014.x, _4014.y, _1132.z, _1132.w);
    _1132.z = 0u;
    _1132.w = 0u;
    _517 = _CameraDepthTexture.Load(int3(int2(_1132.xy), int(_1132.w))).x;
    _1362.x = (_ZBufferParams.z * _517) + _ZBufferParams.w;
    _1362.x = 1.0f / _1362.x;
    _517 = ((-_757.x) * _517) + _ProjectionParams.z;
    float _4050;
    if (_3892)
    {
        _4050 = _517;
    }
    else
    {
        _4050 = _1362.x;
    }
    _517 = _4050;
    _517 = (-_3862.x) + _517;
    _517 = (_517 * _2020.x) + (-0.119999997317790985107421875f);
    _517 *= 16.66666412353515625f;
    _517 = clamp(_517, 0.0f, 1.0f);
    _3862.x = (_517 * (-2.0f)) + 3.0f;
    _517 *= _517;
    _517 *= _3862.x;
    _576.x = (-_3331) + 1.0f;
    _576.x = max(_576.x, 0.00999999977648258209228515625f);
    _4094 = max(_3811, 0.00999999977648258209228515625f);
    _576.x = log2(_576.x);
    _576.x *= _4094;
    _576.x = exp2(_576.x);
    _576.x = _517 * _576.x;
    _576.x = min(_576.x, 1.0f);
    _576.x = _161.x * _576.x;
    _4094 = _601.x * _722.x;
    _4094 *= _576.x;
    _2020 = _3570 * _4094.xxx;
    _722.x = _3669 * _3772;
    _576.x *= _722.x;
    float3 _4151 = _2014 * _576.xxx;
    _722 = float4(_4151.x, _722.y, _4151.y, _4151.z);
    float4 _4165 = float4(_ToggleIgnoreNormalUnmapInRim, _ToggleSpecular, _ToggleIgnoreNormalUnmapInRim, _ToggleSpecular);
    _4154 = bool4(0.0f.xxxx.x < _4165.x, 0.0f.xxxx.y < _4165.y, 0.0f.xxxx.z < _4165.z, 0.0f.xxxx.w < _4165.w).xy;
    _562.x = dot(_562, bodyKey);
    float _4176;
    if (_4154.x)
    {
        _4176 = _562.x;
    }
    else
    {
        _4176 = _2979;
    }
    _562.x = _4176;
    _562.x = (-_3350) + _562.x;
    _562.x = min(_562.x, 1.0f);
    _562.x = (-_3382) + _562.x;
    _562.x *= _RimBlendSharpness;
    _562.x = clamp(_562.x, 0.0f, 1.0f);
    _4212 = _3369 * _562.x;
    _576 = (_4094.xxx * _3570) + (-_722.xzw);
    _576 = (_4212.xxx * _576) + _722.xzw;
    _517 = _180 * _593;
    _517 = clamp(_517, 0.0f, 1.0f);
    _3570 = _517.xxx * _750;
    _757 = ((-_750) * _517.xxx) + 1.0f.xxx;
    _757 = (_ToggleIgnoreMainLightInRim.xxx * _757) + _3570;
    _757 = _576 * _757;
    _542 = 0.0f < _ToggleInvSpecular;
    if (_542)
    {
        _517 = (-_3331) + 1.0f;
        _517 = clamp(_517, 0.0f, 1.0f);
        _180 = _601.x + (-_3669);
        _180 = (_3335 * _180) + _3669;
        _593 = _517 * _517;
        _593 *= _593;
        _4154.x = _593 >= _180;
        _180 = float(_4154.x);
        float4 _4294;
        if (_381)
        {
            _4294 = _InvSpecExpVec0;
        }
        else
        {
            _4294 = _InvSpecExpVec1;
        }
        _385 = _4294;
        _593 = dot(_385, asfloat(_410[_398]));
        float4 _4313;
        if (_381)
        {
            _4313 = _InvSpecThresholdVec0;
        }
        else
        {
            _4313 = _InvSpecThresholdVec1;
        }
        _385 = _4313;
        _3331 = dot(_385, asfloat(_410[_398]));
        float4 _4332;
        if (_381)
        {
            _4332 = _InvSpecSharpnessVec0;
        }
        else
        {
            _4332 = _InvSpecSharpnessVec1;
        }
        _385 = _4332;
        _4343 = dot(_385, asfloat(_410[_398]));
        float4 _4352;
        if (_381)
        {
            _4352 = _InvSpecStrengthVec0;
        }
        else
        {
            _4352 = _InvSpecStrengthVec1;
        }
        _385 = _4352;
        _601.x = dot(_385, asfloat(_410[_398]));
        if (_378 != 0)
        {
            _4154.x = _378 != 1;
            if (_4154.x)
            {
                _4154.x = _378 != 2;
                if (_4154.x)
                {
                    int4 _4390 = _378.xxxx;
                    _171 = bool4(_4390.x == int4(3, 4, 5, 6).x, _4390.y == int4(3, 4, 5, 6).y, _4390.z == int4(3, 4, 5, 6).z, _4390.w == int4(3, 4, 5, 6).w);
                    float3 _4394;
                    if (_171.w)
                    {
                        _4394 = _InvSpecColor6.xyz;
                    }
                    else
                    {
                        _4394 = _InvSpecColor7.xyz;
                    }
                    _3570 = _4394;
                    float3 _4409;
                    if (_171.z)
                    {
                        _4409 = _InvSpecColor5.xyz;
                    }
                    else
                    {
                        _4409 = _3570;
                    }
                    _3570 = _4409;
                    float3 _4421;
                    if (_171.y)
                    {
                        _4421 = _InvSpecColor4.xyz;
                    }
                    else
                    {
                        _4421 = _3570;
                    }
                    _3570 = _4421;
                    float3 _4433;
                    if (_171.x)
                    {
                        _4433 = _InvSpecColor3.xyz;
                    }
                    else
                    {
                        _4433 = _3570;
                    }
                    _3570 = _4433;
                }
                else
                {
                    _3570 = _InvSpecColor2.xyz;
                }
            }
            else
            {
                _3570 = _InvSpecColor1.xyz;
            }
        }
        else
        {
            _3570 = _InvSpecColor0.xyz;
        }
        _3669 = log2(_517);
        _593 *= _3669;
        _593 = exp2(_593);
        _593 = (_593 * _161.z) + (-_3331);
        _593 = _4343 * _593;
        _593 = clamp(_593, 0.0f, 1.0f);
        _517 = ((-_180) * _161.x) + 1.0f;
        _517 *= _593;
        _161.x = _517 * _601.x;
        _601 = _3570 * _161.xxx;
        _601 *= _ToggleInvSpecular.xxx;
    }
    else
    {
        _601.x = 0.0f;
        _601.y = 0.0f;
        _601.z = 0.0f;
    }
    if (_4154.y)
    {
        _2014 = (vs_TEXCOORD4 * _567.xxx) + vs_TEXCOORD6;
        _161.x = dot(_2014, _2014);
        _161.x = max(_161.x, 6.103515625e-05f);
        _161.x = rsqrt(_161.x);
        _2014 = _161.xxx * _2014;
        _161.x = dot(_142.xyz, _2014);
        _161.x = clamp(_161.x, 0.0f, 1.0f);
        float4 _4541;
        if (_381)
        {
            _4541 = _SpecExpVec0;
        }
        else
        {
            _4541 = _SpecExpVec1;
        }
        _385 = _4541;
        _180 = dot(_385, asfloat(_410[_398]));
        float4 _4560;
        if (_381)
        {
            _4560 = _SpecThresholdVec0;
        }
        else
        {
            _4560 = _SpecThresholdVec1;
        }
        _385 = _4560;
        _567 = dot(_385, asfloat(_410[_398]));
        float4 _4579;
        if (_381)
        {
            _4579 = _SpecSharpnessVec0;
        }
        else
        {
            _4579 = _SpecSharpnessVec1;
        }
        _385 = _4579;
        _593 = dot(_385, asfloat(_410[_398]));
        float4 _4598;
        if (_381)
        {
            _4598 = _SpecStrengthVec0;
        }
        else
        {
            _4598 = _SpecStrengthVec1;
        }
        _385 = _4598;
        _3331 = dot(_385, asfloat(_410[_398]));
        if (_378 != 0)
        {
            _542 = _378 != 1;
            if (_542)
            {
                _542 = _378 != 2;
                if (_542)
                {
                    int4 _4631 = _378.xxxx;
                    _171 = bool4(_4631.x == int4(3, 4, 5, 6).x, _4631.y == int4(3, 4, 5, 6).y, _4631.z == int4(3, 4, 5, 6).z, _4631.w == int4(3, 4, 5, 6).w);
                    float3 _4635;
                    if (_171.w)
                    {
                        _4635 = _SpecColor6.xyz;
                    }
                    else
                    {
                        _4635 = _SpecColor7.xyz;
                    }
                    _2014 = _4635;
                    float3 _4650;
                    if (_171.z)
                    {
                        _4650 = _SpecColor5.xyz;
                    }
                    else
                    {
                        _4650 = _2014;
                    }
                    _2014 = _4650;
                    float3 _4662;
                    if (_171.y)
                    {
                        _4662 = _SpecColor4.xyz;
                    }
                    else
                    {
                        _4662 = _2014;
                    }
                    _2014 = _4662;
                    float3 _4674;
                    if (_171.x)
                    {
                        _4674 = _SpecColor3.xyz;
                    }
                    else
                    {
                        _4674 = _2014;
                    }
                    _2014 = _4674;
                }
                else
                {
                    _2014 = _SpecColor2.xyz;
                }
            }
            else
            {
                _2014 = _SpecColor1.xyz;
            }
        }
        else
        {
            _2014 = _SpecColor0.xyz;
        }
        _161.x = log2(_161.x);
        _161.x *= _180;
        _161.x = exp2(_161.x);
        _161.x = (_161.x * _161.z) + (-_567);
        _161.x = _593 * _161.x;
        _161.x = clamp(_161.x, 0.0f, 1.0f);
        _161.x *= _ToggleSpecular;
        _2014 = _3331.xxx * _2014;
        _2014 = _750 * _2014;
        _2014 *= float3(float3(_ToggleSpecular, _ToggleSpecular, _ToggleSpecular));
    }
    else
    {
        _2014.x = 0.0f;
        _2014.y = 0.0f;
        _2014.z = 0.0f;
        _161.x = 0.0f;
    }
    _378 = _4765;
    _841 = max(_4761, _4766);
    _841 = int(uint(_841) & 1u);
    _4772 = 0 - _841;
    _378 = (_378 != 0) ? _4772 : _841;
    _4780 = 0 < _378;
    float2 _4785;
    if (_4780)
    {
        _4785 = _ScaledScreenParams.yx;
    }
    else
    {
        _4785 = _ScaledScreenParams.xy;
    }
    _3862 = _4785;
    _3862 = 1.0f.xx / float2(_3862);
    float2 _4804 = _3862 * _57.xy;
    _1053 = float4(_4804.x, _4804.y, _1053.z, _1053.w);
    _74.x = (_1053.y * _ScaleBiasRt.x) + _ScaleBiasRt.y;
    _1053.z = (-_74.x) + 1.0f;
    _4821 = uint(_FPParams0.w);
    _838 = min(_4821, 32u);
    _4154.x = 0.5f < _ToggleAdditionalLightCurve;
    _385.y = 0.5f;
    _4833.y = 0.5f;
    _2026.x = 0.0f;
    _2026.y = 0.0f;
    _2026.z = 0.0f;
    _2555.x = 0.0f;
    _2555.y = 0.0f;
    _2555.z = 0.0f;
    _2886.x = 0.0f;
    _2886.y = 0.0f;
    _2886.z = 0.0f;
    _4844 = 0.0f;
    for (uint _4845 = 0u; _4845 < _838; _4845++)
    {
        _1583 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[int(_4845)].www) + _AdditionalLightsPosition[int(_4845)].xyz;
        _891 = dot(_1583, _1583);
        _891 = max(_891, 6.103515625e-05f);
        _2979 = rsqrt(_891);
        _1583 = _2979.xxx * _1583;
        _2979 = 1.0f / _891;
        _891 *= _AdditionalLightsAttenuation[int(_4845)].x;
        _180 = ((-_891) * _891) + 1.0f;
        _180 = max(_180, 0.0f);
        _180 *= _180;
        _891 = _180 * _2979;
        _180 = dot(_AdditionalLightsSpotDir[int(_4845)].xyz, _1583);
        _180 = (_180 * _AdditionalLightsAttenuation[int(_4845)].z) + _AdditionalLightsAttenuation[int(_4845)].w;
        _180 = clamp(_180, 0.0f, 1.0f);
        _180 *= _180;
        _891 = _180 * _891;
        _963 = _891 >= 0.00999999977648258209228515625f;
        _180 = float(_963);
        _567 = dot(_1583, _142.xyz);
        _2896 = _891.xxx * _AdditionalLightsColor[int(_4845)].xyz;
        _4951 = _180.xxx * _2896;
        if (_4154.x)
        {
            _593 = min(_567, 1.0f);
            _593 = (-_3382) + _593;
            _593 = clamp(_593, 0.0f, 1.0f);
            _3331 = min(_891, 1.0f);
            _385.x = _593 * _3331;
            _4974 = _AdditionalLightCurveLUT.SampleLevel(sampler_AdditionalLightCurveLUT, _385.xy, 0.0f).x;
            _1583 = _4974.xxx * _AdditionalLightsColor[int(_4845)].xyz;
            _4992 = (_1583 * _180.xxx) + _2026;
            _2026 = _4992;
        }
        else
        {
            _593 = _567 + (-_AdditionalLightThreshold);
            _593 = min(_593, 1.0f);
            _593 = (-_3382) + _593;
            _593 *= _AdditionalLightSharpness;
            _593 = clamp(_593, 0.0f, 1.0f);
            _2026 = (_593.xxx * _4951) + _2026;
        }
        _567 = _567;
        _567 = clamp(_567, 0.0f, 1.0f);
        _2555 = (_567.xxx * _4951) + _2555;
        float3 _5041 = (_2896 * _180.xxx) + _2886.xyz;
        _2886 = float4(_5041.x, _5041.y, _5041.z, _2886.w);
        _4844 = (_891 * _180) + _4844;
    }
    float2 _5056 = _1053.xz * _FPParams1.xy;
    _1053 = float4(_5056.x, _5056.y, _1053.z, _1053.w);
    uint2 _5061 = uint2(_1053.xy);
    _1063 = uint4(_5061.x, _5061.y, _1063.z, _1063.w);
    _5064 = uint2(_FPParams1.zw);
    _841 = (int(_1063.y) * int(_5064.x)) + int(_1063.x);
    _838 = _5064.y * uint(_841);
    _1053.x = -unity_MatrixV[0].z;
    _1053.y = -unity_MatrixV[1].z;
    _1053.z = -unity_MatrixV[2].z;
    _5097 = dot(_1053.xyz, _743);
    _743.x = log2(_5097);
    float _5107;
    if (_3854)
    {
        _5107 = _743.x;
    }
    else
    {
        _5107 = _5097;
    }
    _5105 = _5107;
    _5105 = (_5105 * _FPParams0.x) + _FPParams0.y;
    _5122.x = uint(_5105);
    _5126 = uint(_FPParams2.x);
    _5126 += 4294967295u;
    _5132.x = int(_5064.y) + 2;
    _5122.x = min(_5126, _5122.x);
    _5126 = uint(_5132.x) * _5122.x;
    _5122.x = (_5122.x * uint(_5132.x)) + 2u;
    _5157 = _5126 >> 2u;
    int _5163 = int(_5126);
    int _5164 = 0;
    int _5165 = 1;
    int _5169 = int(_5126);
    int _5170 = 1;
    int _5171 = 1;
    int2 _5173 = int2(_20(_5163, _5164, _5165), _20(_5169, _5170, _5171));
    _5160 = int3(_5173.x, _5173.y, _5160.z);
    int2 _5191 = int2(uint2(_5160.xx) & asuint(urp_ZBins[int(_5157)].wy));
    _1191 = int3(_5191.x, _5191.y, _1191.z);
    int2 _5196 = ~_5160.xy;
    _5160 = int3(_5196.x, _5160.y, _5196.y);
    _5132 = int2(uint2(_5160.xx) & asuint(urp_ZBins[int(_5157)].zx));
    _5132 = int2(uint2(_5132) | uint2(_1191.xy));
    _5217 = int(uint(_5160.y) & uint(_5132.x));
    _5132.x = int(uint(_5160.z) & uint(_5132.y));
    _5122.z = uint(_5217) | uint(_5132.x);
    _2896 = _2026;
    _4951 = _2555;
    _5244 = _2886.xyz;
    _180 = _4844;
    _5248.x = _838;
    _5248.z = 0u;
    _5248 = uint4(_5248.x, _5122.xz.x, _5248.z, _5122.xz.y);
    while (true)
    {
        _5157 = _5248.w >> 16u;
        _5265 = _5248.zw;
        while (true)
        {
            _1021 = int(_5265.x) == 0;
            _5277 = _5265.y & 65535u;
            _963 = _5157 >= _5277;
            _1021 = _1021 && _963;
            if (!_1021)
            {
                break;
            }
            uint _5293 = _5265.y;
            int _5296 = 5;
            int _5297 = 11;
            _1109 = _14(_5293, _5296, _5297);
            _2610 = _5248.xxyy + _1109.xxxx;
            uint2 _5307 = _2610.yw >> uint2(2u, 2u);
            _1063 = uint4(_5307.x, _5307.y, _1063.z, _1063.w);
            int _5314 = int(_2610.x);
            int _5315 = 0;
            int _5316 = 1;
            int _5321 = int(_2610.y);
            int _5322 = 1;
            int _5323 = 1;
            int _5328 = int(_2610.z);
            int _5329 = 0;
            int _5330 = 1;
            int _5335 = int(_2610.w);
            int _5336 = 1;
            int _5337 = 1;
            _5310 = int4(_20(_5314, _5315, _5316), _20(_5321, _5322, _5323), _20(_5328, _5329, _5330), _20(_5335, _5336, _5337));
            _2396 = int2(uint2(_5310.xx) & asuint(urp_Tiles[int(_1063.x)].wy));
            _5356 = ~_5310;
            int2 _5370 = int2(uint2(_5356.xx) & asuint(urp_Tiles[int(_1063.x)].zx));
            _1781 = int4(_5370.x, _5370.y, _1781.z, _1781.w);
            int2 _5379 = int2(uint2(_2396) | uint2(_1781.xy));
            _1191 = int3(_5379.x, _1191.y, _5379.y);
            _1278 = int(uint(_5310.y) & uint(_1191.x));
            _1434 = int(uint(_5356.y) & uint(_1191.z));
            _1278 = int(uint(_1278) | uint(_1434));
            int2 _5415 = int2(uint2(_5310.zz) & asuint(urp_ZBins[int(_1063.y)].wy));
            _1191 = int3(_5415.x, _1191.y, _5415.y);
            int2 _5430 = int2(uint2(_5356.zz) & asuint(urp_ZBins[int(_1063.y)].zx));
            _5418 = int3(_5430.x, _5418.y, _5430.y);
            int2 _5440 = int2(uint2(_5418.xz) | uint2(_1191.xz));
            _1191 = int3(_5440.x, _5440.y, _1191.z);
            _1434 = int(uint(_5310.w) & uint(_1191.x));
            _1191.x = int(uint(_5356.w) & uint(_1191.y));
            _1434 = int(uint(_1434) | uint(_1191.x));
            _1278 = int(uint(_1278) & uint(_1434));
            _1434 = (-1) << (int(_5265.y) & 31);
            _1278 = int(uint(_1278) & uint(_1434));
            _1070 = int(_1109) << 5;
            _1109 = (-uint(_1070)) + _5157;
            _1109 = min(_1109, 31u);
            _1109 = (-_1109) + 31u;
            _1109 = 4294967295u >> (_1109 & 31u);
            _5265.x = _1109 & uint(_1278);
            _1070 = int(_5265.y) + 32;
            _5265.y = uint(_1070) & 4294967264u;
        }
        _5248.w = _5265.y;
        if (_5265.x == 0u)
        {
            break;
        }
        _5132.x = 0 - int(_5265.x);
        _5157 = uint(_5132.x) & _5265.x;
        _743.x = float(_5157);
        _5157 = asuint(_743.x) >> 23u;
        _5132.x = int(_5157) + (-127);
        _1070 = 1 << (_5132.x & 31);
        _5248.z = uint(_1070) ^ _5265.x;
        _1070 = int(_5248.w) + (-32);
        _1070 = int(uint(_1070) & 65504u);
        _5132.x += _1070;
        _5132.x = int(_4821) + _5132.x;
        float3 _5592 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[_5132.x].www) + _AdditionalLightsPosition[_5132.x].xyz;
        _1053 = float4(_5592.x, _5592.y, _5592.z, _1053.w);
        _891 = dot(_1053.xyz, _1053.xyz);
        _891 = max(_891, 6.103515625e-05f);
        _2979 = rsqrt(_891);
        float3 _5608 = _2979.xxx * _1053.xyz;
        _1053 = float4(_5608.x, _5608.y, _5608.z, _1053.w);
        _2979 = 1.0f / _891;
        _891 *= _AdditionalLightsAttenuation[_5132.x].x;
        _567 = ((-_891) * _891) + 1.0f;
        _567 = max(_567, 0.0f);
        _567 *= _567;
        _891 = _567 * _2979;
        _567 = dot(_AdditionalLightsSpotDir[_5132.x].xyz, _1053.xyz);
        _567 = (_567 * _AdditionalLightsAttenuation[_5132.x].z) + _AdditionalLightsAttenuation[_5132.x].w;
        _567 = clamp(_567, 0.0f, 1.0f);
        _567 *= _567;
        _891 = _567 * _891;
        _963 = _891 >= 0.00999999977648258209228515625f;
        _567 = float(_963);
        _593 = dot(_1053.xyz, _142.xyz);
        _5668 = _891.xxx * _AdditionalLightsColor[_5132.x].xyz;
        _5677 = _567.xxx * _5668;
        if (_4154.x)
        {
            _3331 = min(_593, 1.0f);
            _3331 = (-_3382) + _3331;
            _3331 = clamp(_3331, 0.0f, 1.0f);
            _4343 = min(_891, 1.0f);
            _4833.x = _3331 * _4343;
            _4974 = _AdditionalLightCurveLUT.SampleLevel(sampler_AdditionalLightCurveLUT, _4833, 0.0f).x;
            float3 _5713 = _4974.xxx * _AdditionalLightsColor[_5132.x].xyz;
            _1053 = float4(_5713.x, _5713.y, _5713.z, _1053.w);
            _5716 = (_1053.xyz * _567.xxx) + _2896;
            _2896 = _5716;
        }
        else
        {
            _3331 = _593 + (-_AdditionalLightThreshold);
            _3331 = min(_3331, 1.0f);
            _3331 = (-_3382) + _3331;
            _3331 *= _AdditionalLightSharpness;
            _3331 = clamp(_3331, 0.0f, 1.0f);
            _2896 = (_3331.xxx * _5677) + _2896;
        }
        _593 = _593;
        _593 = clamp(_593, 0.0f, 1.0f);
        _4951 = (_593.xxx * _5677) + _4951;
        _5244 = (_5668 * _567.xxx) + _5244;
        _180 = (_891 * _567) + _180;
    }
    _3382 = max(_5244.y, _5244.x);
    _3382 = max(_5244.z, _3382);
    _3382 = max(_3382, 0.001000000047497451305389404296875f);
    _4780 = 0.0f < _AdditionalLightSumLimit;
    _3382 = _AdditionalLightSumLimit / _3382;
    _3382 = min(_3382, 1.0f);
    _3382 = _4780 ? _3382 : 1.0f;
    _2026 = _3382.xxx * _2896;
    _2555 = _2026 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength));
    float3 _5815 = _3382.xxx * _4951;
    _2886 = float4(_5815.x, _5815.y, _5815.z, _2886.w);
    _2896 = _3382.xxx * _5244;
    _3382 *= _180;
    _3382 = clamp(_3382, 0.0f, 1.0f);
    float4 _5828;
    if (_381)
    {
        _5828 = _AdditionalLightIntensityVec0;
    }
    else
    {
        _5828 = _AdditionalLightIntensityVec1;
    }
    _142 = _5828;
    _4844 = dot(_142, asfloat(_410[_398]));
    _4780 = _161.x >= 0.00999999977648258209228515625f;
    _180 = float(_4780);
    _4951 = _2886.xyz * _AdditionalLightSpecSpread.xxx;
    _567 = dot(_4951, 0.333000004291534423828125f.xxx);
    _567 = clamp(_567, 0.0f, 1.0f);
    _567 *= _AdditionalLightApplyToSpec;
    float3 _5876 = (_2886.xyz * _AdditionalLightSpecSpread.xxx) + (-1.0f).xxx;
    _2886 = float4(_5876.x, _5876.y, _5876.z, _2886.w);
    float3 _5884 = (_567.xxx * _2886.xyz) + 1.0f.xxx;
    _2886 = float4(_5884.x, _5884.y, _5884.z, _2886.w);
    _2014 *= _2886.xyz;
    _2014 = _161.xxx * _2014;
    _2014 = max(_2014, _2555);
    _2014 = ((-_2026) * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _2014;
    _2014 = (_180.xxx * _2014) + _2555;
    _2014 = _152.xxx * _2014;
    float3 _5927 = _4844.xxx * _2014;
    _161 = float4(_5927.x, _161.y, _5927.y, _5927.z);
    _2014 = (_3335.xxx * _161.xzw) + (-_161.xzw);
    float3 _5947 = (_ToggleIgnoreSpecularInShadow.xxx * _2014) + _161.xzw;
    _161 = float4(_5947.x, _161.y, _5947.y, _5947.z);
    _74.x = ((-_562.x) * _3369) + 1.0f;
    _74 = _74.xxx * _722.xzw;
    _562 = (_2020 * _4212.xxx) + _74;
    _3382 *= _AdditionalRimLightThreshold;
    _74 = (_2896 * float3(float3(_AdditionalRimLightMultply, _AdditionalRimLightMultply, _AdditionalRimLightMultply))) + (-1.0f).xxx;
    _74 = _3382.xxx * _74;
    _562 = (_576 * _74) + _562;
    _562 = (_757 * _3830.xxx) + _562;
    _576 = _750 + _2002;
    _562 = _601 + _562;
    _562 = _750 * _562;
    _189 = (_189 * _576) + _562;
    float3 _6020 = _161.xzw + _189;
    _161 = float4(_6020.x, _6020.y, _6020.z, _161.w);
    _180 = _EmissionBlendType;
    _180 = clamp(_180, 0.0f, 1.0f);
    _74.x = _EmissionBlendType + (-1.0f);
    _74.x = clamp(_74.x, 0.0f, 1.0f);
    _189 = (_320 * _124.xyz) + _161.xyz;
    float3 _6049 = (_161.xyz * _512) + (-_189);
    _161 = float4(_6049.x, _6049.y, _6049.z, _161.w);
    float3 _6058 = (_180.xxx * _161.xyz) + _189;
    _161 = float4(_6058.x, _6058.y, _6058.z, _161.w);
    _189 = (_320 * _124.xyz) + (-_161.xyz);
    float3 _6077 = (_74.xxx * _189) + _161.xyz;
    _6070 = float4(_6077.x, _6077.y, _6077.z, _6070.w);
    _4780 = 0.5f < _OuterGlowSingleMrtMode;
    _161.x = _OuterGlowStrength;
    float _6089;
    if (_4780)
    {
        _6089 = _OuterGlowStrength;
    }
    else
    {
        _6089 = _161.x;
    }
    _6087.x = _6089;
    float _6101;
    if (_4780)
    {
        _6101 = _OuterGlowSourceGroupId;
    }
    else
    {
        _6101 = _161.x;
    }
    _6087.y = _6101;
    float _6113;
    if (_4780)
    {
        _6113 = _528;
    }
    else
    {
        _6113 = _161.x;
    }
    _6087.z = _6113;
    _6087.w = 0.0f;
    float3 _6125;
    if (_4780)
    {
        _6125 = 0.0f.xxx;
    }
    else
    {
        _6125 = _528.xxx;
    }
    _6123 = float4(_6125.x, _6125.y, _6125.z, _6123.w);
    _6123.w = 0.0f;
    _6070.w = _528;
}

SPIRV_Cross_Output NativeCharacterFragment(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    gl_FrontFacing = stage_input.gl_FrontFacing;
    vs_TEXCOORD0 = stage_input.vs_TEXCOORD0;
    vs_TEXCOORD3 = stage_input.vs_TEXCOORD3;
    vs_TEXCOORD4 = stage_input.vs_TEXCOORD4;
    vs_TEXCOORD10 = stage_input.vs_TEXCOORD10;
    vs_TEXCOORD1 = stage_input.vs_TEXCOORD1;
    vs_TEXCOORD6 = stage_input.vs_TEXCOORD6;
    frag_main();
    SPIRV_Cross_Output stage_output;
    
    float3 clothRGB=max(_6070.rgb,0);
    float luminance=dot(clothRGB,float3(.2126,.7152,.0722));
    float bounce=smoothstep(.06,.34,luminance)*(1-smoothstep(.40,.96,luminance));
    _6070.rgb+=_DollDayFill*.26*bounce*max(float3(.86,.89,.96)-clothRGB,0);
    
    float3 viewDir=normalize(_WorldSpaceCameraPos-stage_input.vs_TEXCOORD1);
    float facing=smoothstep(.05,.85,dot(normalize(stage_input.vs_TEXCOORD3),viewDir));
    float fabric=smoothstep(.19,.49,luminance)*smoothstep(-.045,.012,clothRGB.b-clothRGB.r);
    float3 frontFill=max(float3(.82,.845,.87)-_6070.rgb,0);
    _6070.rgb+=_DollDayFill*fabric*(.22+.51*facing)*frontFill;
    stage_output._6070 = _6070;
    stage_output._6087 = _6087;
    stage_output._6123 = _6123;
    return stage_output;
}

struct CharacterVaryings{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD3 : TEXCOORD2;
    float3 vs_TEXCOORD4 : TEXCOORD3;
    float3 vs_TEXCOORD6 : TEXCOORD4;
    float3 vs_TEXCOORD10 : TEXCOORD5;
    float4 gl_FragCoord : SV_Position;
};
SPIRV_Cross_Output frag(CharacterVaryings i,bool front:SV_IsFrontFace){SPIRV_Cross_Input p;p.vs_TEXCOORD0=i.vs_TEXCOORD0;p.vs_TEXCOORD1=i.vs_TEXCOORD1;p.vs_TEXCOORD3=i.vs_TEXCOORD3;p.vs_TEXCOORD4=i.vs_TEXCOORD4;p.vs_TEXCOORD6=i.vs_TEXCOORD6;p.vs_TEXCOORD10=i.vs_TEXCOORD10;p.gl_FragCoord=i.gl_FragCoord;p.gl_FrontFacing=front;return NativeCharacterFragment(p);}

struct CharacterInput{float4 vertex:POSITION;float3 normal:NORMAL;float2 uv:TEXCOORD0;};
CharacterVaryings vert(CharacterInput input){float4 cvgl_Position=(float4)0;
float2 cvvs_TEXCOORD0=(float2)0;
float2 cv_11=(float2)0;
float3 cv_18=(float3)0;
float3 cvvs_TEXCOORD1=(float3)0;
float4 cvvs_TEXCOORD2=(float4)0;
float3 cv_83=(float3)0;
float3 cvvs_TEXCOORD3=(float3)0;
float3 cvvs_TEXCOORD4=(float3)0;
float3 cvvs_TEXCOORD6=(float3)0;
float4 cvvs_TEXCOORD8=(float4)0;
float3 cvvs_TEXCOORD10=(float3)0;





float4 cv_15=(float4)0;
float4 cv_82=(float4)0;
float cv_105=(float)0;
bool cv_143=(bool)0;
float3 cv_150=(float3)0;
float4 cv_187=(float4)0;
float3 cv_198=(float3)0;
int cv_235=(int)0;
float cv_245=(float)0;

cv_18=input.vertex.xyz;cv_83=input.normal;cv_11=input.uv;

    cvvs_TEXCOORD0 = cv_11;
    float3 cv_39 = cv_18.yyy * transpose(unity_ObjectToWorld)[1].xyz;
    cv_15 = float4(cv_39.x, cv_39.y, cv_39.z, cv_15.w);
    float3 cv_50 = (transpose(unity_ObjectToWorld)[0].xyz * cv_18.xxx) + cv_15.xyz;
    cv_15 = float4(cv_50.x, cv_50.y, cv_50.z, cv_15.w);
    float3 cv_62 = (transpose(unity_ObjectToWorld)[2].xyz * cv_18.zzz) + cv_15.xyz;
    cv_15 = float4(cv_62.x, cv_62.y, cv_62.z, cv_15.w);
    float3 cv_71 = cv_15.xyz + transpose(unity_ObjectToWorld)[3].xyz;
    cv_15 = float4(cv_71.x, cv_71.y, cv_71.z, cv_15.w);
    cvvs_TEXCOORD1 = cv_15.xyz;
    cvvs_TEXCOORD2 = 0.0f.xxxx;
    cv_82.x = dot(cv_83, transpose(unity_WorldToObject)[0].xyz);
    cv_82.y = dot(cv_83, transpose(unity_WorldToObject)[1].xyz);
    cv_82.z = dot(cv_83, transpose(unity_WorldToObject)[2].xyz);
    cv_105 = dot(cv_82.xyz, cv_82.xyz);
    cv_105 = max(cv_105, 1.1754943508222875079687365372222e-38f);
    cv_105 = rsqrt(cv_105);
    float3 cv_120 = cv_105.xxx * cv_82.xyz;
    cv_82 = float4(cv_120.x, cv_120.y, cv_120.z, cv_82.w);
    cvvs_TEXCOORD3 = cv_82.xyz;
    float3 cv_138 = (-cv_15.xyz) + _WorldSpaceCameraPos;
    cv_82 = float4(cv_138.x, cv_138.y, cv_138.z, cv_82.w);
    cv_143 = unity_OrthoParams.w == 0.0f;
    float cv_153;
    if (cv_143)
    {
        cv_153 = cv_82.x;
    }
    else
    {
        cv_153 = transpose(unity_MatrixV)[0].z;
    }
    cv_150.x = cv_153;
    float cv_164;
    if (cv_143)
    {
        cv_164 = cv_82.y;
    }
    else
    {
        cv_164 = transpose(unity_MatrixV)[1].z;
    }
    cv_150.y = cv_164;
    float cv_175;
    if (cv_143)
    {
        cv_175 = cv_82.z;
    }
    else
    {
        cv_175 = transpose(unity_MatrixV)[2].z;
    }
    cv_150.z = cv_175;
    cvvs_TEXCOORD4 = cv_150;
    cv_187 = _SpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
    cv_198 = cv_187.zzw + cv_187.xyy;
    cv_198 = (_SpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + cv_198;
    cv_150 = cv_198.yyy * transpose(unity_ObjectToWorld)[1].xyz;
    cv_150 = (transpose(unity_ObjectToWorld)[0].xyz * cv_198.xxx) + cv_150;
    cv_150 = (transpose(unity_ObjectToWorld)[2].xyz * cv_198.zzz) + cv_150;
    cv_235 = int(_VirtualLightIndex);
    cv_198 = cv_150 + normalize(lerp(_VirtualLightDir[cv_235], _VirtualLightDir[2], _DollDayFill));
    cv_245 = dot(cv_198, cv_198);
    cv_245 = max(cv_245, 6.103515625e-05f);
    cv_245 = rsqrt(cv_245);
    cvvs_TEXCOORD6 = cv_245.xxx * cv_198;
    cvvs_TEXCOORD8 = 1.0f.xxxx;
    cv_187 = _NormalUnmapCenterOffset.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
    cv_198 = cv_187.zzw + cv_187.xyy;
    cv_198 = (_NormalUnmapCenterOffset.zzz * float3(0.0f, -1.0f, 0.0f)) + cv_198;
    cv_150 = cv_198.yyy * transpose(unity_ObjectToWorld)[1].xyz;
    cv_150 = (transpose(unity_ObjectToWorld)[0].xyz * cv_198.xxx) + cv_150;
    cv_150 = (transpose(unity_ObjectToWorld)[2].xyz * cv_198.zzz) + cv_150;
    cv_150 += transpose(unity_ObjectToWorld)[3].xyz;
    cv_150 = cv_15.xyz + (-cv_150);
    cvvs_TEXCOORD10 = cv_150;
    cv_82 = cv_15.yyyy * transpose(unity_MatrixVP)[1];
    cv_82 = (transpose(unity_MatrixVP)[0] * cv_15.xxxx) + cv_82;
    cv_15 = (transpose(unity_MatrixVP)[2] * cv_15.zzzz) + cv_82;
    cvgl_Position = cv_15 + transpose(unity_MatrixVP)[3];
    
CharacterVaryings o;o.vs_TEXCOORD0=cvvs_TEXCOORD0;o.vs_TEXCOORD1=cvvs_TEXCOORD1;o.vs_TEXCOORD3=cvvs_TEXCOORD3;o.vs_TEXCOORD4=cvvs_TEXCOORD4;o.vs_TEXCOORD6=cvvs_TEXCOORD6;o.vs_TEXCOORD10=cvvs_TEXCOORD10;o.gl_FragCoord=cvgl_Position;return o;}
