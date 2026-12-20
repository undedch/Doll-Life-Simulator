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
struct _791
{
    uint _m0[3];
};

struct _972
{
    uint _m0[1];
};

struct _1274
{
    uint _m0[1];
};

struct _1439
{
    uint _m0[3];
};

#ifndef SPIRV_CROSS_CONSTANT_ID_1
#define SPIRV_CROSS_CONSTANT_ID_1 0
#endif
static const int _4110 = SPIRV_CROSS_CONSTANT_ID_1;
static const uint _4111 = (uint(_4110) + 0u);
static const uint _4113 = (_4111 & 2147483648u);
static const int _4114 = int(_4113 + 0u);
static const int _4115 = (-_4110);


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
    float _137_m9;
    float _137_m10;
    float _137_m11;
    float _NormalUnmap;
    float3 _NormalUnmapCenterOffset;
    float _SDFBrightnessOffset;
    float _SDFFeather;
    float _SDFViewDirAmount;
    float _SDFPitch;
    float _SDFBackLightLimit;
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
    float _137_m53;
    float _137_m54;
    float _AdditionalLightStrength;
    float _AdditionalLightApplyToSpec;
    float _AdditionalLightSpecSpread;
    float _AdditionalLightSumLimit;
    float _AdditionalRimLightThreshold;
    float _AdditionalRimLightMultply;
    float _ToggleAdditionalLightCurve;
    float _137_m62;
    float _137_m63;
    float _137_m64;
    float _137_m65;
    float _137_m66;
    float4 _137_m67;
    float4 _137_m68;
    float _137_m69;
    float3 _137_m70;
    float3 _137_m71;
    float _137_m72;
    float _137_m73;
    float _137_m74;
    float _137_m75;
    float _137_m76;
    float _137_m77;
    float4 _137_m78;
    float4 _137_m79;
    float4 _137_m80;
    float4 _ExCheekColor;
    float _ExCheekIntensity;
    float4 _ExShyColor;
    float _ExShyIntensity;
    float4 _ExShadowColor;
    float _ExShadowIntensity;
    float4 _HeadBoneForward;
    float4 _HeadBoneUp;
    float4 _HeadBoneRight;
    float _137_m90;
    float _137_m91;
    float _OuterGlowStrength;
    float _OuterGlowSourceGroupId;



    float4 _MainLightWorldToShadow[20];
    float4 _CascadeShadowSplitSpheres0;
    float4 _CascadeShadowSplitSpheres1;
    float4 _CascadeShadowSplitSpheres2;
    float4 _CascadeShadowSplitSpheres3;
    float4 _CascadeShadowSplitSphereRadii;
    float4 _399_m6;
    float4 _399_m7;
    float4 _MainLightShadowParams;
    float4 _399_m9;
    float4 _399_m10;
    float4 _399_m11;
    float4 _399_m12;
    float4 _399_m13;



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


    float4 _1179_m2;
    float4 _1179_m3;

    float4 _1179_m5;
    float4 _1179_m6[2];
    float4 _1179_m7;
    float4 _1179_m8;
    float4 _1179_m9;
    float4 _1179_m10;
    float4 _1179_m11;
    float4 _1179_m12;
    float4 _1179_m13;
    float4 _1179_m14;
    float4 _1179_m15;
    float4 _1179_m16;
    float4 _1179_m17;
    float4 _1179_m18;
    float4 _1179_m19;







    float4 _1179_m27;
    float4 _1179_m28;
    float4 _1179_m29[4];
    float4 _1179_m30[4];
    float4 _1179_m31;
    float4 _1179_m32;
    float4 _1179_m33;


ByteAddressBuffer _AntiLeakData;
ByteAddressBuffer _SkyPrecomputedDirections;

    float4 _AdditionalLightsPosition[32];
    float4 _AdditionalLightsColor[32];
    float4 _AdditionalLightsAttenuation[32];
    float4 _AdditionalLightsSpotDir[32];
    float4 _4217_m4[32];
    float _4217_m5[32];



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
Texture2D<float4> _SDFMap;

Texture2D<float4> _ExpressionMap;
SamplerState sampler_ExpressionMap;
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
static float4 vs_TEXCOORD11;
static float3 vs_TEXCOORD6;
static float3 vs_TEXCOORD12;
static float4 _5420;
static float4 _5439;
static float4 _5469;

