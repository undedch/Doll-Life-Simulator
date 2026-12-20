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
 return lerp(.85,1.0,lit);
}
struct _812
{
    uint _m0[3];
};

struct _1006
{
    uint _m0[1];
};

struct _1354
{
    uint _m0[1];
};

struct _1530
{
    uint _m0[3];
};

#ifndef SPIRV_CROSS_CONSTANT_ID_1
#define SPIRV_CROSS_CONSTANT_ID_1 0
#endif
static const int _4076 = SPIRV_CROSS_CONSTANT_ID_1;
static const uint _4077 = (uint(_4076) + 0u);
static const uint _4079 = (_4077 & 2147483648u);
static const int _4080 = int(_4079 + 0u);
static const int _4082 = (-_4076);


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



    float _ToggleIgnoreLightColor;
    float _VirtualLightIndex;
    float4 _137_m2;
    float4 _BaseColor;
    float4 _BackFaceColor;
    float _EnvLightStrength;
    float _ShadeThreshold;
    float _ShadeSharpness;
    float3 _ShadeColor;
    float _ReceiveShadowThreshold;
    float _ReceiveShadowSharpness;
    float _137_m11;
    float _NormalUnmap;
    float3 _NormalUnmapCenterOffset;
    float _137_m14;
    float _137_m15;
    float _137_m16;
    float _RimLitThreshold;
    float3 _RimLitColor;
    float _RimLitStrength;
    float _RimShadeThreshold;
    float3 _RimShadeColor;
    float _RimShadeStrength;
    float _ToggleIgnoreNormalUnmapInRim;
    float _RimBlendSharpness;
    float _RimWidth;
    float _RimEdgeSoftness;
    float _RimIntensity;
    float _ToggleIgnoreMainLightInRim;
    float _ModelScale;
    float _ToggleSpecular;
    float3 _SpecDirAdj;
    float _SpecExp;
    float _SpecThreshold;
    float _SpecSharpness;
    float3 _SpecColor;
    float _SpecStrength;
    float _ToggleIgnoreSpecularInShadow;
    float _ToggleInvSpecular;
    float _InvSpecExp;
    float _InvSpecThreshold;
    float _InvSpecSharpness;
    float3 _InvSpecColor;
    float _InvSpecStrength;
    float _UseEmissionScreenUV;
    float _UseEmissionMapAlpha;
    float _EmissionBlendType;
    float4 _EmissionMap_ST;
    float3 _EmissionColor;
    float _EmissionStrength;
    float _AdditionalLightIntensity;
    float _AdditionalLightThreshold;
    float _AdditionalLightSharpness;
    float _AdditionalLightStrength;
    float _AdditionalLightApplyToSpec;
    float _AdditionalLightSpecSpread;
    float _AdditionalLightSumLimit;
    float _AdditionalRimLightThreshold;
    float _AdditionalRimLightMultply;
    float _ToggleAdditionalLightCurve;
    float _137_m60;
    float _137_m61;
    float _137_m62;
    float _137_m63;
    float _137_m64;
    float4 _137_m65;
    float4 _137_m66;
    float _137_m67;
    float3 _137_m68;
    float3 _137_m69;
    float _137_m70;
    float _137_m71;
    float _137_m72;
    float _137_m73;
    float _137_m74;
    float _137_m75;
    float _137_m76;
    float4 _137_m77;
    float4 _137_m78;
    float4 _137_m79;
    float _137_m80;
    float _137_m81;
    float _OuterGlowStrength;
    float _OuterGlowSourceGroupId;



    float4 _MainLightWorldToShadow[20];
    float4 _CascadeShadowSplitSpheres0;
    float4 _CascadeShadowSplitSpheres1;
    float4 _CascadeShadowSplitSpheres2;
    float4 _CascadeShadowSplitSpheres3;
    float4 _CascadeShadowSplitSphereRadii;
    float4 _406_m6;
    float4 _406_m7;
    float4 _MainLightShadowParams;
    float4 _406_m9;
    float4 _406_m10;
    float4 _406_m11;
    float4 _406_m12;
    float4 _406_m13;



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


    float4 _1232_m2;
    float4 _1232_m3;

    float4 _1232_m5;
    float4 _1232_m6[2];
    float4 _1232_m7;
    float4 _1232_m8;
    float4 _1232_m9;
    float4 _1232_m10;
    float4 _1232_m11;
    float4 _1232_m12;
    float4 _1232_m13;
    float4 _1232_m14;
    float4 _1232_m15;
    float4 _1232_m16;
    float4 _1232_m17;
    float4 _1232_m18;
    float4 _1232_m19;







    float4 _1232_m27;
    float4 _1232_m28;
    float4 _1232_m29[4];
    float4 _1232_m30[4];
    float4 _1232_m31;
    float4 _1232_m32;
    float4 _1232_m33;


ByteAddressBuffer _AntiLeakData;
ByteAddressBuffer _SkyPrecomputedDirections;

    float4 _AdditionalLightsPosition[32];
    float4 _AdditionalLightsColor[32];
    float4 _AdditionalLightsAttenuation[32];
    float4 _AdditionalLightsSpotDir[32];
    float4 _4190_m4[32];
    float _4190_m5[32];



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
static float4 _5424;
static float4 _5442;
static float4 _5472;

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
    float4 _5424 : SV_Target0;
    float4 _5442 : SV_Target1;
    float4 _5472 : SV_Target2;
};