struct SPIRV_Cross_Input
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD3 : TEXCOORD2;
    float3 vs_TEXCOORD4 : TEXCOORD3;
    float3 vs_TEXCOORD6 : TEXCOORD4;
    float3 vs_TEXCOORD10 : TEXCOORD5;
    float4 vs_TEXCOORD11 : TEXCOORD6;
    float3 vs_TEXCOORD12 : TEXCOORD7;
    float4 gl_FragCoord : SV_Position;
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 _5420 : SV_Target0;
    float4 _5439 : SV_Target1;
    float4 _5469 : SV_Target2;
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
static float3 _337;
static float4 _369;
static float3 _376;
static float4 _392;
static float4 _407;
static float3 _417;
static float4 _424;
static bool4 _456;
static float4 _462;
static float3 _479;
static uint _513;
static int _517;
static bool _566;
static float _579;
static float3 _631;
static bool _653;
static bool3 _712;
static bool _720;
static float4 _752;
static uint3 _764;
static int _768;
static uint _806;
static uint4 _821;
static uint4 _829;
static uint3 _888;
static int3 _898;
static int _945;
static int _985;
static float3 _1006;
static bool _1128;
static uint2 _1138;
static int2 _1144;
static float _1186;
static int4 _1200;
static float4 _1304;
static float4 _1359;
static bool2 _1372;
static float4 _1383;
static uint4 _1405;
static bool _1431;
static float3 _1437;
static uint3 _1502;
static int4 _1510;
static float4 _1515;
static uint4 _1550;
static uint4 _1557;
static float _1585;
static uint4 _1596;
static float4 _1600;
static int3 _1605;
static float4 _1611;
static int3 _1672;
static float3 _1731;
static float3 _1743;
static float3 _1749;
static float3 _1755;
static bool2 _1765;
static float4 _1850;
static float4 _1861;
static float4 _1873;
static float4 _2018;
static uint _2120;
static int _2123;
static uint3 _2173;
static float3 _2292;
static float _2320;
static float _2326;
static uint4 _2343;
static float4 _2351;
static bool2 _2524;
static bool _2573;
static float4 _2646;
static float3 _2656;
static float _2740;
static bool _2744;
static float3 _2922;
static float _3001;
static float _3058;
static float _3107;
static float _3113;
static float _3126;
static float _3133;
static float _3137;
static float _3141;
static float2 _3197;
static float _3229;
static float _3257;
static float3 _3416;
static float _3440;
static float3 _3446;
static int _3553;
static uint4 _3608;
static float _3755;
static uint _4176;
static float2 _4187;
static float _4232;
static bool _4297;
static float _4337;
static float _4344;
static float4 _4364;
static uint2 _4426;
static uint4 _4442;
static float _4467;
static int _4497;
static uint _4516;
static int3 _4520;
static int2 _4538;
static int _4613;
static int _4627;
static bool _4637;
static int4 _4720;
static int2 _4723;
static int _4807;
static float _4965;
static bool _5024;
static float3 _5046;
static float3 _5054;
static float _5062;
static float _5070;
static float3 _5084;
static bool _5431;
static bool _5492;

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
    _337 = ((-vs_TEXCOORD3) * _305.xxx) + vs_TEXCOORD10;
    _337 = (float3(float3(_NormalUnmap, _NormalUnmap, _NormalUnmap)) * _337) + _316;
    _305 = dot(_337, _337);
    _305 = max(_305, 6.103515625e-05f);
    _305 = rsqrt(_305);
    float3 _373 = _305.xxx * _337;
    _369 = float4(_373.x, _373.y, _373.z, _369.w);
    _376 = _ShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x).xyz;
    _337 = _376 * _ShadeColor;
    float3 _404 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres0.xyz);
    _392 = float4(_404.x, _404.y, _404.z, _392.w);
    float3 _414 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres1.xyz);
    _407 = float4(_414.x, _414.y, _414.z, _407.w);
    _417 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres2.xyz);
    float3 _430 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres3.xyz);
    _424 = float4(_430.x, _430.y, _430.z, _424.w);
    _392.x = dot(_392.xyz, _392.xyz);
    _392.y = dot(_407.xyz, _407.xyz);
    _392.z = dot(_417, _417);
    _392.w = dot(_424.xyz, _424.xyz);
    _456 = bool4(_392.x < _CascadeShadowSplitSphereRadii.x, _392.y < _CascadeShadowSplitSphereRadii.y, _392.z < _CascadeShadowSplitSphereRadii.z, _392.w < _CascadeShadowSplitSphereRadii.w);
    _462.x = float(_456.x);
    _462.y = float(_456.y);
    _462.z = float(_456.z);
    _462.w = float(_456.w);
    _479.x = _456.x ? (-1.0f) : (-0.0f);
    _479.y = _456.y ? (-1.0f) : (-0.0f);
    _479.z = _456.z ? (-1.0f) : (-0.0f);
    _479 = _462.yzw + _479;
    float3 _500 = max(_479, 0.0f.xxx);
    _462 = float4(_462.x, _500.x, _500.y, _500.z);
    _305 = dot(_462, float4(4.0f, 3.0f, 2.0f, 1.0f));
    _305 = (-_305) + 4.0f;
    _513 = uint(_305);
    _517 = int(_513) << 2;
    float3 _528 = vs_TEXCOORD1.yyy * _MainLightWorldToShadow[_517 + 1].xyz;
    _392 = float4(_528.x, _528.y, _528.z, _392.w);
    float3 _540 = (_MainLightWorldToShadow[_517].xyz * vs_TEXCOORD1.xxx) + _392.xyz;
    _392 = float4(_540.x, _540.y, _540.z, _392.w);
    float3 _553 = (_MainLightWorldToShadow[_517 + 2].xyz * vs_TEXCOORD1.zzz) + _392.xyz;
    _392 = float4(_553.x, _553.y, _553.z, _392.w);
    float3 _563 = _392.xyz + _MainLightWorldToShadow[_517 + 3].xyz;
    _392 = float4(_563.x, _563.y, _563.z, _392.w);
    _566 = 0.0f < _EnvLightStrength;
    if (_566)
    {
        if (_EnableProbeVolumes != 0u)
        {
            _579 = trunc(_FrameIndex_Weights.x);
            float2 _595 = (_579.xx * float2(2.0829999446868896484375f, 4.867000102996826171875f)) + _57.xy;
            _417 = float3(_595.x, _595.y, _417.z);
            _579 = dot(_417.xy, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f));
            _579 = frac(_579);
            _579 *= 52.98291778564453125f;
            _579 = frac(_579);
            float2 _616 = _579.xx * float2(100.0f, 1000.0f);
            _417 = float3(_616.x, _616.y, _417.z);
            float2 _621 = frac(_417.xy);
            _417 = float3(_621.x, _621.y, _417.z);
            float2 _628 = _417.xy + (-0.5f).xx;
            _417 = float3(_628.x, _628.y, _417.z);
            _631 = _417.yyy * unity_MatrixInvV[0].xyz;
            _417 = (unity_MatrixInvV[1].xyz * _417.xxx) + _631;
            _417 = (vs_TEXCOORD4 * _321.xxx) + _417;
            _653 = 0.0f < _MinEntryPos_Noise.w;
            _579 *= _MinEntryPos_Noise.w;
            _417 = (_579.xxx * _417) + vs_TEXCOORD1;
            float3 _669;
            if (_653)
            {
                _669 = _417;
            }
            else
            {
                _669 = vs_TEXCOORD1;
            }
            _417 = _669;
            _417 += (-_Offset_LayerCount.xyz);
            _417 = (_369.xyz * _Biases_NormalizationClamp.xxx) + _417;
            _417 = (_330.xyz * _Biases_NormalizationClamp.yyy) + _417;
            float3 _702 = _417 * _MaxLoadedCellInEntries_RcpIndirectionEntryDim.www;
            _424 = float4(_702.x, _702.y, _702.z, _424.w);
            float3 _707 = floor(_424.xyz);
            _424 = float4(_707.x, _707.y, _707.z, _424.w);
            _712 = bool4(_424.xyzx.x >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.x, _424.xyzx.y >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.y, _424.xyzx.z >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.z, _424.xyzx.w >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.w).xyz;
            _720 = _712.y && _712.x;
            _720 = _712.z && _720;
            _712 = bool4(_MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.x >= _424.xyzx.x, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.y >= _424.xyzx.y, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.z >= _424.xyzx.z, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.w >= _424.xyzx.w).xyz;
            _653 = _712.y && _712.x;
            _653 = _712.z && _653;
            _720 = _720 && _653;
            if (_720)
            {
                float3 _759 = _424.xyz + (-_MinEntryPos_Noise.xyz);
                _752 = float4(_759.x, _759.y, _759.z, _752.w);
                _764 = uint3(_752.xyz);
                _768 = (int(_764.y) * int(_EntryCount_X_XY_LeakReduction.x)) + int(_764.x);
                _768 = (int(_764.z) * int(_EntryCount_X_XY_LeakReduction.y)) + _768;
                _764 = uint3(_APVResCellIndices.Load(_768 * 12 + 0), _APVResCellIndices.Load(_768 * 12 + 4), _APVResCellIndices.Load(_768 * 12 + 8));
                _806 = _764.x >> 29u;
                _579 = float(_806);
                _579 *= 1.58496248722076416015625f;
                _579 = exp2(_579);
                _579 = round(_579);
                uint3 _826 = _764 & uint3(536870911u, 1023u, 1023u);
                _821 = uint4(_826.x, _826.y, _826.z, _821.w);
                uint _831 = _764.y;
                int _834 = 10;
                int _835 = 10;
                uint _837 = _764.z;
                int _840 = 10;
                int _841 = 10;
                uint _844 = _764.z;
                int _847 = 20;
                int _848 = 10;
                uint _850 = _764.y;
                int _853 = 20;
                int _854 = 10;
                _829 = uint4(_14(_831, _834, _835), _14(_837, _840, _841), _14(_844, _847, _848), _14(_850, _853, _854));
                _653 = int(_764.x) != (-1);
                float3 _869 = ((-_424.xyz) * _MinLoadedCellInEntries_IndirectionEntryDim.www) + _417;
                _424 = float4(_869.x, _869.y, _869.z, _424.w);
                _579 *= _PoolDim_MinBrickSize.w;
                float3 _880 = _424.xyz / _579.xxx;
                _424 = float4(_880.x, _880.y, _880.z, _424.w);
                float3 _885 = floor(_424.xyz);
                _424 = float4(_885.x, _885.y, _885.z, _424.w);
                _888 = uint3(_424.xyz);
                _888 = min(_888, uint3(26u, 26u, 26u));
                _898.x = 0 - int(_821.y);
                int2 _910 = int2(0, 0) - int2(_829.xw);
                _898 = int3(_898.x, _910.x, _910.y);
                _888 += uint3(_898);
                _829.x = _821.z;
                _712 = bool4(_888.xyzx.x < _829.xyzx.x, _888.xyzx.y < _829.xyzx.y, _888.xyzx.z < _829.xyzx.z, _888.xyzx.w < _829.xyzx.w).xyz;
                _720 = _712.y && _712.x;
                _720 = _712.z && _720;
                if (_720)
                {
                    _768 = int(_829.y) * int(_821.z);
                    _945 = (int(_888.x) * int(_829.y)) + int(_888.y);
                    _768 = (int(_888.z) * _768) + _945;
                    _768 = (int(_821.x) * 243) + _768;
                    _806 = _APVResIndex.Load(_768 * 4 + 0);
                }
                else
                {
                    _806 = 4294967295u;
                }
                _806 = _653 ? _806 : 4294967295u;
            }
            else
            {
                _806 = 4294967295u;
            }
            _985 = int((int(_806) != (-1)) ? 4294967295u : 0u);
            _945 = ~_985;
            if (_985 != 0)
            {
                _888.x = _806 >> 28u;
                _806 &= 268435455u;
                _579 = float(_806);
                _1006.x = _579 * _RcpPoolDim_XY.w;
                _752.z = floor(_1006.x);
                _1006.x = _PoolDim_MinBrickSize.y * _PoolDim_MinBrickSize.x;
                _579 = ((-_752.z) * _1006.x) + _579;
                _1006.x = _579 * _RcpPoolDim_XY.x;
                _752.y = floor(_1006.x);
                _579 = ((-_752.y) * _PoolDim_MinBrickSize.x) + _579;
                _752.x = floor(_579);
                _579 = float(_888.x);
                _579 *= 1.58496248722076416015625f;
                _579 = exp2(_579);
                _579 *= _PoolDim_MinBrickSize.w;
                _417 /= _579.xxx;
                _417 = frac(_417);
                float3 _1070 = _752.xyz + 0.5f.xxx;
                _424 = float4(_1070.x, _1070.y, _1070.z, _424.w);
                _417 = (_417 * 3.0f.xxx) + _424.xyz;
                _417 *= _RcpPoolDim_XY.xyz;
                _720 = int(_EntryCount_X_XY_LeakReduction.z) == 2;
                if (_720)
                {
                    float3 _1097 = (_417 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    _424 = float4(_1097.x, _1097.y, _1097.z, _424.w);
                    float3 _1102 = frac(_424.yzx);
                    _752 = float4(_1102.x, _1102.y, _1102.z, _752.w);
                    uint3 _1108 = uint3(int3(_424.xyz));
                    _829 = uint4(_1108.x, _1108.y, _1108.z, _829.w);
                    _829.w = 0u;
                    _579 = _APVResValidity.Load(int4(int3(_829.xyz), int(_829.w))).x;
                    _888.x = uint(_Offset_LayerCount.w);
                    _1128 = int(_888.x) == 1;
                    _1006.x = _579 * 255.0f;
                    _1138.x = uint(_1006.x);
                    _1144.x = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                    _1144.x = int(uint(_1144.x) | _ProbeVolumeLayerMask.z);
                    _1144.x = int(uint(_1144.x) | _ProbeVolumeLayerMask.w);
                    _1144.x = int(uint(_1144.x) & asuint(unity_RenderingLayer.x));
                    float _1190;
                    if (_1144.x != 0)
                    {
                        _1190 = unity_RenderingLayer.x;
                    }
                    else
                    {
                        _1190 = asfloat(-1);
                    }
                    _1186 = _1190;
                    _1200 = int4(asuint(_1186.xxxx) & _ProbeVolumeLayerMask);
                    _1186 = (_1200.x != 0) ? _579 : 0.0f;
                    uint3 _1221 = asuint(_579.xxx) >> uint3(8u, 16u, 24u);
                    _821 = uint4(_1221.x, _1221.y, _1221.z, _821.w);
                    _579 = asfloat(asuint(_1186) | _821.x);
                    _579 = (_1200.y != 0) ? _579 : _1186;
                    _1186 = asfloat(_821.y | asuint(_579));
                    _579 = (_1200.z != 0) ? _1186 : _579;
                    _1186 = asfloat(_821.z | asuint(_579));
                    _579 = (_1200.w != 0) ? _1186 : _579;
                    _806 = asuint(_579) & 255u;
                    uint _1265;
                    if (_1128)
                    {
                        _1265 = _1138.x;
                    }
                    else
                    {
                        _1265 = _806;
                    }
                    _806 = _1265;
                    _888.x = _AntiLeakData.Load(_806 * 4 + 0);
                    _829 = _888.xxxx & uint4(4u, 2u, 32u, 16u);
                    _407 = float4(_829);
                    _407 = min(_407, 1.0f.xxxx);
                    float2 _1301 = (_407.yw * _752.zx) + (-_752.zx);
                    _1006 = float3(_1301.x, _1301.y, _1006.z);
                    float2 _1309 = _407.xz + _1006.xy;
                    _1304 = float4(_1309.x, _1309.y, _1304.z, _1304.w);
                    _1138 = _888.xx & uint2(256u, 128u);
                    float2 _1319 = float2(_1138);
                    _1006 = float3(_1319.x, _1319.y, _1006.z);
                    float2 _1325 = min(_1006.xy, 1.0f.xx);
                    _1006 = float3(_1325.x, _1325.y, _1006.z);
                    _1186 = (_1006.y * _752.y) + (-_752.y);
                    _1304.z = _1186 + _1006.x;
                    _1006 = (_1304.xyz * _RcpPoolDim_XY.xyz) + _417;
                    _407 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1006, 0.0f).wxyz;
                    _1359 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1006, 0.0f);
                    _1304 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1006, 0.0f);
                    _1372 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                    if (_1372.x)
                    {
                        _1383 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1006, 0.0f);
                    }
                    else
                    {
                        _1383.x = 0.0f;
                        _1383.y = 0.0f;
                        _1383.z = 0.0f;
                        _1383.w = 0.0f;
                    }
                    if (_1372.y)
                    {
                        _1006 = (_1006 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                        uint3 _1408 = uint3(int3(_1006));
                        _1405 = uint4(_1408.x, _1408.y, _1408.z, _1405.w);
                        _1405.w = 0u;
                        _1006.x = _SkyShadingDirectionIndicesTex.Load(int4(int3(_1405.xyz), int(_1405.w))).x;
                        _1006.x *= 255.0f;
                        _1138.x = uint(_1006.x);
                        _1431 = int(_1138.x) == 255;
                        _1437 = float3(asfloat(_SkyPrecomputedDirections.Load(_1138.x * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_1138.x * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_1138.x * 12 + 8)));
                        float3 _1461;
                        if (_1431)
                        {
                            _1461 = 0.0f.xxx;
                        }
                        else
                        {
                            _1461 = _1437;
                        }
                        _1006 = _1461;
                    }
                    else
                    {
                        _1006.x = 0.0f;
                        _1006.y = 0.0f;
                        _1006.z = 0.0f;
                    }
                    _720 = int(_806) != 255;
                    if (_720)
                    {
                        uint _1477 = _888.x;
                        int _1480 = 1;
                        int _1481 = 2;
                        uint _1483 = _888.x;
                        int _1486 = 4;
                        int _1487 = 2;
                        uint _1489 = _888.x;
                        int _1492 = 7;
                        int _1493 = 2;
                        uint _1495 = _888.x;
                        int _1498 = 10;
                        int _1499 = 2;
                        _1405 = uint4(_14(_1477, _1480, _1481), _14(_1483, _1486, _1487), _14(_1489, _1492, _1493), _14(_1495, _1498, _1499));
                        _1502 = _888.xxx & uint3(1u, 8u, 64u);
                        _1437 = float3(_1502);
                        _1510 = int4(_1405) + int4(-1, -1, -1, -1);
                        _1515 = float4(_1510);
                        _579 = (_1515.x * _752.z) + _1437.x;
                        float2 _1528 = min(_1437.yz, 1.0f.xx);
                        _1437 = float3(_1528.x, _1528.y, _1437.z);
                        float2 _1538 = (_1515.yz * _752.xy) + _1437.xy;
                        _1437 = float3(_1538.x, _1538.y, _1437.z);
                        _579 *= _1437.x;
                        _1515.x = _1437.y * _579;
                        _1550 = _888.xxxx >> uint4(9u, 9u, 18u, 18u);
                        uint _1558 = _888.x;
                        int _1561 = 13;
                        int _1562 = 2;
                        uint _1565 = _888.x;
                        int _1568 = 16;
                        int _1569 = 2;
                        uint _1571 = _888.x;
                        int _1574 = 9;
                        int _1575 = 1;
                        uint _1578 = _888.x;
                        int _1581 = 19;
                        int _1582 = 2;
                        _1557 = uint4(_14(_1558, _1561, _1562), _14(_1565, _1568, _1569), _14(_1571, _1574, _1575), _14(_1578, _1581, _1582));
                        _1585 = float(_1557.z);
                        _1585 = (_1515.w * _752.z) + _1585;
                        _1596 = _1550 & uint4(8u, 64u, 8u, 64u);
                        _1600 = float4(_1596);
                        _1600 = min(_1600, 1.0f.xxxx);
                        _1605 = int3(_1557.xyw) + int3(-1, -1, -1);
                        float3 _1613 = float3(_1605);
                        _1611 = float4(_1613.x, _1613.y, _1613.z, _1611.w);
                        float2 _1623 = (_1611.xy * _752.xy) + _1600.xy;
                        _1437 = float3(_1623.x, _1437.y, _1623.y);
                        _1585 *= _1437.x;
                        _1515.y = _1437.z * _1585;
                        uint _1636 = _888.x;
                        int _1639 = 22;
                        int _1640 = 2;
                        uint _1643 = _888.x;
                        int _1646 = 25;
                        int _1647 = 2;
                        uint _1650 = _888.x;
                        int _1653 = 18;
                        int _1654 = 1;
                        uint3 _1656 = uint3(_14(_1636, _1639, _1640), _14(_1643, _1646, _1647), _14(_1650, _1653, _1654));
                        _1557 = uint4(_1656.x, _1656.y, _1557.z, _1656.z);
                        _424.x = float(_1557.w);
                        _424.x = (_1611.z * _752.z) + _424.x;
                        int2 _1677 = int2(_1557.xy) + int2(-1, -1);
                        _1672 = int3(_1677.x, _1672.y, _1677.y);
                        float2 _1682 = float2(_1672.xz);
                        _1437 = float3(_1682.x, _1437.y, _1682.y);
                        float2 _1692 = (_1437.xz * _752.xy) + _1600.zw;
                        _1437 = float3(_1692.x, _1437.y, _1692.y);
                        _424.x *= _1437.x;
                        _1515.z = _1437.z * _424.x;
                        _579 = (_579 * _1437.y) + _1515.y;
                        _579 = (_424.x * _1437.z) + _579;
                        _579 = max(_579, 9.9999997473787516355514526367188e-05f);
                        _579 = 1.0f / _579;
                        _1437 = _579.xxx * _1515.xyz;
                        _1731 = _407.yzw * _1437.xxx;
                        _407.y = _1359.w;
                        _407.z = _1304.w;
                        _1743 = _1437.xxx * _407.xyz;
                        _1749 = _1359.xyz * _1437.xxx;
                        _1755 = _1304.xyz * _1437.xxx;
                        _1383 = _1437.xxxx * _1383;
                        _1765 = bool4(_1437.yzyy.x != 0.0f.xxxx.x, _1437.yzyy.y != 0.0f.xxxx.y, _1437.yzyy.z != 0.0f.xxxx.z, _1437.yzyy.w != 0.0f.xxxx.w).xy;
                        if (_1765.x)
                        {
                            _1557 = _1550.yyyy & uint4(4u, 2u, 32u, 16u);
                            _1611 = float4(_1557);
                            _1611 = min(_1611, 1.0f.xxxx);
                            float2 _1789 = (_1611.yw * _752.zx) + (-_752.zx);
                            _1515 = float4(_1789.x, _1515.y, _1789.y, _1515.w);
                            float2 _1796 = _1515.xz + _1611.xz;
                            _1611 = float4(_1796.x, _1796.y, _1611.z, _1611.w);
                            uint2 _1801 = _1550.yy & uint2(256u, 128u);
                            _1405 = uint4(_1801.x, _1405.y, _1801.y, _1405.w);
                            float2 _1806 = float2(_1405.xz);
                            _1515 = float4(_1806.x, _1515.y, _1806.y, _1515.w);
                            float2 _1811 = min(_1515.xz, 1.0f.xx);
                            _1515 = float4(_1811.x, _1515.y, _1811.y, _1515.w);
                            _579 = (_1515.z * _752.y) + (-_752.y);
                            _1611.z = _579 + _1515.x;
                            float3 _1835 = (_1611.xyz * _RcpPoolDim_XY.xyz) + _417;
                            _1515 = float4(_1835.x, _1515.y, _1835.y, _1835.z);
                            _1611 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1515.xzw, 0.0f);
                            _1600 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1515.xzw, 0.0f);
                            _1850 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1515.xzw, 0.0f);
                            if (_1372.x)
                            {
                                _1861 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1515.xzw, 0.0f);
                            }
                            else
                            {
                                _1861.x = 0.0f;
                                _1861.y = 0.0f;
                                _1861.z = 0.0f;
                                _1861.w = 0.0f;
                            }
                            _1873.x = _1611.w;
                            _1873.y = _1600.w;
                            _1873.z = _1850.w;
                            _1731 = (_1611.xyz * _1437.yyy) + _1731;
                            _1743 = (_1873.xyz * _1437.yyy) + _1743;
                            _1749 = (_1600.xyz * _1437.yyy) + _1749;
                            _1755 = (_1850.xyz * _1437.yyy) + _1755;
                            _1383 = (_1861 * _1437.yyyy) + _1383;
                        }
                        if (_1765.y)
                        {
                            _1405 = _1550.wwww & uint4(4u, 2u, 32u, 16u);
                            _1515 = float4(_1405);
                            _1515 = min(_1515, 1.0f.xxxx);
                            float2 _1936 = (_1515.yw * _752.zx) + (-_752.zx);
                            _752 = float4(_1936.x, _752.y, _1936.y, _752.w);
                            float2 _1943 = _752.xz + _1515.xz;
                            _1515 = float4(_1943.x, _1943.y, _1515.z, _1515.w);
                            uint2 _1948 = _1550.ww & uint2(256u, 128u);
                            _764 = uint3(_1948.x, _764.y, _1948.y);
                            float2 _1953 = float2(_764.xz);
                            _752 = float4(_1953.x, _752.y, _1953.y, _752.w);
                            float2 _1958 = min(_752.xz, 1.0f.xx);
                            _752 = float4(_1958.x, _752.y, _1958.y, _752.w);
                            _579 = (_752.z * _752.y) + (-_752.y);
                            _1515.z = _579 + _752.x;
                            float3 _1982 = (_1515.xyz * _RcpPoolDim_XY.xyz) + _417;
                            _752 = float4(_1982.x, _1982.y, _1982.z, _752.w);
                            _1515 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _752.xyz, 0.0f);
                            _1873 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _752.xyz, 0.0f);
                            _1611 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _752.xyz, 0.0f);
                            if (_1372.x)
                            {
                                _752 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _752.xyz, 0.0f);
                            }
                            else
                            {
                                _752.x = 0.0f;
                                _752.y = 0.0f;
                                _752.z = 0.0f;
                                _752.w = 0.0f;
                            }
                            _2018.x = _1515.w;
                            _2018.y = _1873.w;
                            _2018.z = _1611.w;
                            _1731 = (_1515.xyz * _1437.zzz) + _1731;
                            _1743 = (_2018.xyz * _1437.zzz) + _1743;
                            _1749 = (_1873.xyz * _1437.zzz) + _1749;
                            _1755 = (_1611.xyz * _1437.zzz) + _1755;
                            _1383 = (_752 * _1437.zzzz) + _1383;
                        }
                    }
                    else
                    {
                        _1731 = _407.yzw;
                        _1743.x = _407.x;
                        _1743.y = _1359.w;
                        _1743.z = _1304.w;
                        _1749 = _1359.xyz;
                        _1755 = _1304.xyz;
                    }
                }
                else
                {
                    _720 = int(_EntryCount_X_XY_LeakReduction.z) == 1;
                    if (_720)
                    {
                        float3 _2091 = (_417 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                        _752 = float4(_2091.x, _2091.y, _2091.z, _752.w);
                        uint3 _2097 = uint3(int3(_752.xyz));
                        _829 = uint4(_2097.x, _2097.y, _2097.z, _829.w);
                        _829.w = 0u;
                        _579 = _APVResValidity.Load(int4(int3(_829.xyz), int(_829.w))).x;
                        _888.x = uint(_Offset_LayerCount.w);
                        _1128 = int(_888.x) == 1;
                        _1585 = _579 * 255.0f;
                        _2120 = uint(_1585);
                        _2123 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                        _2123 = int(uint(_2123) | _ProbeVolumeLayerMask.z);
                        _2123 = int(uint(_2123) | _ProbeVolumeLayerMask.w);
                        _2123 = int(uint(_2123) & asuint(unity_RenderingLayer.x));
                        float _2151;
                        if (_2123 != 0)
                        {
                            _2151 = unity_RenderingLayer.x;
                        }
                        else
                        {
                            _2151 = asfloat(-1);
                        }
                        _1304.x = _2151;
                        _1200 = int4(asuint(_1304.xxxx) & _ProbeVolumeLayerMask);
                        _1304.x = (_1200.x != 0) ? _579 : 0.0f;
                        _2173 = asuint(_579.xxx) >> uint3(8u, 16u, 24u);
                        _579 = asfloat(_2173.x | asuint(_1304.x));
                        float _2188;
                        if (_1200.y != 0)
                        {
                            _2188 = _579;
                        }
                        else
                        {
                            _2188 = _1304.x;
                        }
                        _579 = _2188;
                        _1304.x = asfloat(_2173.y | asuint(_579));
                        float _2206;
                        if (_1200.z != 0)
                        {
                            _2206 = _1304.x;
                        }
                        else
                        {
                            _2206 = _579;
                        }
                        _579 = _2206;
                        _1304.x = asfloat(_2173.z | asuint(_579));
                        float _2224;
                        if (_1200.w != 0)
                        {
                            _2224 = _1304.x;
                        }
                        else
                        {
                            _2224 = _579;
                        }
                        _579 = _2224;
                        _806 = asuint(_579) & 255u;
                        _806 = _1128 ? _2120 : _806;
                        _1128 = int(_806) != 255;
                        if (_1128)
                        {
                            float3 _2247 = frac(_752.xyz);
                            _752 = float4(_2247.x, _2247.y, _2247.z, _752.w);
                            float3 _2254 = (-_752.xyz) + 1.0f.xxx;
                            _1304 = float4(_2254.x, _2254.y, _2254.z, _1304.w);
                            _424.x = _1304.y * _1304.x;
                            _1585 = _1304.z * _424.x;
                            _829 = _806.xxxx & uint4(1u, 2u, 4u, 8u);
                            _305 = float(int(_829.x));
                            _1359 = _752.xxyy * _1304.yyxx;
                            _2018 = _1304.zzzz * _1359.yyww;
                            uint3 _2289 = min(_829.yzw, uint3(1u, 1u, 1u));
                            _821 = uint4(_2289.x, _2289.y, _821.z, _2289.z);
                            _2292 = float3(int3(_821.xyw));
                            _407 = _2018 * _2292.xxyy;
                            _1585 = (_1585 * _305) + _407.y;
                            _1585 = (_2018.w * _2292.y) + _1585;
                            _1304.x = _752.y * _752.x;
                            _2320 = _1304.z * _1304.x;
                            _2326 = _2292.z * _2320;
                            _1585 = (_2320 * _2292.z) + _1585;
                            _424.x = _752.z * _424.x;
                            _2343 = _806.xxxx & uint4(16u, 32u, 64u, 128u);
                            _2343 = min(_2343, uint4(1u, 1u, 1u, 1u));
                            _2351 = float4(int4(_2343));
                            _579 = _424.x * _2351.x;
                            _424.x = (_424.x * _2351.x) + _1585;
                            _1359 = _752.zzzz * _1359;
                            _1515 = _2351.yyzz * _1359;
                            _424.x = (_1359.y * _2351.y) + _424.x;
                            _424.x = (_1359.w * _2351.z) + _424.x;
                            _1585 = _752.z * _1304.x;
                            _1304.x = _2351.w * _1585;
                            _424.x = (_1585 * _2351.w) + _424.x;
                            _424.x = max(_424.x, 9.9999997473787516355514526367188e-05f);
                            _424.x = 1.0f / _424.x;
                            _407 *= _424.xxxx;
                            float3 _2431 = (_407.xyy * float3(1.0f, 0.0f, 0.0f)) + (-_752.xyz);
                            _752 = float4(_2431.x, _2431.y, _2431.z, _752.w);
                            float3 _2440 = (_407.zwz * float3(0.0f, 1.0f, 0.0f)) + _752.xyz;
                            _752 = float4(_2440.x, _2440.y, _2440.z, _752.w);
                            _1585 = _424.x * _2326;
                            float3 _2453 = (_1585.xxx * float3(1.0f, 1.0f, 0.0f)) + _752.xyz;
                            _752 = float4(_2453.x, _2453.y, _2453.z, _752.w);
                            _579 *= _424.x;
                            float3 _2466 = (_579.xxx * float3(0.0f, 0.0f, 1.0f)) + _752.xyz;
                            _752 = float4(_2466.x, _2466.y, _2466.z, _752.w);
                            _407 = _424.xxxx * _1515;
                            float3 _2479 = (_407.xyx * float3(1.0f, 0.0f, 1.0f)) + _752.xyz;
                            _752 = float4(_2479.x, _2479.y, _2479.z, _752.w);
                            float3 _2488 = (_407.zww * float3(0.0f, 1.0f, 1.0f)) + _752.xyz;
                            _752 = float4(_2488.x, _2488.y, _2488.z, _752.w);
                            float3 _2498 = (_1304.xxx * _424.xxx) + _752.xyz;
                            _752 = float4(_2498.x, _2498.y, _2498.z, _752.w);
                            _417 = (_752.xyz * _RcpPoolDim_XY.xyz) + _417;
                        }
                    }
                    _407 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _417, 0.0f);
                    _1359 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _417, 0.0f);
                    _752 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _417, 0.0f);
                    _2524 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                    if (_2524.x)
                    {
                        _1383 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _417, 0.0f);
                    }
                    else
                    {
                        _1383.x = 0.0f;
                        _1383.y = 0.0f;
                        _1383.z = 0.0f;
                        _1383.w = 0.0f;
                    }
                    if (_2524.y)
                    {
                        _417 = (_417 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                        uint3 _2556 = uint3(int3(_417));
                        _821 = uint4(_2556.x, _2556.y, _2556.z, _821.w);
                        _821.w = 0u;
                        _579 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_821.xyz), int(_821.w))).x;
                        _579 *= 255.0f;
                        _806 = uint(_579);
                        _2573 = int(_806) == 255;
                        float3 _2589 = float3(asfloat(_SkyPrecomputedDirections.Load(_806 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_806 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_806 * 12 + 8)));
                        _1304 = float4(_2589.x, _2589.y, _2589.z, _1304.w);
                        float3 _2593;
                        if (_2573)
                        {
                            _2593 = 0.0f.xxx;
                        }
                        else
                        {
                            _2593 = _1304.xyz;
                        }
                        _1006 = _2593;
                    }
                    else
                    {
                        _1006.x = 0.0f;
                        _1006.y = 0.0f;
                        _1006.z = 0.0f;
                    }
                    _1731 = _407.xyz;
                    _1743.x = _407.w;
                    _1743.y = _1359.w;
                    _1743.z = _752.w;
                    _1749 = _1359.xyz;
                    _1755 = _752.xyz;
                }
            }
            else
            {
                _1731.x = 0.0f;
                _1731.y = 0.0f;
                _1731.z = 0.0f;
                _1743.x = 0.0f;
                _1743.y = 0.0f;
                _1743.z = 0.0f;
                _1749.x = 0.0f;
                _1749.y = 0.0f;
                _1749.z = 0.0f;
                _1755.x = 0.0f;
                _1755.y = 0.0f;
                _1755.z = 0.0f;
                _1383.x = 0.0f;
                _1383.y = 0.0f;
                _1383.z = 0.0f;
                _1383.w = 0.0f;
                _1006.x = 0.0f;
                _1006.y = 0.0f;
                _1006.z = 0.0f;
            }
            _720 = _945 != (-1);
            if (_720)
            {
                _2292 = _1743 + (-0.5f).xxx;
                float3 _2649 = _1731 * 4.0f.xxx;
                _2646 = float4(_2649.x, _2649.y, _2649.z, _2646.w);
                _2292 *= _2646.xxx;
                _2656 = _1749 + (-0.5f).xxx;
                float3 _2662 = _2646.yyy * _2656;
                _2646 = float4(_2662.x, _2662.y, _2646.z, _2662.z);
                _2656 = _1755 + (-0.5f).xxx;
                _2656 = _2646.zzz * _2656;
                float3 _2673;
                if (_985 != 0)
                {
                    _2673 = _2292;
                }
                else
                {
                    _2673 = _1743;
                }
                _1743 = _2673;
                float3 _2682;
                if (_985 != 0)
                {
                    _2682 = _2646.xyw;
                }
                else
                {
                    _2682 = _1749;
                }
                _1749 = _2682;
                float3 _2692;
                if (_985 != 0)
                {
                    _2692 = _2656;
                }
                else
                {
                    _2692 = _1755;
                }
                _1755 = _2692;
                _1743.x = dot(_1743, _369.xyz);
                _1743.y = dot(_1749, _369.xyz);
                _1743.z = dot(_1755, _369.xyz);
                _417 = _1731 + _1743;
                float3 _2721 = _369.xyz * 0.48860251903533935546875f.xxx;
                _407 = float4(_407.x, _2721.x, _2721.y, _2721.z);
                _407.x = 0.2820948064327239990234375f;
                _579 = dot(_407, _1383);
                _579 *= _FrameIndex_Weights.z;
                bool2 _2737 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                _712 = bool3(_2737.x, _2737.y, _712.z);
                _2740 = dot(_1006, _1006);
                _2744 = _2740 < 0.20000000298023223876953125f;
                _2740 = rsqrt(_2740);
                _407 = _2740.xxxx * _1006.xyzz;
                float4 _2756;
                if (_2744)
                {
                    _2756 = _369.xyzz;
                }
                else
                {
                    _2756 = _407;
                }
                _407 = _2756;
                float4 _2766;
                if (_712.y)
                {
                    _2766 = _407;
                }
                else
                {
                    _2766 = _369.xyzz;
                }
                _407 = _2766;
                _424 = float4(_407.xyw.x, _407.xyw.y, _407.xyw.z, _424.w);
                _424.w = 1.0f;
                _1731.x = dot(unity_SHAr, _424);
                _1731.y = dot(unity_SHAg, _424);
                _1731.z = dot(unity_SHAb, _424);
                _462 = _407.ywzx * _407;
                _1743.x = dot(unity_SHBr, _462);
                _1743.y = dot(unity_SHBg, _462);
                _1743.z = dot(unity_SHBb, _462);
                _305 = _424.y * _424.y;
                _305 = (_424.x * _424.x) + (-_305);
                _1743 = (unity_SHC.xyz * _305.xxx) + _1743;
                _1731 += _1743;
                float3 _2846 = (_579.xxx * _1731) + _417;
                _424 = float4(_2846.x, _2846.y, _2846.z, _424.w);
                float3 _2851;
                if (_712.x)
                {
                    _2851 = _424.xyz;
                }
                else
                {
                    _2851 = _417;
                }
                _417 = _2851;
                _417 *= _FrameIndex_Weights.yyy;
            }
            else
            {
                _369.w = 1.0f;
                _1731.x = dot(unity_SHAr, _369);
                _1731.y = dot(unity_SHAg, _369);
                _1731.z = dot(unity_SHAb, _369);
                _462 = _369.yzzx * _369.xyzz;
                _1743.x = dot(unity_SHBr, _462);
                _1743.y = dot(unity_SHBg, _462);
                _1743.z = dot(unity_SHBb, _462);
                _305 = _369.y * _369.y;
                _305 = (_369.x * _369.x) + (-_305);
                _1743 = (unity_SHC.xyz * _305.xxx) + _1743;
                _2922 = _1731 + _1743;
                _417 = _2922;
            }
            _1731 = _417;
        }
        else
        {
            _369.w = 1.0f;
            _1743.x = dot(unity_SHAr, _369);
            _1743.y = dot(unity_SHAg, _369);
            _1743.z = dot(unity_SHAb, _369);
            _462 = _369.yzzx * _369.xyzz;
            _1749.x = dot(unity_SHBr, _462);
            _1749.y = dot(unity_SHBg, _462);
            _1749.z = dot(unity_SHBb, _462);
            _305 = _369.y * _369.y;
            _305 = (_369.x * _369.x) + (-_305);
            _1749 = (unity_SHC.xyz * _305.xxx) + _1749;
            _1731 = _1743 + _1749;
        }
    }
    else
    {
        _1731.x = 0.0f;
        _1731.y = 0.0f;
        _1731.z = 0.0f;
    }
    float3 _2993 = float3(_392.xy, _392.z);
    _3001 = RecoveredShadow(_2993.xy,_2993.z);
    _305 = (-_MainLightShadowParams.x) + 1.0f;
    _305 = (_3001 * _MainLightShadowParams.x) + _305;
    _720 = 0.0f >= _392.z;
    _456.x = _392.z >= 1.0f;
    _720 = _720 || _456.x;
    _305 = _720 ? 1.0f : _305;
    float3 _3041 = vs_TEXCOORD1 + (-_WorldSpaceCameraPos);
    _392 = float4(_3041.x, _3041.y, _3041.z, _392.w);
    _579 = dot(_392.xyz, _392.xyz);
    _579 = (_579 * _MainLightShadowParams.z) + _MainLightShadowParams.w;
    _579 = clamp(_579, 0.0f, 1.0f);
    _3058 = (-_305) + 1.0f;
    _305 = (_579 * _3058) + _305;
    _768 = int(_VirtualLightIndex);
    _417 = 1.0f.xxx + (-_VirtualLightColor[_768]);
    _417 = (_ToggleIgnoreLightColor.xxx * _417) + _VirtualLightColor[_768];
    _3058 = dot(_VirtualLightDir[_768], _VirtualLightDir[_768]);
    _3058 = max(_3058, 6.103515625e-05f);
    _3058 = rsqrt(_3058);
    _1743 = _3058.xxx * _VirtualLightDir[_768];
    _3058 = dot(_369.xyz, _1743);
    _3107 = dot(_369.xyz, _330.xyz);
    _3113 = dot(_316, _330.xyz);
    _3113 = (-_3113) + 1.0f;
    _3107 = (_3107 * 0.769999980926513671875f) + _3058;
    _3126 = (_126.y * 1.545454502105712890625f) + (-0.515151500701904296875f);
    _3133 = _3126 * _3126;
    _3137 = _3126 * _3133;
    _3141 = min(abs(_3126), 1.0f);
    _3126 = ((-_3133) * _3126) + _3126;
    _3126 = (_3141 * _3126) + _3137;
    _3133 = _3107 + (-_ShadeThreshold);
    _3133 = min(_3133, 1.0f);
    _3133 = (-_3126) + _3133;
    _3133 *= _ShadeSharpness;
    _3133 = clamp(_3133, 0.0f, 1.0f);
    _579 = (vs_TEXCOORD11.x * 0.5f) + 0.5f;
    _3137 = (-vs_TEXCOORD0.x) + 1.0f;
    _3141 = (-_3137) + vs_TEXCOORD0.x;
    _1749.x = (_579 * _3141) + _3137;
    _1749.y = vs_TEXCOORD0.y;
    _3197 = _SDFMap.SampleBias(sampler_LinearClamp, _1749.xy, _GlobalMipBias.x).xy;
    _3137 = _3197.x + _SDFBrightnessOffset;
    _3137 = (_SDFViewDirAmount * vs_TEXCOORD11.z) + _3137;
    _3137 = clamp(_3137, 0.0f, 1.0f);
    _3141 = vs_TEXCOORD11.y + (-_SDFFeather);
    _3229 = vs_TEXCOORD11.y + _SDFFeather;
    _3229 = (-_3141) + _3229;
    _3141 = _3137 + (-_3141);
    _3229 = 1.0f / _3229;
    _3141 *= _3229;
    _3141 = clamp(_3141, 0.0f, 1.0f);
    _3229 = (_3141 * (-2.0f)) + 3.0f;
    _3141 *= _3141;
    _3257 = _3141 * _3229;
    _720 = _3257 >= 0.5f;
    _1749.x = (_3229 * _3141) + (-_3133);
    float _3271;
    if (_720)
    {
        _3271 = _1749.x;
    }
    else
    {
        _3271 = 0.0f;
    }
    _1749.x = _3271;
    _3133 += _1749.x;
    _3133 = ((-_3229) * _3141) + _3133;
    _3133 = (_3197.y * _3133) + _3257;
    _3133 = _305 * _3133;
    if (_566)
    {
        _1731 *= _EnvLightStrength.xxx;
    }
    else
    {
        _1731.x = 0.0f;
        _1731.y = 0.0f;
        _1731.z = 0.0f;
    }
    float3 _3317 = ((-_376) * _ShadeColor) + _133.xyz;
    _133 = float4(_3317.x, _3317.y, _3317.z, _133.w);
    float3 _3326 = (_3133.xxx * _133.xyz) + _337;
    _133 = float4(_3326.x, _3326.y, _3326.z, _133.w);
    _376 = _ExpressionMap.SampleBias(sampler_ExpressionMap, vs_TEXCOORD0, _GlobalMipBias.x).xyz;
    float3 _3349 = (_133.xyz * _ExCheekColor.xyz) + (-_133.xyz);
    _424 = float4(_3349.x, _3349.y, _3349.z, _424.w);
    float3 _3356 = _376.xxx * _424.xyz;
    _424 = float4(_3356.x, _3356.y, _3356.z, _424.w);
    float3 _3368 = (_ExCheekIntensity.xxx * _424.xyz) + _133.xyz;
    _424 = float4(_3368.x, _3368.y, _3368.z, _424.w);
    float3 _3381 = (_424.xyz * _ExShyColor.xyz) + (-_424.xyz);
    _752 = float4(_3381.x, _3381.y, _3381.z, _752.w);
    float3 _3388 = _376.yyy * _752.xyz;
    _752 = float4(_3388.x, _3388.y, _3388.z, _752.w);
    float3 _3400 = (_ExShyIntensity.xxx * _752.xyz) + _424.xyz;
    _424 = float4(_3400.x, _3400.y, _3400.z, _424.w);
    float3 _3413 = (_424.xyz * _ExShadowColor.xyz) + (-_424.xyz);
    _752 = float4(_3413.x, _3413.y, _3413.z, _752.w);
    _3416 = _376.zzz * _752.xyz;
    _3416 = (_ExShadowIntensity.xxx * _3416) + _424.xyz;
    _133.x = max(_ModelScale, 6.103515625e-05f);
    _133.x = 1.0f / _133.x;
    _3440 = _RimWidth * 0.0005000000237487256526947021484375f;
    _3446.x = _3440 * _ScaledScreenParams.y;
    _720 = unity_OrthoParams.w == 0.0f;
    _3446.x *= transpose(unity_CameraProjection)[1].y;
    float2 _3467 = _3446.xx * float2(0.414200007915496826171875f, 0.625199973583221435546875f);
    _424 = float4(_3467.x, _3467.y, _424.z, _424.w);
    float _3471;
    if (_720)
    {
        _3471 = _424.x;
    }
    else
    {
        _3471 = _424.y;
    }
    _3446.x = _3471;
    _2740 = (_ZBufferParams.z * _57.z) + _ZBufferParams.w;
    _2740 = 1.0f / _2740;
    _2744 = unity_OrthoParams.w != 0.0f;
    _424.x = (-_ProjectionParams.y) + _ProjectionParams.z;
    _1006.x = ((-_424.x) * _57.z) + _ProjectionParams.z;
    float _3512;
    if (_2744)
    {
        _3512 = _1006.x;
    }
    else
    {
        _3512 = _2740;
    }
    _2740 = _3512;
    _1006.x = _133.x * _2740;
    _1006.x = rsqrt(_1006.x);
    _3446.x *= _1006.x;
    _3446.x *= 10.0f;
    _3440 = _316.z * _330.x;
    _3440 = (_330.z * _316.x) + (-_3440);
    _3553 = int((0.0f < _3440) ? 4294967295u : 0u);
    _1144.x = int((_3440 < 0.0f) ? 4294967295u : 0u);
    _3553 += (-_1144.x);
    _1006.x = float(_3553);
    _752.x = (_1006.x * _3446.x) + _57.x;
    _752.y = _57.y;
    float2 _3585 = _752.xy + (-0.5f).xx;
    _1006 = float3(_3585.x, _3585.y, _1006.z);
    float2 _3592 = _ScaledScreenParams.xy + (-1.0f).xx;
    _752 = float4(_3592.x, _3592.y, _752.z, _752.w);
    float2 _3598 = max(_1006.xy, 0.0f.xx);
    _1006 = float3(_3598.x, _3598.y, _1006.z);
    float2 _3605 = min(_752.xy, _1006.xy);
    _1006 = float3(_3605.x, _3605.y, _1006.z);
    uint2 _3611 = uint2(_1006.xy);
    _3608 = uint4(_3611.x, _3611.y, _3608.z, _3608.w);
    _3608.z = 0u;
    _3608.w = 0u;
    _3446.x = _CameraDepthTexture.Load(int3(int2(_3608.xy), int(_3608.w))).x;
    _1006.x = (_ZBufferParams.z * _3446.x) + _ZBufferParams.w;
    _1006.x = 1.0f / _1006.x;
    _3446.x = ((-_424.x) * _3446.x) + _ProjectionParams.z;
    float _3651;
    if (_2744)
    {
        _3651 = _3446.x;
    }
    else
    {
        _3651 = _1006.x;
    }
    _3446.x = _3651;
    _3446.x = (-_2740) + _3446.x;
    _3446.x = (_3446.x * _133.x) + (-0.119999997317790985107421875f);
    _3446.x *= 16.66666412353515625f;
    _3446.x = clamp(_3446.x, 0.0f, 1.0f);
    _2740 = (_3446.x * (-2.0f)) + 3.0f;
    _3446.x *= _3446.x;
    _3446.x *= _2740;
    _133.x = max(_3113, 0.00999999977648258209228515625f);
    _3440 = max(_RimEdgeSoftness, 0.00999999977648258209228515625f);
    _133.x = log2(_133.x);
    _133.x *= _3440;
    _133.x = exp2(_133.x);
    _133.x = _3446.x * _133.x;
    _133.x = min(_133.x, 1.0f);
    _133.x = _126.x * _133.x;
    _3440 = _RimLitThreshold * _RimLitStrength;
    _3440 *= _133.x;
    _1749 = _3440.xxx * float3(_RimLitColor.x, _RimLitColor.y, _RimLitColor.z);
    _3755 = _RimShadeThreshold * _RimShadeStrength;
    _133.x = _3755 * _133.x;
    _1755 = _133.xxx * _RimShadeColor;
    _566 = 0.0f < _ToggleIgnoreNormalUnmapInRim;
    _133.x = dot(_316, _1743);
    float _3779;
    if (_566)
    {
        _3779 = _133.x;
    }
    else
    {
        _3779 = _3107;
    }
    _133.x = _3779;
    _133.x += (-_ShadeThreshold);
    _133.x = min(_133.x, 1.0f);
    _3126 = (-_3126) + _133.x;
    _3126 *= _RimBlendSharpness;
    _3126 = clamp(_3126, 0.0f, 1.0f);
    _133.x = _305 * _3126;
    _316 = (_3440.xxx * float3(_RimLitColor.x, _RimLitColor.y, _RimLitColor.z)) + (-_1755);
    _316 = (_133.xxx * _316) + _1755;
    _3446.x = _305 * _3058;
    _3446.x = clamp(_3446.x, 0.0f, 1.0f);
    _1743 = _3446.xxx * _417;
    float3 _3850 = ((-_417) * _3446.xxx) + 1.0f.xxx;
    _424 = float4(_3850.x, _3850.y, _3850.z, _424.w);
    float3 _3869 = (float3(float3(_ToggleIgnoreMainLightInRim, _ToggleIgnoreMainLightInRim, _ToggleIgnoreMainLightInRim)) * _424.xyz) + _1743;
    _424 = float4(_3869.x, _3869.y, _3869.z, _424.w);
    float3 _3875 = _316 * _424.xyz;
    _424 = float4(_3875.x, _3875.y, _3875.z, _424.w);
    float3 _3881 = _133.xxx * _1749;
    _133 = float4(_3881.x, _3881.y, _3881.z, _133.w);
    float3 _3893 = (_424.xyz * _RimIntensity.xxx) + _133.xyz;
    _133 = float4(_3893.x, _3893.y, _3893.z, _133.w);
    _3446.x = ((-_3126) * _305) + 1.0f;
    float3 _3908 = (_1755 * _3446.xxx) + _133.xyz;
    _133 = float4(_3908.x, _3908.y, _3908.z, _133.w);
    _566 = 0.0f < _ToggleInvSpecular;
    if (_566)
    {
        _3113 = _3113;
        _3113 = clamp(_3113, 0.0f, 1.0f);
        _3126 = _RimLitThreshold + (-_RimShadeThreshold);
        _3126 = (_3133 * _3126) + _RimShadeThreshold;
        _305 = _3113 * _3113;
        _305 *= _305;
        _566 = _305 >= _3126;
        _3126 = float(_566);
        _305 = log2(_3113);
        _305 *= _InvSpecExp;
        _305 = exp2(_305);
        _305 += (-_InvSpecThreshold);
        _305 *= _InvSpecSharpness;
        _305 = clamp(_305, 0.0f, 1.0f);
        _3446.x = ((-_3126) * _126.x) + 1.0f;
        _3446.x *= _305;
        _126.x = _3446.x * _InvSpecStrength;
        float3 _3995 = _126.xxx * float3(_InvSpecColor.x, _InvSpecColor.y, _InvSpecColor.z);
        _126 = float4(_3995.x, _3995.y, _126.z, _3995.z);
        float3 _4011 = _126.xyw * float3(float3(_ToggleInvSpecular, _ToggleInvSpecular, _ToggleInvSpecular));
        _126 = float4(_4011.x, _4011.y, _126.z, _4011.z);
    }
    else
    {
        _126.x = 0.0f;
        _126.y = 0.0f;
        _126.w = 0.0f;
    }
    _566 = 0.0f < _ToggleSpecular;
    if (_566)
    {
        _1743 = (vs_TEXCOORD4 * _321.xxx) + vs_TEXCOORD6;
        _321 = dot(_1743, _1743);
        _321 = max(_321, 6.103515625e-05f);
        _321 = rsqrt(_321);
        _1743 = _321.xxx * _1743;
        _321 = dot(_369.xyz, _1743);
        _321 = clamp(_321, 0.0f, 1.0f);
        _321 = log2(_321);
        _321 *= _SpecExp;
        _321 = exp2(_321);
        _321 += (-_SpecThreshold);
        _321 *= _SpecSharpness;
        _321 = clamp(_321, 0.0f, 1.0f);
        _321 *= _ToggleSpecular;
        _1743 = _SpecColor * float3(float3(_SpecStrength, _SpecStrength, _SpecStrength));
        _1743 = _417 * _1743;
        _1743 *= float3(float3(_ToggleSpecular, _ToggleSpecular, _ToggleSpecular));
    }
    else
    {
        _1743.x = 0.0f;
        _1743.y = 0.0f;
        _1743.z = 0.0f;
        _321 = 0.0f;
    }
    _517 = _4114;
    _985 = max(_4110, _4115);
    _985 = int(uint(_985) & 1u);
    _945 = 0 - _985;
    _517 = (_517 != 0) ? _945 : _985;
    _566 = 0 < _517;
    float2 _4131;
    if (_566)
    {
        _4131 = _ScaledScreenParams.yx;
    }
    else
    {
        _4131 = _ScaledScreenParams.xy;
    }
    _424 = float4(_4131.x, _4131.y, _424.z, _424.w);
    float2 _4149 = 1.0f.xx / float2(_424.xy);
    _424 = float4(_4149.x, _4149.y, _424.z, _424.w);
    float2 _4156 = _424.xy * _57.xy;
    _424 = float4(_4156.x, _4156.y, _424.z, _424.w);
    _3446.x = (_424.y * _ScaleBiasRt.x) + _ScaleBiasRt.y;
    _424.z = (-_3446.x) + 1.0f;
    _513 = uint(_FPParams0.w);
    _4176 = min(_513, 32u);
    _3058 = (-_3137) + 1.0f;
    _2744 = 0.5f < _ToggleAdditionalLightCurve;
    _369.y = 0.5f;
    _4187.y = 0.5f;
    _330.x = 0.0f;
    _330.z = 0.0f;
    _330.w = 0.0f;
    _1749.x = 0.0f;
    _1749.y = 0.0f;
    _1749.z = 0.0f;
    _1755.x = 0.0f;
    _1755.y = 0.0f;
    _1755.z = 0.0f;
    _3107 = 0.0f;
    for (uint _4198 = 0u; _4198 < _4176; _4198++)
    {
        float3 _4229 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[int(_4198)].www) + _AdditionalLightsPosition[int(_4198)].xyz;
        _752 = float4(_4229.x, _4229.y, _4229.z, _752.w);
        _4232 = dot(_752.xyz, _752.xyz);
        _4232 = max(_4232, 6.103515625e-05f);
        _1585 = rsqrt(_4232);
        float3 _4246 = _1585.xxx * _752.xyz;
        _752 = float4(_4246.x, _4246.y, _4246.z, _752.w);
        _1585 = 1.0f / _4232;
        _4232 *= _AdditionalLightsAttenuation[int(_4198)].x;
        _3113 = ((-_4232) * _4232) + 1.0f;
        _3113 = max(_3113, 0.0f);
        _3113 *= _3113;
        _4232 = _3113 * _1585;
        _3113 = dot(_AdditionalLightsSpotDir[int(_4198)].xyz, _752.xyz);
        _3113 = (_3113 * _AdditionalLightsAttenuation[int(_4198)].z) + _AdditionalLightsAttenuation[int(_4198)].w;
        _3113 = clamp(_3113, 0.0f, 1.0f);
        _3113 *= _3113;
        _4232 = _3113 * _4232;
        _4297 = _4232 >= 0.00999999977648258209228515625f;
        _3113 = float(_4297);
        _3229 = dot(_752.xyz, vs_TEXCOORD12);
        _3229 = (-_3058) + _3229;
        _3257 = ((-_105.y) * _117) + _3229;
        _3257 = clamp(_3257, 0.0f, 1.0f);
        _2292 = _4232.xxx * _AdditionalLightsColor[int(_4198)].xyz;
        float3 _4331 = _3113.xxx * _2292;
        _2646 = float4(_4331.x, _4331.y, _4331.z, _2646.w);
        if (_2744)
        {
            _4337 = min(_4232, 1.0f);
            _369.x = _3257 * _4337;
            _4344 = _AdditionalLightCurveLUT.SampleLevel(sampler_AdditionalLightCurveLUT, _369.xy, 0.0f).x;
            float3 _4361 = _4344.xxx * _AdditionalLightsColor[int(_4198)].xyz;
            _752 = float4(_4361.x, _4361.y, _4361.z, _752.w);
            float3 _4372 = (_752.xyz * _3113.xxx) + _330.xzw;
            _4364 = float4(_4372.x, _4364.y, _4372.y, _4372.z);
            _330 = float4(_4364.xzw.x, _330.y, _4364.xzw.y, _4364.xzw.z);
        }
        else
        {
            float3 _4387 = (_3257.xxx * _2646.xyz) + _330.xzw;
            _330 = float4(_4387.x, _330.y, _4387.y, _4387.z);
        }
        _3229 = _3229;
        _3229 = clamp(_3229, 0.0f, 1.0f);
        _1749 = (_3229.xxx * _2646.xyz) + _1749;
        _1755 = (_2292 * _3113.xxx) + _1755;
        _3107 = (_4232 * _3113) + _3107;
    }
    float2 _4418 = _424.xz * _FPParams1.xy;
    _424 = float4(_4418.x, _4418.y, _424.z, _424.w);
    uint2 _4423 = uint2(_424.xy);
    _888 = uint3(_4423.x, _4423.y, _888.z);
    _4426 = uint2(_FPParams1.zw);
    _985 = (int(_888.y) * int(_4426.x)) + int(_888.x);
    _4442.w = _4426.y * uint(_985);
    _424.x = -unity_MatrixV[0].z;
    _424.y = -unity_MatrixV[1].z;
    _424.z = -unity_MatrixV[2].z;
    _392.x = dot(_424.xyz, _392.xyz);
    _4467 = log2(_392.x);
    float _4472;
    if (_720)
    {
        _4472 = _4467;
    }
    else
    {
        _4472 = _392.x;
    }
    _579 = _4472;
    _579 = (_579 * _FPParams0.x) + _FPParams0.y;
    _806 = uint(_579);
    _4442.x = uint(_FPParams2.x);
    _4442.x += 4294967295u;
    _4497 = int(_4426.y) + 2;
    _806 = min(_806, _4442.x);
    _4442.x = uint(_4497) * _806;
    _806 = (_806 * uint(_4497)) + 2u;
    _4516 = _4442.x >> 2u;
    int _4524 = int(_4442.x);
    int _4525 = 0;
    int _4526 = 1;
    int _4531 = int(_4442.x);
    int _4532 = 1;
    int _4533 = 1;
    int2 _4535 = int2(_20(_4524, _4525, _4526), _20(_4531, _4532, _4533));
    _4520 = int3(_4535.x, _4520.y, _4535.y);
    _4538 = int2(uint2(_4520.xx) & asuint(urp_ZBins[int(_4516)].wy));
    _1144 = ~_4520.xz;
    int2 _4568 = int2(uint2(_1144.xx) & asuint(urp_ZBins[int(_4516)].zx));
    _4520 = int3(_4568.x, _4568.y, _4520.z);
    int2 _4577 = int2(uint2(_4520.xy) | uint2(_4538));
    _4520 = int3(_4577.x, _4577.y, _4520.z);
    _4520.x = int(uint(_4520.z) & uint(_4520.x));
    _4497 = int(uint(_1144.y) & uint(_4520.y));
    _4442.x = uint(_4497) | uint(_4520.x);
    _2292 = _330.xzw;
    _2646 = float4(_1749.x, _1749.y, _1749.z, _2646.w);
    _2656 = _1755;
    _3113 = _3107;
    _3608.y = _806;
    _4613 = 0;
    _3608 = uint4(_4442.wx.x, _3608.y, _3608.z, _4442.wx.y);
    while (true)
    {
        _4516 = _3608.w >> 16u;
        _4627 = _4613;
        _888.x = _3608.w;
        while (true)
        {
            _4637 = _4627 == 0;
            _4426.x = _888.x & 65535u;
            _1431 = _4516 >= _4426.x;
            _4637 = _1431 && _4637;
            if (!_4637)
            {
                break;
            }
            uint _4657 = _888.x;
            int _4660 = 5;
            int _4661 = 11;
            _1138.x = _14(_4657, _4660, _4661);
            _829 = _3608.xxyy + _1138.xxxx;
            _4426 = _829.yw >> uint2(2u, 2u);
            int _4676 = int(_829.x);
            int _4677 = 0;
            int _4678 = 1;
            int _4683 = int(_829.y);
            int _4684 = 1;
            int _4685 = 1;
            int _4690 = int(_829.z);
            int _4691 = 0;
            int _4692 = 1;
            int _4697 = int(_829.w);
            int _4698 = 1;
            int _4699 = 1;
            _1200 = int4(_20(_4676, _4677, _4678), _20(_4683, _4684, _4685), _20(_4690, _4691, _4692), _20(_4697, _4698, _4699));
            int2 _4717 = int2(uint2(_1200.xx) & asuint(urp_Tiles[int(_4426.x)].wy));
            _898 = int3(_4717.x, _4717.y, _898.z);
            _4720 = ~_1200;
            _4723 = int2(uint2(_4720.xx) & asuint(urp_Tiles[int(_4426.x)].zx));
            int2 _4742 = int2(uint2(_4723) | uint2(_898.xy));
            _898 = int3(_4742.x, _4742.y, _898.z);
            _1144.x = int(uint(_1200.y) & uint(_898.x));
            _898.x = int(uint(_4720.y) & uint(_898.y));
            _1144.x = int(uint(_1144.x) | uint(_898.x));
            int2 _4783 = int2(uint2(_1200.zz) & asuint(urp_ZBins[int(_4426.y)].wy));
            _898 = int3(_4783.x, _4783.y, _898.z);
            _4723 = int2(uint2(_4720.zz) & asuint(urp_ZBins[int(_4426.y)].zx));
            int2 _4804 = int2(uint2(_4723) | uint2(_898.xy));
            _898 = int3(_4804.x, _4804.y, _898.z);
            _4807 = int(uint(_1200.w) & uint(_898.x));
            _898.x = int(uint(_4720.w) & uint(_898.y));
            _4807 = int(uint(_4807) | uint(_898.x));
            _1144.x = int(uint(_4807) & uint(_1144.x));
            _4807 = (-1) << (int(_888.x) & 31);
            _1144.x = int(uint(_4807) & uint(_1144.x));
            _3553 = int(_1138.x) << 5;
            _1138.x = _4516 + (-uint(_3553));
            _1138.x = min(_1138.x, 31u);
            _1138.x = (-_1138.x) + 31u;
            _1138.x = 4294967295u >> (_1138.x & 31u);
            _4627 = int(_1138.x & uint(_1144.x));
            _3553 = int(_888.x) + 32;
            _888.x = uint(_3553) & 4294967264u;
        }
        _3608.w = _888.x;
        if (_4627 == 0)
        {
            break;
        }
        _4497 = 0 - _4627;
        _4516 = uint(_4497) & uint(_4627);
        _4467 = float(_4516);
        _4516 = asuint(_4467) >> 23u;
        _4497 = int(_4516) + (-127);
        _3553 = 1 << (_4497 & 31);
        _4613 = int(uint(_4627) ^ uint(_3553));
        _3553 = int(_3608.w) + (-32);
        _3553 = int(uint(_3553) & 65504u);
        _4497 += _3553;
        _4497 = int(_513) + _4497;
        _1006 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[_4497].www) + _AdditionalLightsPosition[_4497].xyz;
        _752.x = dot(_1006, _1006);
        _752.x = max(_752.x, 6.103515625e-05f);
        _4965 = rsqrt(_752.x);
        _1006 *= _4965.xxx;
        _4965 = 1.0f / _752.x;
        _752.x *= _AdditionalLightsAttenuation[_4497].x;
        _3229 = ((-_752.x) * _752.x) + 1.0f;
        _3229 = max(_3229, 0.0f);
        _3229 *= _3229;
        _752.x = _4965 * _3229;
        _3229 = dot(_AdditionalLightsSpotDir[_4497].xyz, _1006);
        _3229 = (_3229 * _AdditionalLightsAttenuation[_4497].z) + _AdditionalLightsAttenuation[_4497].w;
        _3229 = clamp(_3229, 0.0f, 1.0f);
        _3229 *= _3229;
        _752.x *= _3229;
        _5024 = _752.x >= 0.00999999977648258209228515625f;
        _3229 = float(_5024);
        _3257 = dot(_1006, vs_TEXCOORD12);
        _3257 = (-_3058) + _3257;
        _4337 = ((-_105.y) * _117) + _3257;
        _4337 = clamp(_4337, 0.0f, 1.0f);
        _5046 = _752.xxx * _AdditionalLightsColor[_4497].xyz;
        _5054 = _3229.xxx * _5046;
        if (_2744)
        {
            _5062 = min(_752.x, 1.0f);
            _4187.x = _4337 * _5062;
            _5070 = _AdditionalLightCurveLUT.SampleLevel(sampler_AdditionalLightCurveLUT, _4187, 0.0f).x;
            _1006 = _5070.xxx * _AdditionalLightsColor[_4497].xyz;
            _5084 = (_1006 * _3229.xxx) + _2292;
            _2292 = _5084;
        }
        else
        {
            _2292 = (_4337.xxx * _5054) + _2292;
        }
        _3257 = _3257;
        _3257 = clamp(_3257, 0.0f, 1.0f);
        float3 _5108 = (_3257.xxx * _5054) + _2646.xyz;
        _2646 = float4(_5108.x, _5108.y, _5108.z, _2646.w);
        _2656 = (_5046 * _3229.xxx) + _2656;
        _3113 = (_752.x * _3229) + _3113;
    }
    _3058 = max(_2656.y, _2656.x);
    _3058 = max(_2656.z, _3058);
    _3058 = max(_3058, 0.001000000047497451305389404296875f);
    _566 = 0.0f < _AdditionalLightSumLimit;
    _3058 = _AdditionalLightSumLimit / _3058;
    _3058 = min(_3058, 1.0f);
    _3058 = _566 ? _3058 : 1.0f;
    float3 _5151 = _3058.xxx * _2292;
    _330 = float4(_5151.x, _330.y, _5151.y, _5151.z);
    _1749 = _330.xzw * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength));
    _1755 = _3058.xxx * _2646.xyz;
    _2292 = _3058.xxx * _2656;
    _3058 *= _3113;
    _3058 = clamp(_3058, 0.0f, 1.0f);
    _566 = _321 >= 0.00999999977648258209228515625f;
    _3107 = float(_566);
    float3 _5200 = _1755 * float3(float3(_AdditionalLightSpecSpread, _AdditionalLightSpecSpread, _AdditionalLightSpecSpread));
    _2646 = float4(_5200.x, _5200.y, _5200.z, _2646.w);
    _3113 = dot(_2646.xyz, 0.333000004291534423828125f.xxx);
    _3113 = clamp(_3113, 0.0f, 1.0f);
    _3113 *= _AdditionalLightApplyToSpec;
    _1755 = (_1755 * float3(float3(_AdditionalLightSpecSpread, _AdditionalLightSpecSpread, _AdditionalLightSpecSpread))) + (-1.0f).xxx;
    _1755 = (_3113.xxx * _1755) + 1.0f.xxx;
    _1743 *= _1755;
    _1743 = _321.xxx * _1743;
    _1743 = max(_1743, _1749);
    float3 _5261 = ((-_330.xzw) * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _1743;
    _330 = float4(_5261.x, _330.y, _5261.y, _5261.z);
    float3 _5270 = (_3107.xxx * _330.xzw) + _1749;
    _330 = float4(_5270.x, _330.y, _5270.y, _5270.z);
    float3 _5277 = _117.xxx * _330.xzw;
    _330 = float4(_5277.x, _330.y, _5277.y, _5277.z);
    float3 _5286 = _330.xzw * _AdditionalLightIntensity.xxx;
    _330 = float4(_5286.x, _330.y, _5286.y, _5286.z);
    _1743 = (_3133.xxx * _330.xzw) + (-_330.xzw);
    float3 _5306 = (_ToggleIgnoreSpecularInShadow.xxx * _1743) + _330.xzw;
    _330 = float4(_5306.x, _5306.y, _5306.z, _330.w);
    _321 = _3058 * _AdditionalRimLightThreshold;
    _3446 = (_2292 * _AdditionalRimLightMultply.xxx) + (-1.0f).xxx;
    _3446 = _321.xxx * _3446;
    float3 _5330 = (_316 * _3446) + _133.xyz;
    _133 = float4(_5330.x, _5330.y, _5330.z, _133.w);
    _316 = _417 + _1731;
    float3 _5340 = _126.xyw + _133.xyz;
    _126 = float4(_5340.x, _5340.y, _126.z, _5340.z);
    float3 _5346 = _417 * _126.xyw;
    _126 = float4(_5346.x, _5346.y, _126.z, _5346.z);
    float3 _5354 = (_3416 * _316) + _126.xyw;
    _126 = float4(_5354.x, _5354.y, _126.z, _5354.z);
    float3 _5364 = (_330.xyz * _126.zzz) + _126.xyw;
    _126 = float4(_5364.x, _5364.y, _5364.z, _126.w);
    _305 = _EmissionBlendType;
    _305 = clamp(_305, 0.0f, 1.0f);
    _3416.x = _EmissionBlendType + (-1.0f);
    _3416.x = clamp(_3416.x, 0.0f, 1.0f);
    float3 _5386 = (_266 * _152.xyz) + _126.xyz;
    _133 = float4(_5386.x, _5386.y, _5386.z, _133.w);
    float3 _5396 = (_126.xyz * _284) + (-_133.xyz);
    _126 = float4(_5396.x, _5396.y, _5396.z, _126.w);
    float3 _5406 = (_305.xxx * _126.xyz) + _133.xyz;
    _126 = float4(_5406.x, _5406.y, _5406.z, _126.w);
    float3 _5416 = (_266 * _152.xyz) + (-_126.xyz);
    _133 = float4(_5416.x, _5416.y, _5416.z, _133.w);
    float3 _5428 = (_3416.xxx * _133.xyz) + _126.xyz;
    _5420 = float4(_5428.x, _5428.y, _5428.z, _5420.w);
    _5431 = 0.5f < _OuterGlowSingleMrtMode;
    _126.x = _OuterGlowStrength;
    float2 _5441;
    if (_5431)
    {
        _5441 = float2(_OuterGlowStrength, _OuterGlowSourceGroupId);
    }
    else
    {
        _5441 = _126.xx;
    }
    _5439 = float4(_5441.x, _5441.y, _5439.z, _5439.w);
    float _5457;
    if (_5431)
    {
        _5457 = _229.x;
    }
    else
    {
        _5457 = _126.x;
    }
    _5439.z = _5457;
    _5439.w = 0.0f;
    float3 _5471;
    if (_5431)
    {
        _5471 = 0.0f.xxx;
    }
    else
    {
        _5471 = _229.xxx;
    }
    _5469 = float4(_5471.x, _5471.y, _5471.z, _5469.w);
    _5469.w = 0.0f;
    _5420.w = _229.x;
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
    vs_TEXCOORD11 = stage_input.vs_TEXCOORD11;
    vs_TEXCOORD6 = stage_input.vs_TEXCOORD6;
    vs_TEXCOORD12 = stage_input.vs_TEXCOORD12;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._5420 = _5420;
    stage_output._5439 = _5439;
    stage_output._5469 = _5469;
    return stage_output;
}