static float4 _74;
static float3 _105;
static float _117;
static float4 _126;
static float4 _133;
static float4 _152;
static bool2 _177;
static float3 _195;
static bool _206;
static float _211;
static float3 _229;
static float3 _266;
static float3 _284;
static float _305;
static float3 _316;
static float _321;
static float4 _330;
static float4 _337;
static float3 _383;
static float3 _394;
static float3 _412;
static float4 _420;
static float4 _429;
static float4 _438;
static bool4 _460;
static float4 _466;
static float3 _483;
static uint _517;
static int3 _522;
static float3 _580;
static float2 _621;
static bool _663;
static bool3 _728;
static bool _736;
static uint4 _782;
static int _789;
static uint _829;
static float _834;
static uint3 _845;
static uint4 _852;
static uint4 _912;
static int4 _927;
static bool3 _953;
static int _979;
static int _1029;
static int _1036;
static float _1066;
static bool4 _1143;
static float4 _1162;
static int _1203;
static float _1238;
static int4 _1249;
static uint4 _1268;
static float4 _1399;
static float4 _1445;
static bool2 _1460;
static float4 _1471;
static uint4 _1577;
static uint3 _1599;
static float3 _1605;
static int4 _1608;
static float4 _1613;
static uint4 _1646;
static uint4 _1653;
static uint4 _1687;
static float4 _1691;
static int3 _1696;
static float4 _1702;
static int3 _1757;
static float3 _1824;
static float3 _1836;
static float3 _1842;
static float3 _1848;
static float3 _1875;
static float4 _1899;
static float4 _1948;
static float4 _2114;
static uint _2218;
static int _2221;
static float _2247;
static float3 _2405;
static float _2437;
static uint4 _2454;
static float4 _2462;
static uint _2672;
static bool _2743;
static float4 _2751;
static float3 _2761;
static bool2 _2841;
static bool _2852;
static float3 _3030;
static bool _3132;
static bool _3136;
static float _3168;
static int _3178;
static float _3224;
static float _3230;
static float3 _3243;
static float _3251;
static float _3257;
static float _3262;
static float _3321;
static float3 _3412;
static int _3524;
static int _3530;
static float _3694;
static bool _3730;
static int _4075;
static int _4081;
static int3 _4088;
static uint _4147;
static uint _4151;
static float2 _4159;
static float _4170;
static float _4311;
static float3 _4331;
static uint3 _4398;
static int2 _4422;
static float _4446;
static float _4450;
static uint _4467;
static int _4475;
static uint _4493;
static int2 _4529;
static float3 _4583;
static int _4588;
static int _4598;
static uint _4609;
static bool _4614;
static uint _4626;
static uint4 _4633;
static int4 _4646;
static int2 _4676;
static int2 _4695;
static int3 _4708;
static int3 _4753;
static float _4924;
static float3 _4997;
static float3 _5005;
static float _5029;
static float3 _5045;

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
    _74 = _BaseMap.SampleBias(sampler_BaseMap, vs_TEXCOORD0, _GlobalMipBias.x);
    _105 = _MaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x).xyz;
    _117 = asfloat((gl_FrontFacing ? 4294967295u : 0u) & 1065353216u);
    float3 _130 = _117.xxx * _105;
    _126 = float4(_130.x, _130.y, _130.z, _126.w);
    _133 = _74 * _BaseColor;
    float3 _149 = _133.xyz * _BackFaceColor.xyz;
    _133 = float4(_149.x, _149.y, _149.z, _133.w);
    float3 _162 = (_74.xyz * _BaseColor.xyz) + (-_133.xyz);
    _152 = float4(_162.x, _162.y, _162.z, _152.w);
    float3 _172 = (_117.xxx * _152.xyz) + _133.xyz;
    _133 = float4(_172.x, _172.y, _172.z, _133.w);
    float4 _191 = float4(_UseEmissionScreenUV, _UseEmissionMapAlpha, _UseEmissionScreenUV, _UseEmissionScreenUV);
    _177 = bool4(float4(0.5f, 0.5f, 0.0f, 0.0f).x < _191.x, float4(0.5f, 0.5f, 0.0f, 0.0f).y < _191.y, float4(0.5f, 0.5f, 0.0f, 0.0f).z < _191.z, float4(0.5f, 0.5f, 0.0f, 0.0f).w < _191.w).xy;
    float2 _202 = _57.xy / _ScaledScreenParams.xy;
    _195 = float3(_202.x, _202.y, _195.z);
    _206 = 0.0f < _ProjectionParams.x;
    _211 = (-_195.y) + 1.0f;
    float _219;
    if (_206)
    {
        _219 = _211;
    }
    else
    {
        _219 = _195.y;
    }
    _195.z = _219;
    float2 _233;
    if (_177.x)
    {
        _233 = _195.xz;
    }
    else
    {
        _233 = vs_TEXCOORD0;
    }
    _229 = float3(_233.x, _229.y, _233.y);
    float2 _253 = (_229.xz * _EmissionMap_ST.xy) + _EmissionMap_ST.zw;
    _229 = float3(_253.x, _229.y, _253.y);
    _152 = _EmissionMap.SampleBias(sampler_EmissionMap, _229.xz, _GlobalMipBias.x);
    _266 = _EmissionColor * float3(float3(_EmissionStrength, _EmissionStrength, _EmissionStrength));
    _284 = _152.xyz * _266;
    float _291;
    if (_177.y)
    {
        _291 = _152.w;
    }
    else
    {
        _291 = 1.0f;
    }
    _229.x = _291;
    _229.x *= _133.w;
    _305 = dot(vs_TEXCOORD3, vs_TEXCOORD3);
    _305 = max(_305, 6.103515625e-05f);
    _305 = rsqrt(_305);
    _316 = _305.xxx * vs_TEXCOORD3;
    _321 = dot(vs_TEXCOORD4, vs_TEXCOORD4);
    _321 = max(_321, 6.103515625e-05f);
    _321 = rsqrt(_321);
    float3 _334 = _321.xxx * vs_TEXCOORD4;
    _330 = float4(_334.x, _334.y, _334.z, _330.w);
    float3 _345 = ((-vs_TEXCOORD3) * _305.xxx) + vs_TEXCOORD10;
    _337 = float4(_345.x, _345.y, _345.z, _337.w);
    float3 _364 = (float3(float3(_NormalUnmap, _NormalUnmap, _NormalUnmap)) * _337.xyz) + _316;
    _337 = float4(_364.x, _364.y, _364.z, _337.w);
    _305 = dot(_337.xyz, _337.xyz);
    _305 = max(_305, 6.103515625e-05f);
    _305 = rsqrt(_305);
    float3 _380 = _305.xxx * _337.xyz;
    _337 = float4(_380.x, _380.y, _380.z, _337.w);
    _383 = _ShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x).xyz;
    _394 = _383 * _ShadeColor;
    _195 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres0.xyz);
    _412 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres1.xyz);
    float3 _426 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres2.xyz);
    _420 = float4(_426.x, _426.y, _426.z, _420.w);
    float3 _435 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres3.xyz);
    _429 = float4(_435.x, _435.y, _435.z, _429.w);
    _438.x = dot(_195, _195);
    _438.y = dot(_412, _412);
    _438.z = dot(_420.xyz, _420.xyz);
    _438.w = dot(_429.xyz, _429.xyz);
    _460 = bool4(_438.x < _CascadeShadowSplitSphereRadii.x, _438.y < _CascadeShadowSplitSphereRadii.y, _438.z < _CascadeShadowSplitSphereRadii.z, _438.w < _CascadeShadowSplitSphereRadii.w);
    _466.x = float(_460.x);
    _466.y = float(_460.y);
    _466.z = float(_460.z);
    _466.w = float(_460.w);
    _483.x = _460.x ? (-1.0f) : (-0.0f);
    _483.y = _460.y ? (-1.0f) : (-0.0f);
    _483.z = _460.z ? (-1.0f) : (-0.0f);
    _483 = _466.yzw + _483;
    float3 _504 = max(_483, 0.0f.xxx);
    _466 = float4(_466.x, _504.x, _504.y, _504.z);
    _305 = dot(_466, float4(4.0f, 3.0f, 2.0f, 1.0f));
    _305 = (-_305) + 4.0f;
    _517 = uint(_305);
    _522.x = int(_517) << 2;
    _412 = vs_TEXCOORD1.yyy * _MainLightWorldToShadow[_522.x + 1].xyz;
    _412 = (_MainLightWorldToShadow[_522.x].xyz * vs_TEXCOORD1.xxx) + _412;
    _412 = (_MainLightWorldToShadow[_522.x + 2].xyz * vs_TEXCOORD1.zzz) + _412;
    _195 = _412 + _MainLightWorldToShadow[_522.x + 3].xyz;
    _460.x = 0.0f < _EnvLightStrength;
    if (_460.x)
    {
        if (_EnableProbeVolumes != 0u)
        {
            _580.x = trunc(_FrameIndex_Weights.x);
            float2 _597 = (_580.xx * float2(2.0829999446868896484375f, 4.867000102996826171875f)) + _57.xy;
            _580 = float3(_597.x, _597.y, _580.z);
            _580.x = dot(_580.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f));
            _580.x = frac(_580.x);
            _580.x *= 52.98291778564453125f;
            _580.x = frac(_580.x);
            _621 = _580.xx * float2(100.0f, 1000.0f);
            _621 = frac(_621);
            _621 += (-0.5f).xx;
            float3 _640 = _621.yyy * unity_MatrixInvV[0].xyz;
            _429 = float4(_640.x, _640.y, _640.z, _429.w);
            float3 _651 = (unity_MatrixInvV[1].xyz * _621.xxx) + _429.xyz;
            _429 = float4(_651.x, _651.y, _651.z, _429.w);
            float3 _660 = (vs_TEXCOORD4 * _321.xxx) + _429.xyz;
            _429 = float4(_660.x, _660.y, _660.z, _429.w);
            _663 = 0.0f < _MinEntryPos_Noise.w;
            _580.x *= _MinEntryPos_Noise.w;
            float3 _679 = (_580.xxx * _429.xyz) + vs_TEXCOORD1;
            _429 = float4(_679.x, _679.y, _679.z, _429.w);
            float3 _684;
            if (_663)
            {
                _684 = _429.xyz;
            }
            else
            {
                _684 = vs_TEXCOORD1;
            }
            _580 = _684;
            _580 += (-_Offset_LayerCount.xyz);
            _580 = (_337.xyz * _Biases_NormalizationClamp.xxx) + _580;
            _580 = (_330.xyz * _Biases_NormalizationClamp.yyy) + _580;
            float3 _718 = _580 * _MaxLoadedCellInEntries_RcpIndirectionEntryDim.www;
            _429 = float4(_718.x, _718.y, _718.z, _429.w);
            float3 _723 = floor(_429.xyz);
            _429 = float4(_723.x, _723.y, _723.z, _429.w);
            _728 = bool4(_429.xyzx.x >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.x, _429.xyzx.y >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.y, _429.xyzx.z >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.z, _429.xyzx.w >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.w).xyz;
            _736 = _728.y && _728.x;
            _736 = _728.z && _736;
            _728 = bool4(_MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.x >= _429.xyzx.x, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.y >= _429.xyzx.y, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.z >= _429.xyzx.z, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.w >= _429.xyzx.w).xyz;
            _728.x = _728.y && _728.x;
            _728.x = _728.z && _728.x;
            _736 = _736 && _728.x;
            if (_736)
            {
                float3 _778 = _429.xyz + (-_MinEntryPos_Noise.xyz);
                _438 = float4(_778.x, _778.y, _778.z, _438.w);
                uint3 _786 = uint3(_438.xyz);
                _782 = uint4(_786.x, _786.y, _786.z, _782.w);
                _789 = (int(_782.y) * int(_EntryCount_X_XY_LeakReduction.x)) + int(_782.x);
                _789 = (int(_782.z) * int(_EntryCount_X_XY_LeakReduction.y)) + _789;
                uint3 _826 = uint3(_APVResCellIndices.Load(_789 * 12 + 0), _APVResCellIndices.Load(_789 * 12 + 4), _APVResCellIndices.Load(_789 * 12 + 8));
                _782 = uint4(_826.x, _826.y, _826.z, _782.w);
                _829 = _782.x >> 29u;
                _834 = float(_829);
                _834 *= 1.58496248722076416015625f;
                _834 = exp2(_834);
                _834 = round(_834);
                _845 = _782.xyz & uint3(536870911u, 1023u, 1023u);
                uint _854 = _782.y;
                int _857 = 10;
                int _858 = 10;
                uint _860 = _782.z;
                int _863 = 10;
                int _864 = 10;
                uint _867 = _782.z;
                int _870 = 20;
                int _871 = 10;
                uint _873 = _782.y;
                int _876 = 20;
                int _877 = 10;
                _852 = uint4(_14(_854, _857, _858), _14(_860, _863, _864), _14(_867, _870, _871), _14(_873, _876, _877));
                _728.x = int(_782.x) != (-1);
                float3 _893 = ((-_429.xyz) * _MinLoadedCellInEntries_IndirectionEntryDim.www) + _580;
                _429 = float4(_893.x, _893.y, _893.z, _429.w);
                _834 *= _PoolDim_MinBrickSize.w;
                float3 _904 = _429.xyz / _834.xxx;
                _429 = float4(_904.x, _904.y, _904.z, _429.w);
                float3 _909 = floor(_429.xyz);
                _429 = float4(_909.x, _909.y, _909.z, _429.w);
                uint3 _915 = uint3(_429.xyz);
                _912 = uint4(_915.x, _915.y, _915.z, _912.w);
                uint3 _922 = min(_912.xyz, uint3(26u, 26u, 26u));
                _912 = uint4(_922.x, _922.y, _922.z, _912.w);
                _927.x = 0 - int(_845.y);
                int2 _939 = int2(0, 0) - int2(_852.xw);
                _927 = int4(_927.x, _939.x, _939.y, _927.w);
                uint3 _947 = _912.xyz + uint3(_927.xyz);
                _912 = uint4(_947.x, _947.y, _947.z, _912.w);
                _852.x = _845.z;
                _953 = bool4(_912.xyzz.x < _852.xyzz.x, _912.xyzz.y < _852.xyzz.y, _912.xyzz.z < _852.xyzz.z, _912.xyzz.w < _852.xyzz.w).xyz;
                _736 = _953.y && _953.x;
                _736 = _953.z && _736;
                if (_736)
                {
                    _789 = int(_852.y) * int(_845.z);
                    _979 = (int(_912.x) * int(_852.y)) + int(_912.y);
                    _979 = (int(_912.z) * _789) + _979;
                    _979 = (int(_845.x) * 243) + _979;
                    _912.x = _APVResIndex.Load(_979 * 4 + 0);
                }
                else
                {
                    _912.x = 4294967295u;
                }
                uint _1019;
                if (_728.x)
                {
                    _1019 = _912.x;
                }
                else
                {
                    _1019 = 4294967295u;
                }
                _912.x = _1019;
            }
            else
            {
                _912.x = 4294967295u;
            }
            _1029 = int((int(_912.x) != (-1)) ? 4294967295u : 0u);
            _1036 = ~_1029;
            if (_1029 != 0)
            {
                _829 = _912.x >> 28u;
                _912.x &= 268435455u;
                _429.x = float(_912.x);
                _438.x = _429.x * _RcpPoolDim_XY.w;
                _438.z = floor(_438.x);
                _1066 = _PoolDim_MinBrickSize.y * _PoolDim_MinBrickSize.x;
                _429.x = ((-_438.z) * _1066) + _429.x;
                _1066 = _429.x * _RcpPoolDim_XY.x;
                _438.y = floor(_1066);
                _429.x = ((-_438.y) * _PoolDim_MinBrickSize.x) + _429.x;
                _438.x = floor(_429.x);
                _429.x = float(_829);
                _429.x *= 1.58496248722076416015625f;
                _429.x = exp2(_429.x);
                _429.x *= _PoolDim_MinBrickSize.w;
                _580 /= _429.xxx;
                _580 = frac(_580);
                float3 _1129 = _438.xyz + 0.5f.xxx;
                _438 = float4(_1129.x, _1129.y, _1129.z, _438.w);
                _580 = (_580 * 3.0f.xxx) + _438.xyz;
                _580 *= _RcpPoolDim_XY.xyz;
                _1143.x = int(_EntryCount_X_XY_LeakReduction.z) == 2;
                if (_1143.x)
                {
                    float3 _1159 = (_580 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    _438 = float4(_1159.x, _1159.y, _1159.z, _438.w);
                    float3 _1165 = frac(_438.yzx);
                    _1162 = float4(_1165.x, _1165.y, _1165.z, _1162.w);
                    uint3 _1171 = uint3(int3(_438.xyz));
                    _852 = uint4(_1171.x, _1171.y, _1171.z, _852.w);
                    _852.w = 0u;
                    _429.x = _APVResValidity.Load(int4(int3(_852.xyz), int(_852.w))).x;
                    _829 = uint(_Offset_LayerCount.w);
                    _736 = int(_829) == 1;
                    _438.x = _429.x * 255.0f;
                    _782.x = uint(_438.x);
                    _1203 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                    _1203 = int(uint(_1203) | _ProbeVolumeLayerMask.z);
                    _1203 = int(uint(_1203) | _ProbeVolumeLayerMask.w);
                    _1203 = int(uint(_1203) & asuint(unity_RenderingLayer.x));
                    float _1241;
                    if (_1203 != 0)
                    {
                        _1241 = unity_RenderingLayer.x;
                    }
                    else
                    {
                        _1241 = asfloat(-1);
                    }
                    _1238 = _1241;
                    _1249 = int4(asuint(_1238.xxxx) & _ProbeVolumeLayerMask);
                    float _1261;
                    if (_1249.x != 0)
                    {
                        _1261 = _429.x;
                    }
                    else
                    {
                        _1261 = 0.0f;
                    }
                    _1238 = _1261;
                    uint3 _1276 = asuint(_429.xxx) >> uint3(8u, 16u, 24u);
                    _1268 = uint4(_1276.x, _1276.y, _1276.z, _1268.w);
                    _429.x = asfloat(asuint(_1238) | _1268.x);
                    float _1289;
                    if (_1249.y != 0)
                    {
                        _1289 = _429.x;
                    }
                    else
                    {
                        _1289 = _1238;
                    }
                    _429.x = _1289;
                    _1238 = asfloat(_1268.y | asuint(_429.x));
                    float _1308;
                    if (_1249.z != 0)
                    {
                        _1308 = _1238;
                    }
                    else
                    {
                        _1308 = _429.x;
                    }
                    _429.x = _1308;
                    _1238 = asfloat(_1268.z | asuint(_429.x));
                    float _1327;
                    if (_1249.w != 0)
                    {
                        _1327 = _1238;
                    }
                    else
                    {
                        _1327 = _429.x;
                    }
                    _429.x = _1327;
                    _912.x = asuint(_429.x) & 255u;
                    uint _1343;
                    if (_736)
                    {
                        _1343 = _782.x;
                    }
                    else
                    {
                        _1343 = _912.x;
                    }
                    _912.x = _1343;
                    _829 = _AntiLeakData.Load(_912.x * 4 + 0);
                    _852 = _829.xxxx & uint4(4u, 2u, 32u, 16u);
                    _420 = float4(_852);
                    _420 = min(_420, 1.0f.xxxx);
                    float2 _1381 = (_420.yw * _1162.zx) + (-_1162.zx);
                    _438 = float4(_1381.x, _1381.y, _438.z, _438.w);
                    float2 _1388 = _420.xz + _438.xy;
                    _438 = float4(_1388.x, _1388.y, _438.z, _438.w);
                    uint2 _1396 = _829.xx & uint2(256u, 128u);
                    _1268 = uint4(_1396.x, _1396.y, _1268.z, _1268.w);
                    float2 _1402 = float2(_1268.xy);
                    _1399 = float4(_1402.x, _1402.y, _1399.z, _1399.w);
                    float2 _1408 = min(_1399.xy, 1.0f.xx);
                    _1399 = float4(_1408.x, _1408.y, _1399.z, _1399.w);
                    _1066 = (_1399.y * _1162.y) + (-_1162.y);
                    _438.z = _1066 + _1399.x;
                    float3 _1432 = (_438.xyz * _RcpPoolDim_XY.xyz) + _580;
                    _438 = float4(_1432.x, _1432.y, _1432.z, _438.w);
                    _420 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _438.xyz, 0.0f).wxyz;
                    _1445 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _438.xyz, 0.0f);
                    _1399 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _438.xyz, 0.0f);
                    _1460 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                    if (_1460.x)
                    {
                        _1471 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _438.xyz, 0.0f);
                    }
                    else
                    {
                        _1471.x = 0.0f;
                        _1471.y = 0.0f;
                        _1471.z = 0.0f;
                        _1471.w = 0.0f;
                    }
                    if (_1460.y)
                    {
                        float3 _1494 = (_438.xyz * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                        _438 = float4(_1494.x, _1494.y, _1494.z, _438.w);
                        uint3 _1500 = uint3(int3(_438.xyz));
                        _782 = uint4(_1500.x, _1500.y, _1500.z, _782.w);
                        _782.w = 0u;
                        _438.x = _SkyShadingDirectionIndicesTex.Load(int4(int3(_782.xyz), int(_782.w))).x;
                        _438.x *= 255.0f;
                        _782.x = uint(_438.x);
                        _953.x = int(_782.x) == 255;
                        float3 _1550 = float3(asfloat(_SkyPrecomputedDirections.Load(_782.x * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_782.x * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_782.x * 12 + 8)));
                        _438 = float4(_1550.x, _438.y, _1550.y, _1550.z);
                        float3 _1555;
                        if (_953.x)
                        {
                            _1555 = 0.0f.xxx;
                        }
                        else
                        {
                            _1555 = _438.xzw;
                        }
                        _438 = float4(_1555.x, _1555.y, _1555.z, _438.w);
                    }
                    else
                    {
                        _438.x = 0.0f;
                        _438.y = 0.0f;
                        _438.z = 0.0f;
                    }
                    _1143.x = int(_912.x) != 255;
                    if (_1143.x)
                    {
                        uint _1579 = _829;
                        int _1580 = 1;
                        int _1581 = 2;
                        uint _1584 = _829;
                        int _1585 = 4;
                        int _1586 = 2;
                        uint _1589 = _829;
                        int _1590 = 7;
                        int _1591 = 2;
                        uint _1594 = _829;
                        int _1595 = 10;
                        int _1596 = 2;
                        _1577 = uint4(_14(_1579, _1580, _1581), _14(_1584, _1585, _1586), _14(_1589, _1590, _1591), _14(_1594, _1595, _1596));
                        _1599 = _829.xxx & uint3(1u, 8u, 64u);
                        _1605 = float3(_1599);
                        _1608 = int4(_1577) + int4(-1, -1, -1, -1);
                        _1613 = float4(_1608);
                        _429.x = (_1613.x * _1162.z) + _1605.x;
                        float2 _1627 = min(_1605.yz, 1.0f.xx);
                        _1605 = float3(_1627.x, _1627.y, _1605.z);
                        float2 _1637 = (_1613.yz * _1162.xy) + _1605.xy;
                        _1605 = float3(_1637.x, _1637.y, _1605.z);
                        _429.x *= _1605.x;
                        _1646 = _829.xxxx >> uint4(9u, 9u, 18u, 18u);
                        uint _1655 = _829;
                        int _1656 = 13;
                        int _1657 = 2;
                        uint _1661 = _829;
                        int _1662 = 16;
                        int _1663 = 2;
                        uint _1666 = _829;
                        int _1667 = 9;
                        int _1668 = 1;
                        uint _1672 = _829;
                        int _1673 = 19;
                        int _1674 = 2;
                        _1653 = uint4(_14(_1655, _1656, _1657), _14(_1661, _1662, _1663), _14(_1666, _1667, _1668), _14(_1672, _1673, _1674));
                        _1066 = float(_1653.z);
                        _1066 = (_1613.w * _1162.z) + _1066;
                        _1687 = _1646 & uint4(8u, 64u, 8u, 64u);
                        _1691 = float4(_1687);
                        _1691 = min(_1691, 1.0f.xxxx);
                        _1696 = int3(_1653.xyw) + int3(-1, -1, -1);
                        float3 _1704 = float3(_1696);
                        _1702 = float4(_1704.x, _1704.y, _1704.z, _1702.w);
                        float2 _1714 = (_1702.xy * _1162.xy) + _1691.xy;
                        _1605 = float3(_1714.x, _1605.y, _1714.y);
                        _1066 *= _1605.x;
                        _1613.y = _1605.z * _1066;
                        uint _1728 = _829;
                        int _1729 = 22;
                        int _1730 = 2;
                        uint _1734 = _829;
                        int _1735 = 25;
                        int _1736 = 2;
                        uint _1740 = _829;
                        int _1741 = 18;
                        int _1742 = 1;
                        uint3 _1744 = uint3(_14(_1728, _1729, _1730), _14(_1734, _1735, _1736), _14(_1740, _1741, _1742));
                        _1653 = uint4(_1744.x, _1744.y, _1653.z, _1744.z);
                        _834 = float(_1653.w);
                        _834 = (_1702.z * _1162.z) + _834;
                        int2 _1762 = int2(_1653.xy) + int2(-1, -1);
                        _1757 = int3(_1762.x, _1757.y, _1762.y);
                        float2 _1767 = float2(_1757.xz);
                        _1605 = float3(_1767.x, _1605.y, _1767.y);
                        float2 _1777 = (_1605.xz * _1162.xy) + _1691.zw;
                        _1605 = float3(_1777.x, _1605.y, _1777.y);
                        _429.w = _834 * _1605.x;
                        float2 _1789 = _429.xw * _1605.yz;
                        _1613 = float4(_1789.x, _1613.y, _1789.y, _1613.w);
                        _429.x = (_429.x * _1605.y) + _1613.y;
                        _429.x = (_429.w * _1605.z) + _429.x;
                        _429.x = max(_429.x, 9.9999997473787516355514526367188e-05f);
                        _429.x = 1.0f / _429.x;
                        _1605 = _429.xxx * _1613.xyz;
                        _1824 = _420.yzw * _1605.xxx;
                        _420.y = _1445.w;
                        _420.z = _1399.w;
                        _1836 = _1605.xxx * _420.xyz;
                        _1842 = _1445.xyz * _1605.xxx;
                        _1848 = _1399.xyz * _1605.xxx;
                        _1471 = _1605.xxxx * _1471;
                        bool2 _1861 = bool4(_1605.yyyz.x != 0.0f.xxxx.x, _1605.yyyz.y != 0.0f.xxxx.y, _1605.yyyz.z != 0.0f.xxxx.z, _1605.yyyz.w != 0.0f.xxxx.w).xw;
                        _1143 = bool4(_1861.x, _1143.y, _1143.z, _1861.y);
                        if (_1143.x)
                        {
                            _1577 = _1646.yyyy & uint4(4u, 2u, 32u, 16u);
                            _1613 = float4(_1577);
                            _1613 = min(_1613, 1.0f.xxxx);
                            float2 _1884 = (_1613.yw * _1162.zx) + (-_1162.zx);
                            _1875 = float3(_1884.x, _1875.y, _1884.y);
                            float2 _1891 = _1875.xz + _1613.xz;
                            _1613 = float4(_1891.x, _1891.y, _1613.z, _1613.w);
                            uint2 _1896 = _1646.yy & uint2(256u, 128u);
                            _1646 = uint4(_1896.x, _1896.y, _1646.z, _1646.w);
                            float2 _1902 = float2(_1646.xy);
                            _1899 = float4(_1902.x, _1902.y, _1899.z, _1899.w);
                            float2 _1907 = min(_1899.xy, 1.0f.xx);
                            _1899 = float4(_1907.x, _1907.y, _1899.z, _1899.w);
                            _429.x = (_1899.y * _1162.y) + (-_1162.y);
                            _1613.z = _429.x + _1899.x;
                            float3 _1933 = (_1613.xyz * _RcpPoolDim_XY.xyz) + _580;
                            _1613 = float4(_1933.x, _1933.y, _1933.z, _1613.w);
                            _1702 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1613.xyz, 0.0f);
                            _1691 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1613.xyz, 0.0f);
                            _1948 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1613.xyz, 0.0f);
                            if (_1460.x)
                            {
                                _1613 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1613.xyz, 0.0f);
                            }
                            else
                            {
                                _1613.x = 0.0f;
                                _1613.y = 0.0f;
                                _1613.z = 0.0f;
                                _1613.w = 0.0f;
                            }
                            _1899.x = _1702.w;
                            _1899.y = _1691.w;
                            _1899.z = _1948.w;
                            _1824 = (_1702.xyz * _1605.yyy) + _1824;
                            _1836 = (_1899.xyz * _1605.yyy) + _1836;
                            _1842 = (_1691.xyz * _1605.yyy) + _1842;
                            _1848 = (_1948.xyz * _1605.yyy) + _1848;
                            _1471 = (_1613 * _1605.yyyy) + _1471;
                        }
                        if (_1143.w)
                        {
                            _1577 = _1646.wwww & uint4(4u, 2u, 32u, 16u);
                            _1613 = float4(_1577);
                            _1613 = min(_1613, 1.0f.xxxx);
                            float2 _2032 = (_1613.yw * _1162.zx) + (-_1162.zx);
                            _429 = float4(_2032.x, _429.y, _429.z, _2032.y);
                            float2 _2039 = _429.xw + _1613.xz;
                            _1613 = float4(_2039.x, _2039.y, _1613.z, _1613.w);
                            uint2 _2044 = _1646.ww & uint2(256u, 128u);
                            _912 = uint4(_2044.x, _912.y, _912.z, _2044.y);
                            float2 _2049 = float2(_912.xw);
                            _429 = float4(_2049.x, _429.y, _429.z, _2049.y);
                            float2 _2054 = min(_429.xw, 1.0f.xx);
                            _429 = float4(_2054.x, _429.y, _429.z, _2054.y);
                            _834 = (_429.w * _1162.y) + (-_1162.y);
                            _1613.z = _834 + _429.x;
                            float3 _2078 = (_1613.xyz * _RcpPoolDim_XY.xyz) + _580;
                            _1162 = float4(_2078.x, _2078.y, _2078.z, _1162.w);
                            _1613 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1162.xyz, 0.0f);
                            _1899 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1162.xyz, 0.0f);
                            _1702 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1162.xyz, 0.0f);
                            if (_1460.x)
                            {
                                _1162 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1162.xyz, 0.0f);
                            }
                            else
                            {
                                _1162.x = 0.0f;
                                _1162.y = 0.0f;
                                _1162.z = 0.0f;
                                _1162.w = 0.0f;
                            }
                            _2114.x = _1613.w;
                            _2114.y = _1899.w;
                            _2114.z = _1702.w;
                            _1824 = (_1613.xyz * _1605.zzz) + _1824;
                            _1836 = (_2114.xyz * _1605.zzz) + _1836;
                            _1842 = (_1899.xyz * _1605.zzz) + _1842;
                            _1848 = (_1702.xyz * _1605.zzz) + _1848;
                            _1471 = (_1162 * _1605.zzzz) + _1471;
                        }
                    }
                    else
                    {
                        _1824 = _420.yzw;
                        _1836.x = _420.x;
                        _1836.y = _1445.w;
                        _1836.z = _1399.w;
                        _1842 = _1445.xyz;
                        _1848 = _1399.xyz;
                    }
                }
                else
                {
                    _1143.x = int(_EntryCount_X_XY_LeakReduction.z) == 1;
                    if (_1143.x)
                    {
                        float3 _2189 = (_580 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                        _1162 = float4(_2189.x, _2189.y, _2189.z, _1162.w);
                        uint3 _2195 = uint3(int3(_1162.xyz));
                        _852 = uint4(_2195.x, _2195.y, _2195.z, _852.w);
                        _852.w = 0u;
                        _429.x = _APVResValidity.Load(int4(int3(_852.xyz), int(_852.w))).x;
                        _829 = uint(_Offset_LayerCount.w);
                        _736 = int(_829) == 1;
                        _1066 = _429.x * 255.0f;
                        _2218 = uint(_1066);
                        _2221 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                        _2221 = int(uint(_2221) | _ProbeVolumeLayerMask.z);
                        _2221 = int(uint(_2221) | _ProbeVolumeLayerMask.w);
                        _2221 = int(uint(_2221) & asuint(unity_RenderingLayer.x));
                        float _2250;
                        if (_2221 != 0)
                        {
                            _2250 = unity_RenderingLayer.x;
                        }
                        else
                        {
                            _2250 = asfloat(-1);
                        }
                        _2247 = _2250;
                        _1249 = int4(asuint(_2247.xxxx) & _ProbeVolumeLayerMask);
                        float _2268;
                        if (_1249.x != 0)
                        {
                            _2268 = _429.x;
                        }
                        else
                        {
                            _2268 = 0.0f;
                        }
                        _2247 = _2268;
                        uint3 _2278 = asuint(_429.xxx) >> uint3(8u, 16u, 24u);
                        _1268 = uint4(_2278.x, _2278.y, _2278.z, _1268.w);
                        _429.x = asfloat(asuint(_2247) | _1268.x);
                        float _2291;
                        if (_1249.y != 0)
                        {
                            _2291 = _429.x;
                        }
                        else
                        {
                            _2291 = _2247;
                        }
                        _429.x = _2291;
                        _2247 = asfloat(_1268.y | asuint(_429.x));
                        float _2310;
                        if (_1249.z != 0)
                        {
                            _2310 = _2247;
                        }
                        else
                        {
                            _2310 = _429.x;
                        }
                        _429.x = _2310;
                        _2247 = asfloat(_1268.z | asuint(_429.x));
                        float _2329;
                        if (_1249.w != 0)
                        {
                            _2329 = _2247;
                        }
                        else
                        {
                            _2329 = _429.x;
                        }
                        _429.x = _2329;
                        _912.x = asuint(_429.x) & 255u;
                        uint _2344;
                        if (_736)
                        {
                            _2344 = _2218;
                        }
                        else
                        {
                            _2344 = _912.x;
                        }
                        _912.x = _2344;
                        _736 = int(_912.x) != 255;
                        if (_736)
                        {
                            float3 _2362 = frac(_1162.xyz);
                            _1162 = float4(_2362.x, _2362.y, _2362.z, _1162.w);
                            float3 _2369 = (-_1162.xyz) + 1.0f.xxx;
                            _1399 = float4(_2369.x, _2369.y, _2369.z, _1399.w);
                            _834 = _1399.y * _1399.x;
                            _1066 = _1399.z * _834;
                            _852 = _912.xxxx & uint4(1u, 2u, 4u, 8u);
                            _305 = float(int(_852.x));
                            _1445 = _1162.xxyy * _1399.yyxx;
                            _2114 = _1399.zzzz * _1445.yyww;
                            uint3 _2402 = min(_852.yzw, uint3(1u, 1u, 1u));
                            _1268 = uint4(_2402.x, _2402.y, _1268.z, _2402.z);
                            _2405 = float3(int3(_1268.xyw));
                            _420 = _2114 * _2405.xxyy;
                            _1066 = (_1066 * _305) + _420.y;
                            _1066 = (_2114.w * _2405.y) + _1066;
                            _2247 = _1162.y * _1162.x;
                            _1399.x = _1399.z * _2247;
                            _2437 = _2405.z * _1399.x;
                            _1066 = (_1399.x * _2405.z) + _1066;
                            _834 = _1162.z * _834;
                            _2454 = _912.xxxx & uint4(16u, 32u, 64u, 128u);
                            _2454 = min(_2454, uint4(1u, 1u, 1u, 1u));
                            _2462 = float4(int4(_2454));
                            _429.x = _834 * _2462.x;
                            _834 = (_834 * _2462.x) + _1066;
                            _1445 = _1162.zzzz * _1445;
                            _1613 = _2462.yyzz * _1445;
                            _834 = (_1445.y * _2462.y) + _834;
                            _834 = (_1445.w * _2462.z) + _834;
                            _1066 = _1162.z * _2247;
                            _2247 = _2462.w * _1066;
                            _834 = (_1066 * _2462.w) + _834;
                            _834 = max(_834, 9.9999997473787516355514526367188e-05f);
                            _834 = 1.0f / _834;
                            _420 *= _834.xxxx;
                            float3 _2528 = (_420.xyy * float3(1.0f, 0.0f, 0.0f)) + (-_1162.xyz);
                            _1162 = float4(_2528.x, _2528.y, _2528.z, _1162.w);
                            float3 _2537 = (_420.zwz * float3(0.0f, 1.0f, 0.0f)) + _1162.xyz;
                            _1162 = float4(_2537.x, _2537.y, _2537.z, _1162.w);
                            _1066 = _834 * _2437;
                            float3 _2549 = (_1066.xxx * float3(1.0f, 1.0f, 0.0f)) + _1162.xyz;
                            _1162 = float4(_2549.x, _2549.y, _2549.z, _1162.w);
                            _429.x = _834 * _429.x;
                            float3 _2563 = (_429.xxx * float3(0.0f, 0.0f, 1.0f)) + _1162.xyz;
                            _1162 = float4(_2563.x, _2563.y, _2563.z, _1162.w);
                            _420 = _834.xxxx * _1613;
                            float3 _2576 = (_420.xyx * float3(1.0f, 0.0f, 1.0f)) + _1162.xyz;
                            _1162 = float4(_2576.x, _2576.y, _2576.z, _1162.w);
                            float3 _2585 = (_420.zww * float3(0.0f, 1.0f, 1.0f)) + _1162.xyz;
                            _1162 = float4(_2585.x, _2585.y, _2585.z, _1162.w);
                            float3 _2595 = (_2247.xxx * _834.xxx) + _1162.xyz;
                            _1162 = float4(_2595.x, _2595.y, _2595.z, _1162.w);
                            _580 = (_1162.xyz * _RcpPoolDim_XY.xyz) + _580;
                        }
                    }
                    _420 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _580, 0.0f);
                    _1445 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _580, 0.0f);
                    _1162 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _580, 0.0f);
                    bool2 _2625 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zzzw.x, 0.0f.xxxx.y < _FrameIndex_Weights.zzzw.y, 0.0f.xxxx.z < _FrameIndex_Weights.zzzw.z, 0.0f.xxxx.w < _FrameIndex_Weights.zzzw.w).xw;
                    _1143 = bool4(_2625.x, _1143.y, _1143.z, _2625.y);
                    if (_1143.x)
                    {
                        _1471 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _580, 0.0f);
                    }
                    else
                    {
                        _1471.x = 0.0f;
                        _1471.y = 0.0f;
                        _1471.z = 0.0f;
                        _1471.w = 0.0f;
                    }
                    if (_1143.w)
                    {
                        _580 = (_580 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                        uint3 _2654 = uint3(int3(_580));
                        _1268 = uint4(_2654.x, _2654.y, _2654.z, _1268.w);
                        _1268.w = 0u;
                        _580.x = _SkyShadingDirectionIndicesTex.Load(int4(int3(_1268.xyz), int(_1268.w))).x;
                        _580.x *= 255.0f;
                        _2672 = uint(_580.x);
                        _663 = int(_2672) == 255;
                        float3 _2691 = float3(asfloat(_SkyPrecomputedDirections.Load(_2672 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_2672 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_2672 * 12 + 8)));
                        _1399 = float4(_2691.x, _2691.y, _2691.z, _1399.w);
                        float3 _2695;
                        if (_663)
                        {
                            _2695 = 0.0f.xxx;
                        }
                        else
                        {
                            _2695 = _1399.xyz;
                        }
                        _438 = float4(_2695.x, _2695.y, _2695.z, _438.w);
                    }
                    else
                    {
                        _438.x = 0.0f;
                        _438.y = 0.0f;
                        _438.z = 0.0f;
                    }
                    _1824 = _420.xyz;
                    _1836.x = _420.w;
                    _1836.y = _1445.w;
                    _1836.z = _1162.w;
                    _1842 = _1445.xyz;
                    _1848 = _1162.xyz;
                }
            }
            else
            {
                _1824.x = 0.0f;
                _1824.y = 0.0f;
                _1824.z = 0.0f;
                _1836.x = 0.0f;
                _1836.y = 0.0f;
                _1836.z = 0.0f;
                _1842.x = 0.0f;
                _1842.y = 0.0f;
                _1842.z = 0.0f;
                _1848.x = 0.0f;
                _1848.y = 0.0f;
                _1848.z = 0.0f;
                _1471.x = 0.0f;
                _1471.y = 0.0f;
                _1471.z = 0.0f;
                _1471.w = 0.0f;
                _438.x = 0.0f;
                _438.y = 0.0f;
                _438.z = 0.0f;
            }
            _2743 = _1036 != (-1);
            if (_2743)
            {
                _2405 = _1836 + (-0.5f).xxx;
                float3 _2754 = _1824 * 4.0f.xxx;
                _2751 = float4(_2754.x, _2754.y, _2754.z, _2751.w);
                _2405 *= _2751.xxx;
                _2761 = _1842 + (-0.5f).xxx;
                float3 _2767 = _2751.yyy * _2761;
                _2751 = float4(_2767.x, _2767.y, _2751.z, _2767.z);
                _2761 = _1848 + (-0.5f).xxx;
                _2761 = _2751.zzz * _2761;
                float3 _2778;
                if (_1029 != 0)
                {
                    _2778 = _2405;
                }
                else
                {
                    _2778 = _1836;
                }
                _1836 = _2778;
                float3 _2787;
                if (_1029 != 0)
                {
                    _2787 = _2751.xyw;
                }
                else
                {
                    _2787 = _1842;
                }
                _1842 = _2787;
                float3 _2797;
                if (_1029 != 0)
                {
                    _2797 = _2761;
                }
                else
                {
                    _2797 = _1848;
                }
                _1848 = _2797;
                _1836.x = dot(_1836, _337.xyz);
                _1836.y = dot(_1842, _337.xyz);
                _1836.z = dot(_1848, _337.xyz);
                _580 = _1824 + _1836;
                float3 _2826 = _337.xyz * 0.48860251903533935546875f.xxx;
                _420 = float4(_420.x, _2826.x, _2826.y, _2826.z);
                _420.x = 0.2820948064327239990234375f;
                _429.x = dot(_420, _1471);
                _429.x *= _FrameIndex_Weights.z;
                _2841 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                _834 = dot(_438.xyz, _438.xyz);
                _2852 = _834 < 0.20000000298023223876953125f;
                _834 = rsqrt(_834);
                _420 = _834.xxxx * _438.xyzz;
                float4 _2864;
                if (_2852)
                {
                    _2864 = _337.xyzz;
                }
                else
                {
                    _2864 = _420;
                }
                _420 = _2864;
                float4 _2874;
                if (_2841.y)
                {
                    _2874 = _420;
                }
                else
                {
                    _2874 = _337.xyzz;
                }
                _420 = _2874;
                _438 = float4(_420.xyw.x, _420.xyw.y, _420.xyw.z, _438.w);
                _438.w = 1.0f;
                _1824.x = dot(unity_SHAr, _438);
                _1824.y = dot(unity_SHAg, _438);
                _1824.z = dot(unity_SHAb, _438);
                _466 = _420.ywzx * _420;
                _1836.x = dot(unity_SHBr, _466);
                _1836.y = dot(unity_SHBg, _466);
                _1836.z = dot(unity_SHBb, _466);
                _305 = _438.y * _438.y;
                _305 = (_438.x * _438.x) + (-_305);
                _1836 = (unity_SHC.xyz * _305.xxx) + _1836;
                _1824 += _1836;
                float3 _2954 = (_429.xxx * _1824) + _580;
                _429 = float4(_2954.x, _429.y, _2954.y, _2954.z);
                float3 _2959;
                if (_2841.x)
                {
                    _2959 = _429.xzw;
                }
                else
                {
                    _2959 = _580;
                }
                _580 = _2959;
                _580 *= _FrameIndex_Weights.yyy;
            }
            else
            {
                _337.w = 1.0f;
                _1824.x = dot(unity_SHAr, _337);
                _1824.y = dot(unity_SHAg, _337);
                _1824.z = dot(unity_SHAb, _337);
                _466 = _337.yzzx * _337.xyzz;
                _1836.x = dot(unity_SHBr, _466);
                _1836.y = dot(unity_SHBg, _466);
                _1836.z = dot(unity_SHBb, _466);
                _305 = _337.y * _337.y;
                _305 = (_337.x * _337.x) + (-_305);
                _1836 = (unity_SHC.xyz * _305.xxx) + _1836;
                _3030 = _1824 + _1836;
                _580 = _3030;
            }
            _1824 = _580;
        }
        else
        {
            _337.w = 1.0f;
            _1836.x = dot(unity_SHAr, _337);
            _1836.y = dot(unity_SHAg, _337);
            _1836.z = dot(unity_SHAb, _337);
            _466 = _337.yzzx * _337.xyzz;
            _1842.x = dot(unity_SHBr, _466);
            _1842.y = dot(unity_SHBg, _466);
            _1842.z = dot(unity_SHBb, _466);
            _305 = _337.y * _337.y;
            _305 = (_337.x * _337.x) + (-_305);
            _1842 = (unity_SHC.xyz * _305.xxx) + _1842;
            _1824 = _1836 + _1842;
        }
    }
    else
    {
        _1824.x = 0.0f;
        _1824.y = 0.0f;
        _1824.z = 0.0f;
    }
    float3 _3101 = float3(_195.xy, _195.z);
    _105.x = RecoveredShadow(_3101.xy,_3101.z);
    _305 = (-_MainLightShadowParams.x) + 1.0f;
    _305 = (_105.x * _MainLightShadowParams.x) + _305;
    _3132 = 0.0f >= _195.z;
    _3136 = _195.z >= 1.0f;
    _3132 = _3136 || _3132;
    _305 = _3132 ? 1.0f : _305;
    _195 = vs_TEXCOORD1 + (-_WorldSpaceCameraPos);
    _580.x = dot(_195, _195);
    _580.x = (_580.x * _MainLightShadowParams.z) + _MainLightShadowParams.w;
    _580.x = clamp(_580.x, 0.0f, 1.0f);
    _3168 = (-_305) + 1.0f;
    _305 = (_580.x * _3168) + _305;
    _3178 = int(_VirtualLightIndex);
    float3 _3187 = 1.0f.xxx + (-_VirtualLightColor[_3178]);
    _429 = float4(_3187.x, _3187.y, _3187.z, _429.w);
    float3 _3199 = (_ToggleIgnoreLightColor.xxx * _429.xyz) + _VirtualLightColor[_3178];
    _429 = float4(_3199.x, _3199.y, _3199.z, _429.w);
    _3168 = dot(_VirtualLightDir[_3178], _VirtualLightDir[_3178]);
    _3168 = max(_3168, 6.103515625e-05f);
    _3168 = rsqrt(_3168);
    _1836 = _3168.xxx * _VirtualLightDir[_3178];
    _3168 = dot(_337.xyz, _1836);
    _3224 = dot(_337.xyz, _330.xyz);
    _3230 = dot(_316, _330.xyz);
    _3230 = (-_3230) + 1.0f;
    _3224 = (_3224 * 0.769999980926513671875f) + _3168;
    _3243.x = (_126.y * 1.545454502105712890625f) + (-0.515151500701904296875f);
    _3251 = _3243.x * _3243.x;
    _3257 = _3243.x * _3251;
    _3262 = min(abs(_3243.x), 1.0f);
    _3243.x = ((-_3251) * _3243.x) + _3243.x;
    _3243.x = (_3262 * _3243.x) + _3257;
    _3251 = _3224 + (-_ShadeThreshold);
    _3251 = min(_3251, 1.0f);
    _3251 = (-_3243.x) + _3251;
    
    _3251 = (_3251 - .5 / max(.001, _ShadeSharpness)) * min(_ShadeSharpness, 1.65) + .5;
    _3251 = clamp(_3251, 0.0f, 1.0f);
    _580.x = (_3224 * 0.5f) + 0.5f;
    _3257 = _580.x + (-0.4000000059604644775390625f);
    _3257 *= 4.999999523162841796875f;
    _3257 = clamp(_3257, 0.0f, 1.0f);
    _3262 = (_3257 * (-2.0f)) + 3.0f;
    _3257 *= _3257;
    _3321 = _305 + 0.00048828125f;
    _3321 = clamp(_3321, 0.0f, 1.0f);
    _580.x = (_3262 * _3257) + (-0.20000000298023223876953125f);
    _580.x = (_3321 * _580.x) + 0.20000000298023223876953125f;
    _3257 = _580.x + (-_ReceiveShadowThreshold);
    _3257 = min(_3257, 1.0f);
    _3257 = (-_3243.x) + _3257;
    _3257 *= min(_ReceiveShadowSharpness, 6.0);
    _3257 = clamp(_3257, 0.0f, 1.0f);
    _3251 = _3257 * _3251;
    if (_460.x)
    {
        _1824 *= _EnvLightStrength.xxx;
    }
    else
    {
        _1824.x = 0.0f;
        _1824.y = 0.0f;
        _1824.z = 0.0f;
    }
    float3 _3381 = ((-_383) * _ShadeColor) + _133.xyz;
    _133 = float4(_3381.x, _3381.y, _3381.z, _133.w);
    float3 _3390 = (_3251.xxx * _133.xyz) + _394;
    _133 = float4(_3390.x, _3390.y, _3390.z, _133.w);
    float2 _3401 = max(float2(_ModelScale, _RimEdgeSoftness), float2(6.103515625e-05f, 0.00999999977648258209228515625f));
    _394 = float3(_3401.x, _3401.y, _394.z);
    _3262 = 1.0f / _394.x;
    _394.x = _RimWidth * 0.0005000000237487256526947021484375f;
    _3412.x = _394.x * _ScaledScreenParams.y;
    _206 = unity_OrthoParams.w == 0.0f;
    _3412.x *= transpose(unity_CameraProjection)[1].y;
    float2 _3434 = _3412.xx * float2(0.414200007915496826171875f, 0.625199973583221435546875f);
    _3412 = float3(_3434.x, _3412.y, _3434.y);
    float _3438;
    if (_206)
    {
        _3438 = _3412.x;
    }
    else
    {
        _3438 = _3412.z;
    }
    _3412.x = _3438;
    _211 = (_ZBufferParams.z * _57.z) + _ZBufferParams.w;
    _211 = 1.0f / _211;
    _460.x = unity_OrthoParams.w != 0.0f;
    _580.x = (-_ProjectionParams.y) + _ProjectionParams.z;
    _621.x = ((-_580.x) * _57.z) + _ProjectionParams.z;
    float _3481;
    if (_460.x)
    {
        _3481 = _621.x;
    }
    else
    {
        _3481 = _211;
    }
    _211 = _3481;
    _621.x = _3262 * _211;
    _621.x = rsqrt(_621.x);
    _3412.x *= _621.x;
    _3412.x *= 10.0f;
    _330.x = _316.z * _330.x;
    _330.x = (_330.z * _316.x) + (-_330.x);
    _3524 = int((0.0f < _330.x) ? 4294967295u : 0u);
    _3530 = int((_330.x < 0.0f) ? 4294967295u : 0u);
    _3524 += (-_3530);
    _621.x = float(_3524);
    _438.x = (_621.x * _3412.x) + _57.x;
    _438.y = _57.y;
    _621 = _438.xy + (-0.5f).xx;
    float2 _3562 = _ScaledScreenParams.xy + (-1.0f).xx;
    _438 = float4(_3562.x, _3562.y, _438.z, _438.w);
    _621 = max(_621, 0.0f.xx);
    _621 = min(_438.xy, _621);
    uint2 _3573 = uint2(_621);
    _852 = uint4(_3573.x, _3573.y, _852.z, _852.w);
    _852.z = 0u;
    _852.w = 0u;
    _3412.x = _CameraDepthTexture.Load(int3(int2(_852.xy), int(_852.w))).x;
    _621.x = (_ZBufferParams.z * _3412.x) + _ZBufferParams.w;
    _621.x = 1.0f / _621.x;
    _3412.x = ((-_580.x) * _3412.x) + _ProjectionParams.z;
    float _3614;
    if (_460.x)
    {
        _3614 = _3412.x;
    }
    else
    {
        _3614 = _621.x;
    }
    _3412.x = _3614;
    _3412.x = (-_211) + _3412.x;
    _3412.x = (_3412.x * _3262) + (-0.119999997317790985107421875f);
    _3412.x *= 16.66666412353515625f;
    _3412.x = clamp(_3412.x, 0.0f, 1.0f);
    _211 = (_3412.x * (-2.0f)) + 3.0f;
    _3412.x *= _3412.x;
    _3412.x *= _211;
    _330.x = max(_3230, 0.00999999977648258209228515625f);
    _330.x = log2(_330.x);
    _330.x *= _394.y;
    _330.x = exp2(_330.x);
    _330.x = _3412.x * _330.x;
    _330.x = min(_330.x, 1.0f);
    _330.x = _126.x * _330.x;
    _3694 = _RimLitThreshold * _RimLitStrength;
    _3694 *= _330.x;
    _394 = _3694.xxx * _RimLitColor;
    _3262 = _RimShadeThreshold * _RimShadeStrength;
    _330.x *= _3262;
    _1842 = _330.xxx * float3(_RimShadeColor.x, _RimShadeColor.y, _RimShadeColor.z);
    _3730 = 0.0f < _ToggleIgnoreNormalUnmapInRim;
    _316.x = dot(_316, _1836);
    float _3739;
    if (_3730)
    {
        _3739 = _316.x;
    }
    else
    {
        _3739 = _3224;
    }
    _3224 = _3739;
    _3224 += (-_ShadeThreshold);
    _3224 = min(_3224, 1.0f);
    _3224 = (-_3243.x) + _3224;
    _3224 *= _RimBlendSharpness;
    _3224 = clamp(_3224, 0.0f, 1.0f);
    _316.x = _3257 * _3224;
    _1836 = (_3694.xxx * _RimLitColor) + (-_1842);
    _1836 = (_316.xxx * _1836) + _1842;
    _3412.x = _305 * _3168;
    _3412.x = clamp(_3412.x, 0.0f, 1.0f);
    _1848 = _3412.xxx * _429.xyz;
    _412 = ((-_429.xyz) * _3412.xxx) + 1.0f.xxx;
    _412 = (float3(float3(_ToggleIgnoreMainLightInRim, _ToggleIgnoreMainLightInRim, _ToggleIgnoreMainLightInRim)) * _412) + _1848;
    _412 *= _1836;
    _316 = _316.xxx * _394;
    _316 = (_412 * float3(float3(_RimIntensity, _RimIntensity, _RimIntensity))) + _316;
    _3412.x = ((-_3224) * _3257) + 1.0f;
    _316 = (_1842 * _3412.xxx) + _316;
    _3730 = 0.0f < _ToggleInvSpecular;
    if (_3730)
    {
        _3230 = _3230;
        _3230 = clamp(_3230, 0.0f, 1.0f);
        _305 = _RimLitThreshold + (-_RimShadeThreshold);
        _305 = (_3251 * _305) + _RimShadeThreshold;
        _3168 = _3230 * _3230;
        _3168 *= _3168;
        _3730 = _3168 >= _305;
        _305 = float(_3730);
        _3168 = log2(_3230);
        _3168 *= _InvSpecExp;
        _3168 = exp2(_3168);
        _3168 = (_3168 * _126.z) + (-_InvSpecThreshold);
        _3168 *= _InvSpecSharpness;
        _3168 = clamp(_3168, 0.0f, 1.0f);
        _3412.x = ((-_305) * _126.x) + 1.0f;
        _3412.x *= _3168;
        _126.x = _3412.x * _InvSpecStrength;
        float3 _3941 = _126.xxx * float3(_InvSpecColor.x, _InvSpecColor.y, _InvSpecColor.z);
        _330 = float4(_3941.x, _330.y, _3941.y, _3941.z);
        float3 _3957 = _330.xzw * float3(float3(_ToggleInvSpecular, _ToggleInvSpecular, _ToggleInvSpecular));
        _330 = float4(_3957.x, _330.y, _3957.y, _3957.z);
    }
    else
    {
        _330.x = 0.0f;
        _330.z = 0.0f;
        _330.w = 0.0f;
    }
    _3730 = 0.0f < _ToggleSpecular;
    if (_3730)
    {
        _394 = (vs_TEXCOORD4 * _321.xxx) + vs_TEXCOORD6;
        _126.x = dot(_394, _394);
        _126.x = max(_126.x, 6.103515625e-05f);
        _126.x = rsqrt(_126.x);
        _394 = _126.xxx * _394;
        _126.x = dot(_337.xyz, _394);
        _126.x = clamp(_126.x, 0.0f, 1.0f);
        _126.x = log2(_126.x);
        _126.x *= _SpecExp;
        _126.x = exp2(_126.x);
        _126.x = (_126.x * _126.z) + (-_SpecThreshold);
        _126.x *= _SpecSharpness;
        _126.x = clamp(_126.x, 0.0f, 1.0f);
        _126.x *= _ToggleSpecular;
        _394 = _SpecColor * float3(float3(_SpecStrength, _SpecStrength, _SpecStrength));
        _394 = _429.xyz * _394;
        _394 *= _ToggleSpecular.xxx;
    }
    else
    {
        _394.x = 0.0f;
        _394.y = 0.0f;
        _394.z = 0.0f;
        _126.x = 0.0f;
    }
    _4075 = _4080;
    _4081 = max(_4076, _4082);
    _4081 = int(uint(_4081) & 1u);
    _4088.x = 0 - _4081;
    int _4094;
    if (_4075 != 0)
    {
        _4094 = _4088.x;
    }
    else
    {
        _4094 = _4081;
    }
    _4075 = _4094;
    _3730 = 0 < _4075;
    float2 _4105;
    if (_3730)
    {
        _4105 = _ScaledScreenParams.yx;
    }
    else
    {
        _4105 = _ScaledScreenParams.xy;
    }
    _3412 = float3(_4105.x, _3412.y, _4105.y);
    float2 _4123 = 1.0f.xx / float2(_3412.xz);
    _3412 = float3(_4123.x, _3412.y, _4123.y);
    float2 _4130 = _3412.xz * _57.xy;
    _412 = float3(_4130.x, _4130.y, _412.z);
    _3412.x = (_412.y * _ScaleBiasRt.x) + _ScaleBiasRt.y;
    _412.z = (-_3412.x) + 1.0f;
    _4147 = uint(_FPParams0.w);
    _4151 = min(_4147, 32u);
    _2743 = 0.5f < _ToggleAdditionalLightCurve;
    _466.y = 0.5f;
    _4159.y = 0.5f;
    _1842.x = 0.0f;
    _1842.y = 0.0f;
    _1842.z = 0.0f;
    _1848.x = 0.0f;
    _1848.y = 0.0f;
    _1848.z = 0.0f;
    _2405.x = 0.0f;
    _2405.y = 0.0f;
    _2405.z = 0.0f;
    _4170 = 0.0f;
    for (uint _4171 = 0u; _4171 < _4151; _4171++)
    {
        float3 _4202 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[int(_4171)].www) + _AdditionalLightsPosition[int(_4171)].xyz;
        _438 = float4(_4202.x, _4202.y, _4202.z, _438.w);
        _834 = dot(_438.xyz, _438.xyz);
        _834 = max(_834, 6.103515625e-05f);
        _1066 = rsqrt(_834);
        float3 _4218 = _1066.xxx * _438.xyz;
        _438 = float4(_4218.x, _4218.y, _4218.z, _438.w);
        _1066 = 1.0f / _834;
        _834 *= _AdditionalLightsAttenuation[int(_4171)].x;
        _305 = ((-_834) * _834) + 1.0f;
        _305 = max(_305, 0.0f);
        _305 *= _305;
        _834 = _305 * _1066;
        _305 = dot(_AdditionalLightsSpotDir[int(_4171)].xyz, _438.xyz);
        _305 = (_305 * _AdditionalLightsAttenuation[int(_4171)].z) + _AdditionalLightsAttenuation[int(_4171)].w;
        _305 = clamp(_305, 0.0f, 1.0f);
        _305 *= _305;
        _834 = _305 * _834;
        _2852 = _834 >= 0.00999999977648258209228515625f;
        _305 = float(_2852);
        _321 = dot(_438.xyz, _337.xyz);
        float3 _4285 = _834.xxx * _AdditionalLightsColor[int(_4171)].xyz;
        _2751 = float4(_4285.x, _4285.y, _4285.z, _2751.w);
        _2761 = _305.xxx * _2751.xyz;
        if (_2743)
        {
            _3168 = min(_321, 1.0f);
            _3168 = (-_3243.x) + _3168;
            _3168 = clamp(_3168, 0.0f, 1.0f);
            _3224 = min(_834, 1.0f);
            _466.x = _3168 * _3224;
            _4311 = _AdditionalLightCurveLUT.SampleLevel(sampler_AdditionalLightCurveLUT, _466.xy, 0.0f).x;
            float3 _4328 = _4311.xxx * _AdditionalLightsColor[int(_4171)].xyz;
            _438 = float4(_4328.x, _4328.y, _4328.z, _438.w);
            _4331 = (_438.xyz * _305.xxx) + _1842;
            _1842 = _4331;
        }
        else
        {
            _3168 = _321 + (-_AdditionalLightThreshold);
            _3168 = min(_3168, 1.0f);
            _3168 = (-_3243.x) + _3168;
            _3168 *= _AdditionalLightSharpness;
            _3168 = clamp(_3168, 0.0f, 1.0f);
            _1842 = (_3168.xxx * _2761) + _1842;
        }
        _321 = _321;
        _321 = clamp(_321, 0.0f, 1.0f);
        _1848 = (_321.xxx * _2761) + _1848;
        _2405 = (_2751.xyz * _305.xxx) + _2405;
        _4170 = (_834 * _305) + _4170;
    }
    float2 _4395 = _412.xz * _FPParams1.xy;
    _412 = float3(_4395.x, _412.y, _4395.y);
    uint2 _4401 = uint2(_412.xz);
    _4398 = uint3(_4401.x, _4398.y, _4401.y);
    uint2 _4407 = uint2(_FPParams1.zw);
    _782 = uint4(_4407.x, _4407.y, _782.z, _782.w);
    _4081 = (int(_4398.z) * int(_782.x)) + int(_4398.x);
    _4422.y = int(_782.y) * _4081;
    _1162.x = -unity_MatrixV[0].z;
    _1162.y = -unity_MatrixV[1].z;
    _1162.z = -unity_MatrixV[2].z;
    _195.x = dot(_1162.xyz, _195);
    _4446 = log2(_195.x);
    float _4452;
    if (_206)
    {
        _4452 = _4446;
    }
    else
    {
        _4452 = _195.x;
    }
    _4450 = _4452;
    _4450 = (_4450 * _FPParams0.x) + _FPParams0.y;
    _4467 = uint(_4450);
    _517 = uint(_FPParams2.x);
    _517 += 4294967295u;
    _4475 = int(_782.y) + 2;
    _4467 = min(_4467, _517);
    _517 = uint(_4475) * _4467;
    _4422.x = (int(_4467) * _4475) + 2;
    _4493 = _517 >> 2u;
    int _4498 = int(_517);
    int _4499 = 0;
    int _4500 = 1;
    int _4504 = int(_517);
    int _4505 = 1;
    int _4506 = 1;
    int2 _4508 = int2(_20(_4498, _4499, _4500), _20(_4504, _4505, _4506));
    _522 = int3(_4508.x, _522.y, _4508.y);
    int2 _4526 = int2(uint2(_522.xx) & asuint(urp_ZBins[int(_4493)].wy));
    _4088 = int3(_4526.x, _4088.y, _4526.y);
    _4529 = ~_522.xz;
    int2 _4543 = int2(uint2(_4529.xx) & asuint(urp_ZBins[int(_4493)].zx));
    _522 = int3(_4543.x, _4543.y, _522.z);
    int2 _4553 = int2(uint2(_522.xy) | uint2(_4088.xz));
    _522 = int3(_4553.x, _4553.y, _522.z);
    _522.x = int(uint(_522.z) & uint(_522.x));
    _4475 = int(uint(_4529.y) & uint(_522.y));
    _517 = uint(_4475) | uint(_522.x);
    _2751 = float4(_1842.x, _1842.y, _1842.z, _2751.w);
    _2761 = _1848;
    _4583 = _2405;
    _305 = _4170;
    _4529 = _4422.yx;
    _4588 = 0;
    _2218 = _517;
    while (true)
    {
        _4493 = _2218 >> 16u;
        _4598 = _4588;
        _4398.x = _2218;
        while (true)
        {
            _663 = _4598 == 0;
            _4609 = _4398.x & 65535u;
            _4614 = _4493 >= _4609;
            _663 = _4614 && _663;
            if (!_663)
            {
                break;
            }
            uint _4627 = _4398.x;
            int _4630 = 5;
            int _4631 = 11;
            _4626 = _14(_4627, _4630, _4631);
            _4633 = _4626.xxxx + uint4(_4529.xxyy);
            uint2 _4643 = _4633.yw >> uint2(2u, 2u);
            _845 = uint3(_4643.x, _4643.y, _845.z);
            int _4650 = int(_4633.x);
            int _4651 = 0;
            int _4652 = 1;
            int _4657 = int(_4633.y);
            int _4658 = 1;
            int _4659 = 1;
            int _4664 = int(_4633.z);
            int _4665 = 0;
            int _4666 = 1;
            int _4671 = int(_4633.w);
            int _4672 = 1;
            int _4673 = 1;
            _4646 = int4(_20(_4650, _4651, _4652), _20(_4657, _4658, _4659), _20(_4664, _4665, _4666), _20(_4671, _4672, _4673));
            _4676 = int2(uint2(_4646.xx) & asuint(urp_Tiles[int(_845.x)].wy));
            _927 = ~_4646;
            _4695 = int2(uint2(_927.xx) & asuint(urp_Tiles[int(_845.x)].zx));
            int2 _4714 = int2(uint2(_4676) | uint2(_4695));
            _4708 = int3(_4714.x, _4708.y, _4714.y);
            _3530 = int(uint(_4646.y) & uint(_4708.x));
            _789 = int(uint(_927.y) & uint(_4708.z));
            _3530 = int(uint(_3530) | uint(_789));
            int2 _4750 = int2(uint2(_4646.zz) & asuint(urp_ZBins[int(_845.y)].wy));
            _4708 = int3(_4750.x, _4708.y, _4750.y);
            int2 _4765 = int2(uint2(_927.zz) & asuint(urp_ZBins[int(_845.y)].zx));
            _4753 = int3(_4765.x, _4753.y, _4765.y);
            int2 _4775 = int2(uint2(_4753.xz) | uint2(_4708.xz));
            _4708 = int3(_4775.x, _4775.y, _4708.z);
            _789 = int(uint(_4646.w) & uint(_4708.x));
            _4708.x = int(uint(_927.w) & uint(_4708.y));
            _789 = int(uint(_789) | uint(_4708.x));
            _3530 = int(uint(_3530) & uint(_789));
            _789 = (-1) << (int(_4398.x) & 31);
            _3530 = int(uint(_3530) & uint(_789));
            _3524 = int(_4626) << 5;
            _4626 = _4493 + (-uint(_3524));
            _4626 = min(_4626, 31u);
            _4626 = (-_4626) + 31u;
            _4626 = 4294967295u >> (_4626 & 31u);
            _4598 = int(_4626 & uint(_3530));
            _3524 = int(_4398.x) + 32;
            _4398.x = uint(_3524) & 4294967264u;
        }
        _2218 = _4398.x;
        if (_4598 == 0)
        {
            break;
        }
        _4475 = 0 - _4598;
        _4493 = uint(_4475) & uint(_4598);
        _4446 = float(_4493);
        _4493 = asuint(_4446) >> 23u;
        _4475 = int(_4493) + (-127);
        _3524 = 1 << (_4475 & 31);
        _4588 = int(uint(_4598) ^ uint(_3524));
        _3524 = int(_2218) + (-32);
        _3524 = int(uint(_3524) & 65504u);
        _4475 += _3524;
        _4475 = int(_4147) + _4475;
        float3 _4911 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[_4475].www) + _AdditionalLightsPosition[_4475].xyz;
        _1162 = float4(_4911.x, _4911.y, _4911.z, _1162.w);
        _621.x = dot(_1162.xyz, _1162.xyz);
        _621.x = max(_621.x, 6.103515625e-05f);
        _4924 = rsqrt(_621.x);
        float3 _4932 = _4924.xxx * _1162.xyz;
        _1162 = float4(_4932.x, _4932.y, _4932.z, _1162.w);
        _4924 = 1.0f / _621.x;
        _621.x *= _AdditionalLightsAttenuation[_4475].x;
        _321 = ((-_621.x) * _621.x) + 1.0f;
        _321 = max(_321, 0.0f);
        _321 *= _321;
        _621.x = _321 * _4924;
        _321 = dot(_AdditionalLightsSpotDir[_4475].xyz, _1162.xyz);
        _321 = (_321 * _AdditionalLightsAttenuation[_4475].z) + _AdditionalLightsAttenuation[_4475].w;
        _321 = clamp(_321, 0.0f, 1.0f);
        _321 *= _321;
        _621.x = _321 * _621.x;
        _4614 = _621.x >= 0.00999999977648258209228515625f;
        _321 = float(_4614);
        _3168 = dot(_1162.xyz, _337.xyz);
        _4997 = _621.xxx * _AdditionalLightsColor[_4475].xyz;
        _5005 = _321.xxx * _4997;
        if (_2743)
        {
            _3224 = min(_3168, 1.0f);
            _3224 = (-_3243.x) + _3224;
            _3224 = clamp(_3224, 0.0f, 1.0f);
            _3230 = min(_621.x, 1.0f);
            _4159.x = _3224 * _3230;
            _5029 = _AdditionalLightCurveLUT.SampleLevel(sampler_AdditionalLightCurveLUT, _4159, 0.0f).x;
            float3 _5042 = _5029.xxx * _AdditionalLightsColor[_4475].xyz;
            _1162 = float4(_5042.x, _5042.y, _5042.z, _1162.w);
            _5045 = (_1162.xyz * _321.xxx) + _2751.xyz;
            _2751 = float4(_5045.x, _5045.y, _5045.z, _2751.w);
        }
        else
        {
            _3224 = _3168 + (-_AdditionalLightThreshold);
            _3224 = min(_3224, 1.0f);
            _3224 = (-_3243.x) + _3224;
            _3224 *= _AdditionalLightSharpness;
            _3224 = clamp(_3224, 0.0f, 1.0f);
            float3 _5082 = (_3224.xxx * _5005) + _2751.xyz;
            _2751 = float4(_5082.x, _5082.y, _5082.z, _2751.w);
        }
        _3168 = _3168;
        _3168 = clamp(_3168, 0.0f, 1.0f);
        _2761 = (_3168.xxx * _5005) + _2761;
        _4583 = (_4997 * _321.xxx) + _4583;
        _305 = (_621.x * _321) + _305;
    }
    _3243.x = max(_4583.y, _4583.x);
    _3243.x = max(_4583.z, _3243.x);
    _3243.x = max(_3243.x, 0.001000000047497451305389404296875f);
    _3730 = 0.0f < _AdditionalLightSumLimit;
    _3243.x = _AdditionalLightSumLimit / _3243.x;
    _3243.x = min(_3243.x, 1.0f);
    float _5138;
    if (_3730)
    {
        _5138 = _3243.x;
    }
    else
    {
        _5138 = 1.0f;
    }
    _3243.x = _5138;
    float3 _5150 = _3243.xxx * _2751.xyz;
    _337 = float4(_5150.x, _5150.y, _5150.z, _337.w);
    _1842 = _337.xyz * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength));
    _1848 = _3243.xxx * _2761;
    _2405 = _3243.xxx * _4583;
    _3243.x *= _305;
    _3243.x = clamp(_3243.x, 0.0f, 1.0f);
    _3730 = _126.x >= 0.00999999977648258209228515625f;
    _4170 = float(_3730);
    float3 _5203 = _1848 * float3(float3(_AdditionalLightSpecSpread, _AdditionalLightSpecSpread, _AdditionalLightSpecSpread));
    _2751 = float4(_5203.x, _5203.y, _5203.z, _2751.w);
    _3243.z = dot(_2751.xyz, 0.333000004291534423828125f.xxx);
    _3243.z = clamp(_3243.z, 0.0f, 1.0f);
    float2 _5225 = _3243.xz * float2(_AdditionalRimLightThreshold, _AdditionalLightApplyToSpec);
    _3243 = float3(_5225.x, _3243.y, _5225.y);
    _1848 = (_1848 * float3(float3(_AdditionalLightSpecSpread, _AdditionalLightSpecSpread, _AdditionalLightSpecSpread))) + (-1.0f).xxx;
    _1848 = (_3243.zzz * _1848) + 1.0f.xxx;
    _394 *= _1848;
    _394 = _126.xxx * _394;
    _394 = max(_394, _1842);
    float3 _5274 = ((-_337.xyz) * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _394;
    _337 = float4(_5274.x, _5274.y, _5274.z, _337.w);
    float3 _5283 = (_4170.xxx * _337.xyz) + _1842;
    _126 = float4(_5283.x, _126.y, _5283.y, _5283.z);
    float3 _5290 = _117.xxx * _126.xzw;
    _126 = float4(_5290.x, _126.y, _5290.y, _5290.z);
    float3 _5299 = _126.xzw * _AdditionalLightIntensity.xxx;
    _126 = float4(_5299.x, _126.y, _5299.y, _5299.z);
    float3 _5310 = (_3251.xxx * _126.xzw) + (-_126.xzw);
    _337 = float4(_5310.x, _5310.y, _5310.z, _337.w);
    float3 _5322 = (_ToggleIgnoreSpecularInShadow.xxx * _337.xyz) + _126.xzw;
    _126 = float4(_5322.x, _126.y, _5322.y, _5322.z);
    _3412 = (_2405 * _AdditionalRimLightMultply.xxx) + (-1.0f).xxx;
    _3412 = _3243.xxx * _3412;
    _316 = (_1836 * _3412) + _316;
    float3 _5344 = _429.xyz + _1824;
    _337 = float4(_5344.x, _5344.y, _5344.z, _337.w);
    _316 = _330.xzw + _316;
    _316 = _429.xyz * _316;
    float3 _5361 = (_133.xyz * _337.xyz) + _316;
    _133 = float4(_5361.x, _5361.y, _5361.z, _133.w);
    float3 _5368 = _126.xzw + _133.xyz;
    _126 = float4(_5368.x, _5368.y, _5368.z, _126.w);
    _305 = _EmissionBlendType;
    _305 = clamp(_305, 0.0f, 1.0f);
    _3412.x = _EmissionBlendType + (-1.0f);
    _3412.x = clamp(_3412.x, 0.0f, 1.0f);
    float3 _5390 = (_266 * _152.xyz) + _126.xyz;
    _133 = float4(_5390.x, _5390.y, _5390.z, _133.w);
    float3 _5400 = (_126.xyz * _284) + (-_133.xyz);
    _126 = float4(_5400.x, _5400.y, _5400.z, _126.w);
    float3 _5410 = (_305.xxx * _126.xyz) + _133.xyz;
    _126 = float4(_5410.x, _5410.y, _5410.z, _126.w);
    float3 _5420 = (_266 * _152.xyz) + (-_126.xyz);
    _133 = float4(_5420.x, _5420.y, _5420.z, _133.w);
    float3 _5432 = (_3412.xxx * _133.xyz) + _126.xyz;
    _5424 = float4(_5432.x, _5432.y, _5432.z, _5424.w);
    _3730 = 0.5f < _OuterGlowSingleMrtMode;
    _126.x = _OuterGlowStrength;
    float2 _5444;
    if (_3730)
    {
        _5444 = float2(_OuterGlowStrength, _OuterGlowSourceGroupId);
    }
    else
    {
        _5444 = _126.xx;
    }
    _5442 = float4(_5444.x, _5444.y, _5442.z, _5442.w);
    float _5460;
    if (_3730)
    {
        _5460 = _229.x;
    }
    else
    {
        _5460 = _126.x;
    }
    _5442.z = _5460;
    _5442.w = 0.0f;
    float3 _5474;
    if (_3730)
    {
        _5474 = 0.0f.xxx;
    }
    else
    {
        _5474 = _229.xxx;
    }
    _5472 = float4(_5474.x, _5474.y, _5474.z, _5472.w);
    _5472.w = 0.0f;
    _5424.w = _229.x;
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
    
    float3 clothRGB=max(_5424.rgb,0);
    float luminance=dot(clothRGB,float3(.2126,.7152,.0722));
    float bounce=smoothstep(.06,.34,luminance)*(1-smoothstep(.40,.96,luminance));
    _5424.rgb+=_DollDayFill*.34*bounce*max(float3(.86,.89,.96)-clothRGB,0);
    stage_output._5424 = _5424;
    stage_output._5442 = _5442;
    stage_output._5472 = _5472;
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
int cv_239=(int)0;
float cv_249=(float)0;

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
    cv_187 = _SpecDirAdj.xxyy * float4(0.0f, -1.0f, -1.0f, 0.0f);
    cv_198 = cv_187.zww + cv_187.xxy;
    cv_198 = (float3(_SpecDirAdj.z, _SpecDirAdj.z, _SpecDirAdj.z) * float3(0.0f, 1.0f, 0.0f)) + cv_198;
    cv_150 = cv_198.yyy * transpose(unity_ObjectToWorld)[1].xyz;
    cv_150 = (transpose(unity_ObjectToWorld)[0].xyz * cv_198.xxx) + cv_150;
    cv_150 = (transpose(unity_ObjectToWorld)[2].xyz * cv_198.zzz) + cv_150;
    cv_239 = int(_VirtualLightIndex);
    cv_198 = cv_150 + _VirtualLightDir[cv_239];
    cv_249 = dot(cv_198, cv_198);
    cv_249 = max(cv_249, 6.103515625e-05f);
    cv_249 = rsqrt(cv_249);
    cvvs_TEXCOORD6 = cv_249.xxx * cv_198;
    cvvs_TEXCOORD8 = 1.0f.xxxx;
    cv_187 = _NormalUnmapCenterOffset.xxyy * float4(0.0f, -1.0f, -1.0f, 0.0f);
    cv_198 = cv_187.zww + cv_187.xxy;
    cv_198 = (_NormalUnmapCenterOffset.zzz * float3(0.0f, 1.0f, 0.0f)) + cv_198;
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