struct CharacterVaryings{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD3 : TEXCOORD2;
    float3 vs_TEXCOORD4 : TEXCOORD3;
    float3 vs_TEXCOORD6 : TEXCOORD4;
    float3 vs_TEXCOORD10 : TEXCOORD5;
    float4 vs_TEXCOORD11 : TEXCOORD6;
    float3 vs_TEXCOORD12 : TEXCOORD7;
    float4 gl_FragCoord : SV_Position;
};
SPIRV_Cross_Output frag(CharacterVaryings i,bool front:SV_IsFrontFace){SPIRV_Cross_Input p;p.vs_TEXCOORD0=i.vs_TEXCOORD0;p.vs_TEXCOORD1=i.vs_TEXCOORD1;p.vs_TEXCOORD3=i.vs_TEXCOORD3;p.vs_TEXCOORD4=i.vs_TEXCOORD4;p.vs_TEXCOORD6=i.vs_TEXCOORD6;p.vs_TEXCOORD10=i.vs_TEXCOORD10;p.vs_TEXCOORD11=i.vs_TEXCOORD11;p.vs_TEXCOORD12=i.vs_TEXCOORD12;p.gl_FragCoord=i.gl_FragCoord;p.gl_FrontFacing=front;return NativeCharacterFragment(p);}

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
float4 cvvs_TEXCOORD11=(float4)0;
float3 cvvs_TEXCOORD12=(float3)0;





float4 cv_15=(float4)0;
float4 cv_82=(float4)0;
float cv_105=(float)0;
bool cv_143=(bool)0;
float3 cv_150=(float3)0;
float4 cv_187=(float4)0;
float3 cv_198=(float3)0;
float3 cv_212=(float3)0;
int cv_236=(int)0;
float cv_246=(float)0;
float cv_407=(float)0;
bool cv_414=(bool)0;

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
    cv_198 = (_SpecDirAdj.zzz * float3(0.0f, 1.0f, 0.0f)) + cv_198;
    cv_212 = cv_198.yyy * transpose(unity_ObjectToWorld)[1].xyz;
    cv_212 = (transpose(unity_ObjectToWorld)[0].xyz * cv_198.xxx) + cv_212;
    cv_212 = (transpose(unity_ObjectToWorld)[2].xyz * cv_198.zzz) + cv_212;
    cv_236 = int(_VirtualLightIndex);
    cv_198 = cv_212 + _VirtualLightDir[cv_236];
    cv_246 = dot(cv_198, cv_198);
    cv_246 = max(cv_246, 6.103515625e-05f);
    cv_246 = rsqrt(cv_246);
    cvvs_TEXCOORD6 = cv_246.xxx * cv_198;
    cvvs_TEXCOORD8 = 1.0f.xxxx;
    cv_187 = _NormalUnmapCenterOffset.xxyy * float4(0.0f, -1.0f, -1.0f, 0.0f);
    cv_198 = cv_187.zww + cv_187.xxy;
    cv_198 = (_NormalUnmapCenterOffset.zzz * float3(0.0f, 1.0f, 0.0f)) + cv_198;
    cv_212 = cv_198.yyy * transpose(unity_ObjectToWorld)[1].xyz;
    cv_212 = (transpose(unity_ObjectToWorld)[0].xyz * cv_198.xxx) + cv_212;
    cv_212 = (transpose(unity_ObjectToWorld)[2].xyz * cv_198.zzz) + cv_212;
    cv_212 += transpose(unity_ObjectToWorld)[3].xyz;
    cv_212 = cv_15.xyz + (-cv_212);
    cvvs_TEXCOORD10 = cv_212;
    cv_198.x = dot(cv_150, cv_150);
    cv_198.x = max(cv_198.x, 6.103515625e-05f);
    cv_198.x = rsqrt(cv_198.x);
    cv_198 = cv_150 * cv_198.xxx;
    cv_150.x = dot(_HeadBoneForward.xyz, cv_198);
    cvvs_TEXCOORD11.z = cv_150.x * 0.5f;
    cv_198.x = dot(_VirtualLightDir[cv_236], _VirtualLightDir[cv_236]);
    cv_198.x = max(cv_198.x, 6.103515625e-05f);
    cv_198.x = rsqrt(cv_198.x);
    cv_198 = cv_198.xxx * _VirtualLightDir[cv_236];
    cv_105 = dot(_HeadBoneForward.xyz, cv_198);
    cv_150.x = dot(cv_198, _HeadBoneUp.xyz);
    cv_150 = ((-cv_150.xxx) * _HeadBoneUp.xyz) + cv_198;
    cv_198.x = dot(cv_150, cv_150);
    cv_198.x = max(cv_198.x, 6.103515625e-05f);
    cv_198.x = rsqrt(cv_198.x);
    cv_198 = cv_150 * cv_198.xxx;
    cv_150.x = dot(_HeadBoneForward.xyz, cv_198);
    cv_407 = dot(_HeadBoneRight.xyz, cv_198);
    cv_414 = cv_407 >= 0.0f;
    cvvs_TEXCOORD11.x = cv_414 ? (-1.0f) : 1.0f;
    cv_105 += (-cv_150.x);
    cv_105 = (_SDFPitch * cv_105) + cv_150.x;
    cv_198.x = (cv_105 * 0.5f) + 0.5f;
    cv_198.x = max(cv_198.x, _SDFBackLightLimit);
    cvvs_TEXCOORD11.y = (-cv_198.x) + 1.0f;
    cvvs_TEXCOORD11.w = 0.0f;
    cvvs_TEXCOORD12 = _HeadBoneForward.xyz;
    cv_82 = cv_15.yyyy * transpose(unity_MatrixVP)[1];
    cv_82 = (transpose(unity_MatrixVP)[0] * cv_15.xxxx) + cv_82;
    cv_15 = (transpose(unity_MatrixVP)[2] * cv_15.zzzz) + cv_82;
    cvgl_Position = cv_15 + transpose(unity_MatrixVP)[3];
    
CharacterVaryings o;o.vs_TEXCOORD0=cvvs_TEXCOORD0;o.vs_TEXCOORD1=cvvs_TEXCOORD1;o.vs_TEXCOORD3=cvvs_TEXCOORD3;o.vs_TEXCOORD4=cvvs_TEXCOORD4;o.vs_TEXCOORD6=cvvs_TEXCOORD6;o.vs_TEXCOORD10=cvvs_TEXCOORD10;o.vs_TEXCOORD11=cvvs_TEXCOORD11;o.vs_TEXCOORD12=cvvs_TEXCOORD12;o.gl_FragCoord=cvgl_Position;return o;}
