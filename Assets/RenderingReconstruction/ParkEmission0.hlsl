Texture2D<float4> _NightEmissionMap;
Texture2D<float4> _NightShadeMap;
Texture2D<float4> _NightMaskMap;
Texture2D<float4> _NightBaseMap;
float _FogEnable;
float _RecoveredNightMix;




float4 RecoveredNormalPacking(float4 encoded){float3 n=UnpackNormal(encoded);return float4(1,n.y*.5+.5,n.z*.5+.5,n.x*.5+.5);}
Texture3D<float4> _RecoveredProbeR,_RecoveredProbeG,_RecoveredProbeB;
Texture3D<float> _RecoveredProbeCoverage;
SamplerState sampler_linear_clamp;
float4 _RecoveredProbeMin,_RecoveredProbeScale,_RecoveredProbeOffset;
float _RecoveredProbeNight;
float3 RecoveredIrradiance(float3 world,float4 normal,float3 fallback){
 float3 uv=(world-_RecoveredProbeMin.xyz)*_RecoveredProbeScale.xyz+_RecoveredProbeOffset.xyz;
 float4 r=_RecoveredProbeR.SampleLevel(sampler_linear_clamp,uv,0),g=_RecoveredProbeG.SampleLevel(sampler_linear_clamp,uv,0),b=_RecoveredProbeB.SampleLevel(sampler_linear_clamp,uv,0);
 float coverage=_RecoveredProbeCoverage.SampleLevel(sampler_linear_clamp,uv,0);
 if(any(uv<0)||any(uv>1))coverage=0;
 return lerp(fallback,max(0,float3(dot(r,normal),dot(g,normal),dot(b,normal))),_RecoveredProbeNight*coverage);
}
Texture2D<float> _RecoveredShadowMap;
SamplerState sampler_point_clamp;
float4 _RecoveredShadowSettings,_RecoveredFogColor,_RecoveredFogRange;
float RecoveredShadow(float2 uv,float depth){
 if(any(uv<0)||any(uv>1)||depth<0||depth>1)return 1;
 float lit=0;
 [unroll]for(int x=-1;x<=1;x++)[unroll]for(int y=-1;y<=1;y++){
  float stored=_RecoveredShadowMap.SampleLevel(sampler_point_clamp,uv+float2(x,y)*_RecoveredShadowSettings.x,0);
  lit+=_RecoveredShadowSettings.z>.5?step(stored-_RecoveredShadowSettings.y,depth):step(depth,stored+_RecoveredShadowSettings.y);
 }
 return lit/9;
}
#ifndef SPIRV_CROSS_CONSTANT_ID_1
#define SPIRV_CROSS_CONSTANT_ID_1 0
#endif
static const int _439 = SPIRV_CROSS_CONSTANT_ID_1;
static const uint _440 = (uint(_439) + 0u);
static const uint _442 = (_440 & 2147483648u);
static const int _443 = int(_442 + 0u);
static const int _445 = (-_439);

struct _711
{
    uint _m0[3];
};

struct _887
{
    uint _m0[1];
};

struct _1162
{
    uint _m0[1];
};

struct _1322
{
    uint _m0[3];
};


    float4 _ScaledScreenParams;
    float2 _GlobalMipBias;
    static const uint _EnableProbeVolumes=0;
    float4 _FPParams0;
    float4 _FPParams1;
    float4 _FPParams2;


    float4 _ScaleBiasRt;


    float3 _VirtualLightDir[4];
    float3 _VirtualLightColor[4];



    float _ToggleIgnoreLightColor;
    float _VirtualLightIndex;
    float _EnvLightStrength;
    float4 _BaseMap_ST;
    float4 _117_m4;
    float4 _117_m5;
    float4 _117_m6;
    float4 _BaseColor;
    float _Saturation;
    float4 _117_m9;
    float4 _EmissionColor;
    float _EmissionStrength;
    float _117_m12;
    float _Smoothness;
    float _117_m14;
    float _117_m15;
    float _117_m16;
    float _117_m17;
    float _117_m18;
    float _117_m19;
    float _117_m20;
    float _117_m21;
    float _Surface;
    float _ShadeThreshold;
    float _ShadeSharpness;
    float3 _ShadeColor;
    float _ToggleReceiveShadowGMask;
    float _ToggleSpecular;
    float3 _SpecTintColor;
    float3 _SpecDirAdj;
    float _SpecExp;
    float _SpecThreshold;
    float _SpecSharpness;
    float _SpecStrength;
    float _ToggleInvSpecular;
    float3 _InvSpecDirAdj;
    float _InvSpecExp;
    float _InvSpecThreshold;
    float _InvSpecSharpness;
    float3 _InvSpecColor;
    float _InvSpecStrength;
    float _AdditionalLightThreshold;
    float _AdditionalLightSharpness;
    float _AdditionalLightStrength;
    float _117_m44;
    float _117_m45;
    float _117_m46;
    float _117_m47;
    float _DirectionalFresnel;
    float _FresnelThreshold;
    float _FresnelSmooth;
    float _FresnelIntensity;
    float _ReflProbeIntensity;
    float _MetalReflProbeIntensity;
    float _CustomShadow;
    float _CustomShadowBlendWeight;
    float3 _CustomShadowColor;
    float _117_m57;
    float4 _117_m58;
    float4 _117_m59;
    float4 _117_m60;
    float4 _117_m61;



    float4 _MainLightWorldToShadow[20];
    float4 _CascadeShadowSplitSpheres0;
    float4 _CascadeShadowSplitSpheres1;
    float4 _CascadeShadowSplitSpheres2;
    float4 _CascadeShadowSplitSpheres3;
    float4 _CascadeShadowSplitSphereRadii;
    float4 _273_m6;
    float4 _273_m7;
    float4 _MainLightShadowParams;
    float4 _273_m9;
    float4 _273_m10;
    float4 _273_m11;
    float4 _273_m12;
    float4 _273_m13;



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


    float4 _1072_m2;
    float4 _1072_m3;

    float4 _1072_m5;
    float4 _1072_m6[2];
    float4 _1072_m7;

    float4 _1072_m9;
    float4 _1072_m10;
    float4 _1072_m11;
    float4 _1072_m12;
    float4 _1072_m13;
    float4 _1072_m14;
    float4 _1072_m15;
    float4 _1072_m16;
    float4 _1072_m17;
    float4 _1072_m18;
    float4 _1072_m19;







    float4 _1072_m27;
    float4 _1072_m28;
    float4 _1072_m29[4];
    float4 _1072_m30[4];
    float4 _1072_m31;
    float4 _1072_m32;
    float4 _1072_m33;


ByteAddressBuffer _AntiLeakData;
ByteAddressBuffer _SkyPrecomputedDirections;

    float4 _AdditionalLightsPosition[32];
    float4 _AdditionalLightsColor[32];
    float4 _AdditionalLightsAttenuation[32];
    float4 _AdditionalLightsSpotDir[32];
    float4 _2985_m4[32];
    float _2985_m5[32];



    float4 urp_ZBins[1024];



    float4 urp_Tiles[1024];


Texture2D<float4> _BaseMap;
SamplerState sampler_BaseMap;
Texture2D<float4> _MaskMap;
SamplerState sampler_MaskMap;
Texture2D<float4> _EmissionMap;
SamplerState sampler_EmissionMap;
Texture3D<float4> _APVResValidity;
Texture3D<float4> _APVResL0_L1Rx;
SamplerState sampler_LinearClamp;
Texture3D<float4> _APVResL1G_L1Ry;
Texture3D<float4> _APVResL1B_L1Rz;
Texture3D<float4> _SkyOcclusionTexL0L1;
Texture3D<float4> _SkyShadingDirectionIndicesTex;
Texture2D<float4> _ShadeMap;
SamplerState sampler_ShadeMap;
Texture2D<float4> _MainLightShadowmapTexture;
SamplerComparisonState sampler_MainLightShadowmapTexture;



static float4 gl_FragCoord;
static float2 vs_TEXCOORD0;
static float3 vs_TEXCOORD1;
static float3 vs_TEXCOORD2;
static float4 _4765;

struct SPIRV_Cross_Input
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD2 : TEXCOORD2;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 _4765 : SV_Target0;
};

static float4 _74;
static float4 _103;
static float3 _125;
static float _133;
static float3 _139;
static float3 _162;
static float3 _173;
static bool _181;
static float4 _186;
static float _198;
static float3 _213;
static float _253;
static float3 _262;
static float4 _267;
static float4 _281;
static float3 _290;
static float3 _298;
static bool4 _328;
static float4 _334;
static float3 _351;
static float _375;
static uint _386;
static int _390;
static int _444;
static int _451;
static bool _459;
static float3 _518;
static bool _583;
static float3 _626;
static bool3 _636;
static float4 _675;
static uint3 _686;
static uint4 _740;
static uint4 _748;
static uint4 _797;
static int3 _811;
static uint3 _912;
static float _922;
static bool3 _1032;
static uint _1041;
static int _1044;
static float _1078;
static int4 _1092;
static float4 _1207;
static float4 _1248;
static bool2 _1263;
static float4 _1274;
static bool _1316;
static uint4 _1357;
static uint3 _1383;
static float3 _1389;
static int4 _1392;
static float4 _1397;
static uint4 _1432;
static uint4 _1439;
static uint4 _1478;
static float4 _1482;
static int3 _1487;
static float4 _1493;
static int3 _1554;
static float3 _1613;
static float3 _1625;
static float3 _1631;
static float3 _1637;
static float3 _1664;
static float4 _1688;
static float4 _1735;
static float4 _1901;
static float3 _2158;
static float _2185;
static float _2190;
static float4 _2214;
static uint4 _2416;
static float4 _2507;
static float3 _2517;
static float _2601;
static bool _2605;
static float3 _2780;
static float _2875;
static float _2895;
static float _2919;
static float _2927;
static float _2942;
static float2 _2947;
static uint _2955;
static uint2 _3208;
static uint2 _3212;
static int _3217;
static float _3247;
static float _3251;
static uint _3268;
static uint _3271;
static int _3277;
static int _3289;
static uint _3295;
static int3 _3298;
static int2 _3315;
static int3 _3332;
static int _3390;
static uint _3391;
static int _3401;
static bool _3410;
static bool _3417;
static uint4 _3436;
static uint2 _3443;
static int4 _3448;
static int2 _3478;
static int4 _3495;
static int2 _3498;
static int _3519;
static int _3588;
static int _3621;
static float _3725;
static float3 _3885;
static float _3921;
static bool _3946;
static float _3992;
static float _3998;
static float _4003;
static float _4047;
static float _4065;
static float _4115;
static float4 _4214;
static bool _4264;
static bool _4317;
static float4 _4327;
static float4 _4619;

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
    _74 = lerp(_BaseMap.SampleBias(sampler_BaseMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightBaseMap.SampleBias(sampler_BaseMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix);
    _103 = lerp(_MaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightMaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix);
    _74 = _74.wxyz * _BaseColor.wxyz;
    _125.x = _Saturation * (-0.00999999977648258209228515625f);
    _133 = (_Saturation * 0.00999999977648258209228515625f) + 1.0f;
    _139.x = dot(_74.yzw, float3(0.21267290413379669189453125f, 0.715152204036712646484375f, 0.072175003588199615478515625f));
    _125.x *= _139.x;
    _125 = (_74.yzw * _133.xxx) + _125.xxx;
    _162 = lerp(_EmissionMap.SampleBias(sampler_EmissionMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightEmissionMap.SampleBias(sampler_EmissionMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _173 = _162 * _EmissionColor.xyz;
    _181 = unity_OrthoParams.w == 0.0f;
    float3 _195 = (-vs_TEXCOORD1) + _WorldSpaceCameraPos;
    _186 = float4(_195.x, _195.y, _195.z, _186.w);
    _198 = dot(_186.xyz, _186.xyz);
    _198 = rsqrt(_198);
    float3 _210 = _198.xxx * _186.xyz;
    _186 = float4(_210.x, _210.y, _210.z, _186.w);
    _213.x = unity_MatrixV[0].z;
    _213.y = unity_MatrixV[1].z;
    _213.z = unity_MatrixV[2].z;
    float3 _230;
    if (_181)
    {
        _230 = _186.xyz;
    }
    else
    {
        _230 = _213;
    }
    _139 = _230;
    _198 = dot(vs_TEXCOORD2, vs_TEXCOORD2);
    _198 = max(_198, 1.1754943508222875079687365372222e-38f);
    _198 = rsqrt(_198);
    float3 _250 = _198.xxx * vs_TEXCOORD2;
    _186 = float4(_250.x, _250.y, _250.z, _186.w);
    _253 = dot(_139, _139);
    _253 = max(_253, 6.103515625e-05f);
    _253 = rsqrt(_253);
    _262 = _253.xxx * _139;
    float3 _278 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres0.xyz);
    _267 = float4(_278.x, _278.y, _278.z, _267.w);
    float3 _287 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres1.xyz);
    _281 = float4(_287.x, _287.y, _287.z, _281.w);
    _290 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres2.xyz);
    _298 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres3.xyz);
    _267.x = dot(_267.xyz, _267.xyz);
    _267.y = dot(_281.xyz, _281.xyz);
    _267.z = dot(_290, _290);
    _267.w = dot(_298, _298);
    _328 = bool4(_267.x < _CascadeShadowSplitSphereRadii.x, _267.y < _CascadeShadowSplitSphereRadii.y, _267.z < _CascadeShadowSplitSphereRadii.z, _267.w < _CascadeShadowSplitSphereRadii.w);
    _334.x = float(_328.x);
    _334.y = float(_328.y);
    _334.z = float(_328.z);
    _334.w = float(_328.w);
    _351.x = _328.x ? (-1.0f) : (-0.0f);
    _351.y = _328.y ? (-1.0f) : (-0.0f);
    _351.z = _328.z ? (-1.0f) : (-0.0f);
    _351 = _334.yzw + _351;
    float3 _372 = max(_351, 0.0f.xxx);
    _334 = float4(_334.x, _372.x, _372.y, _372.z);
    _375 = dot(_334, float4(4.0f, 3.0f, 2.0f, 1.0f));
    _375 = (-_375) + 4.0f;
    _386 = uint(_375);
    _390 = int(_386) << 2;
    float3 _401 = vs_TEXCOORD1.yyy * _MainLightWorldToShadow[_390 + 1].xyz;
    _267 = float4(_401.x, _401.y, _401.z, _267.w);
    float3 _413 = (_MainLightWorldToShadow[_390].xyz * vs_TEXCOORD1.xxx) + _267.xyz;
    _267 = float4(_413.x, _413.y, _413.z, _267.w);
    float3 _426 = (_MainLightWorldToShadow[_390 + 2].xyz * vs_TEXCOORD1.zzz) + _267.xyz;
    _267 = float4(_426.x, _426.y, _426.z, _267.w);
    float3 _436 = _267.xyz + _MainLightWorldToShadow[_390 + 3].xyz;
    _267 = float4(_436.x, _436.y, _436.z, _267.w);
    _390 = _443;
    _444 = max(_439, _445);
    _444 = int(uint(_444) & 1u);
    _451 = 0 - _444;
    _390 = (_390 != 0) ? _451 : _444;
    _459 = 0 < _390;
    float2 _464;
    if (_459)
    {
        _464 = _ScaledScreenParams.yx;
    }
    else
    {
        _464 = _ScaledScreenParams.xy;
    }
    _290 = float3(_464.x, _464.y, _290.z);
    float2 _483 = 1.0f.xx / float2(_290.xy);
    _290 = float3(_483.x, _483.y, _290.z);
    float2 _490 = _290.xy * _57.xy;
    _290 = float3(_490.x, _490.y, _290.z);
    _198 = (_290.y * _ScaleBiasRt.x) + _ScaleBiasRt.y;
    _290.z = (-_198) + 1.0f;
    if (_EnableProbeVolumes != 0u)
    {
        _198 = trunc(_FrameIndex_Weights.x);
        float2 _527 = (_198.xx * float2(2.0829999446868896484375f, 4.867000102996826171875f)) + _57.xy;
        _518 = float3(_527.x, _518.y, _527.y);
        _198 = dot(_518.xz, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f));
        _198 = frac(_198);
        _198 *= 52.98291778564453125f;
        _198 = frac(_198);
        float2 _548 = _198.xx * float2(100.0f, 1000.0f);
        _518 = float3(_548.x, _518.y, _548.y);
        float2 _553 = frac(_518.xz);
        _518 = float3(_553.x, _518.y, _553.y);
        float2 _560 = _518.xz + (-0.5f).xx;
        _518 = float3(_560.x, _518.y, _560.y);
        _298 = _518.zzz * unity_MatrixInvV[0].xyz;
        _298 = (unity_MatrixInvV[1].xyz * _518.xxx) + _298;
        _298 = (_139 * _253.xxx) + _298;
        _583 = 0.0f < _MinEntryPos_Noise.w;
        _198 *= _MinEntryPos_Noise.w;
        _298 = (_198.xxx * _298) + vs_TEXCOORD1;
        float3 _598;
        if (_583)
        {
            _598 = _298;
        }
        else
        {
            _598 = vs_TEXCOORD1;
        }
        _298 = _598;
        _298 += (-_Offset_LayerCount.xyz);
        _298 = (_186.xyz * _Biases_NormalizationClamp.xxx) + _298;
        _298 = (_262 * _Biases_NormalizationClamp.yyy) + _298;
        _626 = _298 * _MaxLoadedCellInEntries_RcpIndirectionEntryDim.www;
        _626 = floor(_626);
        _636 = bool4(_626.xyzx.x >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.x, _626.xyzx.y >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.y, _626.xyzx.z >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.z, _626.xyzx.w >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.w).xyz;
        _459 = _636.y && _636.x;
        _459 = _636.z && _459;
        _636 = bool4(_MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.x >= _626.xyzx.x, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.y >= _626.xyzx.y, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.z >= _626.xyzx.z, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.w >= _626.xyzx.w).xyz;
        _583 = _636.y && _636.x;
        _583 = _636.z && _583;
        _459 = _459 && _583;
        if (_459)
        {
            float3 _681 = _626 + (-_MinEntryPos_Noise.xyz);
            _675 = float4(_681.x, _681.y, _681.z, _675.w);
            _686 = uint3(_675.xyz);
            _390 = (int(_686.y) * int(_EntryCount_X_XY_LeakReduction.x)) + int(_686.x);
            _390 = (int(_686.z) * int(_EntryCount_X_XY_LeakReduction.y)) + _390;
            _686 = uint3(_APVResCellIndices.Load(_390 * 12 + 0), _APVResCellIndices.Load(_390 * 12 + 4), _APVResCellIndices.Load(_390 * 12 + 8));
            _386 = _686.x >> 29u;
            _198 = float(_386);
            _198 *= 1.58496248722076416015625f;
            _198 = exp2(_198);
            _198 = round(_198);
            uint3 _745 = _686 & uint3(536870911u, 1023u, 1023u);
            _740 = uint4(_745.x, _745.y, _745.z, _740.w);
            uint _749 = _686.y;
            int _752 = 10;
            int _753 = 10;
            uint _755 = _686.z;
            int _758 = 10;
            int _759 = 10;
            uint _762 = _686.z;
            int _765 = 20;
            int _766 = 10;
            uint _768 = _686.y;
            int _771 = 20;
            int _772 = 10;
            _748 = uint4(_14(_749, _752, _753), _14(_755, _758, _759), _14(_762, _765, _766), _14(_768, _771, _772));
            _583 = int(_686.x) != (-1);
            _626 = ((-_626) * _MinLoadedCellInEntries_IndirectionEntryDim.www) + _298;
            _198 *= _PoolDim_MinBrickSize.w;
            _626 /= _198.xxx;
            _626 = floor(_626);
            uint3 _799 = uint3(_626);
            _797 = uint4(_799.x, _799.y, _799.z, _797.w);
            uint3 _806 = min(_797.xyz, uint3(26u, 26u, 26u));
            _797 = uint4(_806.x, _806.y, _806.z, _797.w);
            _811.x = 0 - int(_740.y);
            int2 _823 = int2(0, 0) - int2(_748.xw);
            _811 = int3(_811.x, _823.x, _823.y);
            uint3 _830 = _797.xyz + uint3(_811);
            _797 = uint4(_830.x, _830.y, _830.z, _797.w);
            _748.x = _740.z;
            _636 = bool4(_797.xyzx.x < _748.xyzx.x, _797.xyzx.y < _748.xyzx.y, _797.xyzx.z < _748.xyzx.z, _797.xyzx.w < _748.xyzx.w).xyz;
            _459 = _636.y && _636.x;
            _459 = _636.z && _459;
            if (_459)
            {
                _390 = int(_748.y) * int(_740.z);
                _451 = (int(_797.x) * int(_748.y)) + int(_797.y);
                _390 = (int(_797.z) * _390) + _451;
                _390 = (int(_740.x) * 243) + _390;
                _386 = _APVResIndex.Load(_390 * 4 + 0);
            }
            else
            {
                _386 = 4294967295u;
            }
            _386 = _583 ? _386 : 4294967295u;
        }
        else
        {
            _386 = 4294967295u;
        }
        _444 = int((int(_386) != (-1)) ? 4294967295u : 0u);
        _451 = ~_444;
        if (_444 != 0)
        {
            _912.x = _386 >> 28u;
            _386 &= 268435455u;
            _198 = float(_386);
            _922 = _198 * _RcpPoolDim_XY.w;
            _626.z = floor(_922);
            _922 = _PoolDim_MinBrickSize.y * _PoolDim_MinBrickSize.x;
            _198 = ((-_626.z) * _922) + _198;
            _922 = _198 * _RcpPoolDim_XY.x;
            _626.y = floor(_922);
            _198 = ((-_626.y) * _PoolDim_MinBrickSize.x) + _198;
            _626.x = floor(_198);
            _198 = float(_912.x);
            _198 *= 1.58496248722076416015625f;
            _198 = exp2(_198);
            _198 *= _PoolDim_MinBrickSize.w;
            _298 /= _198.xxx;
            _298 = frac(_298);
            _626 += 0.5f.xxx;
            _298 = (_298 * 3.0f.xxx) + _626;
            _298 *= _RcpPoolDim_XY.xyz;
            _459 = int(_EntryCount_X_XY_LeakReduction.z) == 2;
            if (_459)
            {
                _626 = (_298 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                float3 _1007 = frac(_626.yzx);
                _675 = float4(_1007.x, _1007.y, _1007.z, _675.w);
                uint3 _1012 = uint3(int3(_626));
                _748 = uint4(_1012.x, _1012.y, _1012.z, _748.w);
                _748.w = 0u;
                _198 = _APVResValidity.Load(int4(int3(_748.xyz), int(_748.w))).x;
                _912.x = uint(_Offset_LayerCount.w);
                _1032.x = int(_912.x) == 1;
                _922 = _198 * 255.0f;
                _1041 = uint(_922);
                _1044 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                _1044 = int(uint(_1044) | _ProbeVolumeLayerMask.z);
                _1044 = int(uint(_1044) | _ProbeVolumeLayerMask.w);
                _1044 = int(uint(_1044) & asuint(unity_RenderingLayer.x));
                float _1082;
                if (_1044 != 0)
                {
                    _1082 = unity_RenderingLayer.x;
                }
                else
                {
                    _1082 = asfloat(-1);
                }
                _1078 = _1082;
                _1092 = int4(asuint(_1078.xxxx) & _ProbeVolumeLayerMask);
                _1078 = (_1092.x != 0) ? _198 : 0.0f;
                uint3 _1113 = asuint(_198.xxx) >> uint3(8u, 16u, 24u);
                _797 = uint4(_1113.x, _1113.y, _1113.z, _797.w);
                _198 = asfloat(asuint(_1078) | _797.x);
                _198 = (_1092.y != 0) ? _198 : _1078;
                _1078 = asfloat(_797.y | asuint(_198));
                _198 = (_1092.z != 0) ? _1078 : _198;
                _1078 = asfloat(_797.z | asuint(_198));
                _198 = (_1092.w != 0) ? _1078 : _198;
                _386 = asuint(_198) & 255u;
                _386 = _1032.x ? _1041 : _386;
                _912.x = _AntiLeakData.Load(_386 * 4 + 0);
                _748 = _912.xxxx & uint4(4u, 2u, 32u, 16u);
                _281 = float4(_748);
                _281 = min(_281, 1.0f.xxxx);
                float2 _1189 = (_281.yw * _675.zx) + (-_675.zx);
                _626 = float3(_1189.x, _1189.y, _626.z);
                float2 _1196 = _281.xz + _626.xy;
                _626 = float3(_1196.x, _1196.y, _626.z);
                uint2 _1204 = _912.xx & uint2(256u, 128u);
                _740 = uint4(_1204.x, _1204.y, _740.z, _740.w);
                float2 _1210 = float2(_740.xy);
                _1207 = float4(_1210.x, _1210.y, _1207.z, _1207.w);
                float2 _1215 = min(_1207.xy, 1.0f.xx);
                _1207 = float4(_1215.x, _1215.y, _1207.z, _1207.w);
                _922 = (_1207.y * _675.y) + (-_675.y);
                _626.z = _922 + _1207.x;
                _626 = (_626 * _RcpPoolDim_XY.xyz) + _298;
                _281 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _626, 0.0f).wxyz;
                _1248 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _626, 0.0f);
                _1207 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _626, 0.0f);
                _1263 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                if (_1263.x)
                {
                    _1274 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _626, 0.0f);
                }
                else
                {
                    _1274.x = 0.0f;
                    _1274.y = 0.0f;
                    _1274.z = 0.0f;
                    _1274.w = 0.0f;
                }
                if (_1263.y)
                {
                    _626 = (_626 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _1298 = uint3(int3(_626));
                    _797 = uint4(_1298.x, _1298.y, _1298.z, _797.w);
                    _797.w = 0u;
                    _922 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_797.xyz), int(_797.w))).x;
                    _922 *= 255.0f;
                    _1041 = uint(_922);
                    _1316 = int(_1041) == 255;
                    _626 = float3(asfloat(_SkyPrecomputedDirections.Load(_1041 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_1041 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_1041 * 12 + 8)));
                    float3 _1341;
                    if (_1316)
                    {
                        _1341 = 0.0f.xxx;
                    }
                    else
                    {
                        _1341 = _626;
                    }
                    _626 = _1341;
                }
                else
                {
                    _626.x = 0.0f;
                    _626.y = 0.0f;
                    _626.z = 0.0f;
                }
                _459 = int(_386) != 255;
                if (_459)
                {
                    uint _1358 = _912.x;
                    int _1361 = 1;
                    int _1362 = 2;
                    uint _1364 = _912.x;
                    int _1367 = 4;
                    int _1368 = 2;
                    uint _1370 = _912.x;
                    int _1373 = 7;
                    int _1374 = 2;
                    uint _1376 = _912.x;
                    int _1379 = 10;
                    int _1380 = 2;
                    _1357 = uint4(_14(_1358, _1361, _1362), _14(_1364, _1367, _1368), _14(_1370, _1373, _1374), _14(_1376, _1379, _1380));
                    _1383 = _912.xxx & uint3(1u, 8u, 64u);
                    _1389 = float3(_1383);
                    _1392 = int4(_1357) + int4(-1, -1, -1, -1);
                    _1397 = float4(_1392);
                    _198 = (_1397.x * _675.z) + _1389.x;
                    float2 _1410 = min(_1389.yz, 1.0f.xx);
                    _1389 = float3(_1410.x, _1410.y, _1389.z);
                    float2 _1420 = (_1397.yz * _675.xy) + _1389.xy;
                    _1389 = float3(_1420.x, _1420.y, _1389.z);
                    _198 *= _1389.x;
                    _1397.x = _1389.y * _198;
                    _1432 = _912.xxxx >> uint4(9u, 9u, 18u, 18u);
                    uint _1441 = _912.x;
                    int _1444 = 13;
                    int _1445 = 2;
                    uint _1448 = _912.x;
                    int _1451 = 16;
                    int _1452 = 2;
                    uint _1454 = _912.x;
                    int _1457 = 9;
                    int _1458 = 1;
                    uint _1461 = _912.x;
                    int _1464 = 19;
                    int _1465 = 2;
                    _1439 = uint4(_14(_1441, _1444, _1445), _14(_1448, _1451, _1452), _14(_1454, _1457, _1458), _14(_1461, _1464, _1465));
                    _922 = float(_1439.z);
                    _922 = (_1397.w * _675.z) + _922;
                    _1478 = _1432 & uint4(8u, 64u, 8u, 64u);
                    _1482 = float4(_1478);
                    _1482 = min(_1482, 1.0f.xxxx);
                    _1487 = int3(_1439.xyw) + int3(-1, -1, -1);
                    float3 _1495 = float3(_1487);
                    _1493 = float4(_1495.x, _1495.y, _1495.z, _1493.w);
                    float2 _1505 = (_1493.xy * _675.xy) + _1482.xy;
                    _1389 = float3(_1505.x, _1389.y, _1505.y);
                    _922 *= _1389.x;
                    _1397.y = _1389.z * _922;
                    uint _1518 = _912.x;
                    int _1521 = 22;
                    int _1522 = 2;
                    uint _1525 = _912.x;
                    int _1528 = 25;
                    int _1529 = 2;
                    uint _1532 = _912.x;
                    int _1535 = 18;
                    int _1536 = 1;
                    uint3 _1538 = uint3(_14(_1518, _1521, _1522), _14(_1525, _1528, _1529), _14(_1532, _1535, _1536));
                    _1439 = uint4(_1538.x, _1538.y, _1439.z, _1538.z);
                    _518.x = float(_1439.w);
                    _518.x = (_1493.z * _675.z) + _518.x;
                    int2 _1559 = int2(_1439.xy) + int2(-1, -1);
                    _1554 = int3(_1559.x, _1554.y, _1559.y);
                    float2 _1564 = float2(_1554.xz);
                    _1389 = float3(_1564.x, _1389.y, _1564.y);
                    float2 _1574 = (_1389.xz * _675.xy) + _1482.zw;
                    _1389 = float3(_1574.x, _1389.y, _1574.y);
                    _518.x *= _1389.x;
                    _1397.z = _1389.z * _518.x;
                    _198 = (_198 * _1389.y) + _1397.y;
                    _198 = (_518.x * _1389.z) + _198;
                    _198 = max(_198, 9.9999997473787516355514526367188e-05f);
                    _198 = 1.0f / _198;
                    _1389 = _198.xxx * _1397.xyz;
                    _1613 = _281.yzw * _1389.xxx;
                    _281.y = _1248.w;
                    _281.z = _1207.w;
                    _1625 = _1389.xxx * _281.xyz;
                    _1631 = _1248.xyz * _1389.xxx;
                    _1637 = _1207.xyz * _1389.xxx;
                    _1274 = _1389.xxxx * _1274;
                    bool2 _1650 = bool4(_1389.yyzz.x != 0.0f.xxxx.x, _1389.yyzz.y != 0.0f.xxxx.y, _1389.yyzz.z != 0.0f.xxxx.z, _1389.yyzz.w != 0.0f.xxxx.w).xz;
                    _1032 = bool3(_1650.x, _1032.y, _1650.y);
                    if (_1032.x)
                    {
                        _1357 = _1432.yyyy & uint4(4u, 2u, 32u, 16u);
                        _1397 = float4(_1357);
                        _1397 = min(_1397, 1.0f.xxxx);
                        float2 _1673 = (_1397.yw * _675.zx) + (-_675.zx);
                        _1664 = float3(_1673.x, _1664.y, _1673.y);
                        float2 _1680 = _1664.xz + _1397.xz;
                        _1397 = float4(_1680.x, _1680.y, _1397.z, _1397.w);
                        uint2 _1685 = _1432.yy & uint2(256u, 128u);
                        _1432 = uint4(_1685.x, _1685.y, _1432.z, _1432.w);
                        float2 _1691 = float2(_1432.xy);
                        _1688 = float4(_1691.x, _1691.y, _1688.z, _1688.w);
                        float2 _1696 = min(_1688.xy, 1.0f.xx);
                        _1688 = float4(_1696.x, _1696.y, _1688.z, _1688.w);
                        _198 = (_1688.y * _675.y) + (-_675.y);
                        _1397.z = _198 + _1688.x;
                        float3 _1720 = (_1397.xyz * _RcpPoolDim_XY.xyz) + _298;
                        _1397 = float4(_1720.x, _1720.y, _1720.z, _1397.w);
                        _1493 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1397.xyz, 0.0f);
                        _1482 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1397.xyz, 0.0f);
                        _1735 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1397.xyz, 0.0f);
                        if (_1263.x)
                        {
                            _1397 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1397.xyz, 0.0f);
                        }
                        else
                        {
                            _1397.x = 0.0f;
                            _1397.y = 0.0f;
                            _1397.z = 0.0f;
                            _1397.w = 0.0f;
                        }
                        _1688.x = _1493.w;
                        _1688.y = _1482.w;
                        _1688.z = _1735.w;
                        _1613 = (_1493.xyz * _1389.yyy) + _1613;
                        _1625 = (_1688.xyz * _1389.yyy) + _1625;
                        _1631 = (_1482.xyz * _1389.yyy) + _1631;
                        _1637 = (_1735.xyz * _1389.yyy) + _1637;
                        _1274 = (_1397 * _1389.yyyy) + _1274;
                    }
                    if (_1032.z)
                    {
                        _1357 = _1432.wwww & uint4(4u, 2u, 32u, 16u);
                        _1397 = float4(_1357);
                        _1397 = min(_1397, 1.0f.xxxx);
                        float2 _1819 = (_1397.yw * _675.zx) + (-_675.zx);
                        _518 = float3(_1819.x, _518.y, _1819.y);
                        float2 _1826 = _518.xz + _1397.xz;
                        _1397 = float4(_1826.x, _1826.y, _1397.z, _1397.w);
                        uint2 _1831 = _1432.ww & uint2(256u, 128u);
                        _912 = uint3(_1831.x, _912.y, _1831.y);
                        float2 _1836 = float2(_912.xz);
                        _518 = float3(_1836.x, _518.y, _1836.y);
                        float2 _1841 = min(_518.xz, 1.0f.xx);
                        _518 = float3(_1841.x, _518.y, _1841.y);
                        _198 = (_518.z * _675.y) + (-_675.y);
                        _1397.z = _198 + _518.x;
                        float3 _1865 = (_1397.xyz * _RcpPoolDim_XY.xyz) + _298;
                        _675 = float4(_1865.x, _1865.y, _1865.z, _675.w);
                        _1397 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _675.xyz, 0.0f);
                        _1688 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _675.xyz, 0.0f);
                        _1493 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _675.xyz, 0.0f);
                        if (_1263.x)
                        {
                            _675 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _675.xyz, 0.0f);
                        }
                        else
                        {
                            _675.x = 0.0f;
                            _675.y = 0.0f;
                            _675.z = 0.0f;
                            _675.w = 0.0f;
                        }
                        _1901.x = _1397.w;
                        _1901.y = _1688.w;
                        _1901.z = _1493.w;
                        _1613 = (_1397.xyz * _1389.zzz) + _1613;
                        _1625 = (_1901.xyz * _1389.zzz) + _1625;
                        _1631 = (_1688.xyz * _1389.zzz) + _1631;
                        _1637 = (_1493.xyz * _1389.zzz) + _1637;
                        _1274 = (_675 * _1389.zzzz) + _1274;
                    }
                }
                else
                {
                    _1613 = _281.yzw;
                    _1625.x = _281.x;
                    _1625.y = _1248.w;
                    _1625.z = _1207.w;
                    _1631 = _1248.xyz;
                    _1637 = _1207.xyz;
                }
            }
            else
            {
                _459 = int(_EntryCount_X_XY_LeakReduction.z) == 1;
                if (_459)
                {
                    float3 _1974 = (_298 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    _675 = float4(_1974.x, _1974.y, _1974.z, _675.w);
                    uint3 _1980 = uint3(int3(_675.xyz));
                    _748 = uint4(_1980.x, _1980.y, _1980.z, _748.w);
                    _748.w = 0u;
                    _198 = _APVResValidity.Load(int4(int3(_748.xyz), int(_748.w))).x;
                    _912.x = uint(_Offset_LayerCount.w);
                    _1032.x = int(_912.x) == 1;
                    _922 = _198 * 255.0f;
                    _1041 = uint(_922);
                    _1044 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                    _1044 = int(uint(_1044) | _ProbeVolumeLayerMask.z);
                    _1044 = int(uint(_1044) | _ProbeVolumeLayerMask.w);
                    _1044 = int(uint(_1044) & asuint(unity_RenderingLayer.x));
                    float _2033;
                    if (_1044 != 0)
                    {
                        _2033 = unity_RenderingLayer.x;
                    }
                    else
                    {
                        _2033 = asfloat(-1);
                    }
                    _1078 = _2033;
                    _1092 = int4(asuint(_1078.xxxx) & _ProbeVolumeLayerMask);
                    _1078 = (_1092.x != 0) ? _198 : 0.0f;
                    uint3 _2056 = asuint(_198.xxx) >> uint3(8u, 16u, 24u);
                    _740 = uint4(_2056.x, _2056.y, _2056.z, _740.w);
                    _198 = asfloat(asuint(_1078) | _740.x);
                    _198 = (_1092.y != 0) ? _198 : _1078;
                    _1078 = asfloat(_740.y | asuint(_198));
                    _198 = (_1092.z != 0) ? _1078 : _198;
                    _1078 = asfloat(_740.z | asuint(_198));
                    _198 = (_1092.w != 0) ? _1078 : _198;
                    _386 = asuint(_198) & 255u;
                    _386 = _1032.x ? _1041 : _386;
                    _1032.x = int(_386) != 255;
                    if (_1032.x)
                    {
                        float3 _2113 = frac(_675.xyz);
                        _675 = float4(_2113.x, _2113.y, _2113.z, _675.w);
                        float3 _2120 = (-_675.xyz) + 1.0f.xxx;
                        _1207 = float4(_2120.x, _2120.y, _2120.z, _1207.w);
                        _518.x = _1207.y * _1207.x;
                        _922 = _1207.z * _518.x;
                        _748 = _386.xxxx & uint4(1u, 2u, 4u, 8u);
                        _375 = float(int(_748.x));
                        _1248 = _675.xxyy * _1207.yyxx;
                        _1901 = _1207.zzzz * _1248.yyww;
                        uint3 _2155 = min(_748.yzw, uint3(1u, 1u, 1u));
                        _740 = uint4(_2155.x, _2155.y, _740.z, _2155.z);
                        _2158 = float3(int3(_740.xyw));
                        _281 = _1901 * _2158.xxyy;
                        _922 = (_922 * _375) + _281.y;
                        _922 = (_1901.w * _2158.y) + _922;
                        _1078 = _675.y * _675.x;
                        _2185 = _1207.z * _1078;
                        _2190 = _2158.z * _2185;
                        _922 = (_2185 * _2158.z) + _922;
                        _518.x = _675.z * _518.x;
                        _740 = _386.xxxx & uint4(16u, 32u, 64u, 128u);
                        _740 = min(_740, uint4(1u, 1u, 1u, 1u));
                        _2214 = float4(int4(_740));
                        _198 = _518.x * _2214.x;
                        _518.x = (_518.x * _2214.x) + _922;
                        _1248 = _675.zzzz * _1248;
                        _1901 = _2214.yyzz * _1248;
                        _518.x = (_1248.y * _2214.y) + _518.x;
                        _518.x = (_1248.w * _2214.z) + _518.x;
                        _922 = _675.z * _1078;
                        _1078 = _2214.w * _922;
                        _518.x = (_922 * _2214.w) + _518.x;
                        _518.x = max(_518.x, 9.9999997473787516355514526367188e-05f);
                        _518.x = 1.0f / _518.x;
                        _281 *= _518.xxxx;
                        float3 _2292 = (_281.xyy * float3(1.0f, 0.0f, 0.0f)) + (-_675.xyz);
                        _675 = float4(_2292.x, _2292.y, _2292.z, _675.w);
                        float3 _2301 = (_281.zwz * float3(0.0f, 1.0f, 0.0f)) + _675.xyz;
                        _675 = float4(_2301.x, _2301.y, _2301.z, _675.w);
                        _922 = _518.x * _2190;
                        float3 _2314 = (_922.xxx * float3(1.0f, 1.0f, 0.0f)) + _675.xyz;
                        _675 = float4(_2314.x, _2314.y, _2314.z, _675.w);
                        _198 *= _518.x;
                        float3 _2327 = (_198.xxx * float3(0.0f, 0.0f, 1.0f)) + _675.xyz;
                        _675 = float4(_2327.x, _2327.y, _2327.z, _675.w);
                        _281 = _518.xxxx * _1901;
                        float3 _2340 = (_281.xyx * float3(1.0f, 0.0f, 1.0f)) + _675.xyz;
                        _675 = float4(_2340.x, _2340.y, _2340.z, _675.w);
                        float3 _2349 = (_281.zww * float3(0.0f, 1.0f, 1.0f)) + _675.xyz;
                        _675 = float4(_2349.x, _2349.y, _2349.z, _675.w);
                        float3 _2359 = (_1078.xxx * _518.xxx) + _675.xyz;
                        _675 = float4(_2359.x, _2359.y, _2359.z, _675.w);
                        _298 = (_675.xyz * _RcpPoolDim_XY.xyz) + _298;
                    }
                }
                _281 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _298, 0.0f);
                _1248 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _298, 0.0f);
                _675 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _298, 0.0f);
                bool2 _2389 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zzww.x, 0.0f.xxxx.y < _FrameIndex_Weights.zzww.y, 0.0f.xxxx.z < _FrameIndex_Weights.zzww.z, 0.0f.xxxx.w < _FrameIndex_Weights.zzww.w).xz;
                _1032 = bool3(_2389.x, _1032.y, _2389.y);
                if (_1032.x)
                {
                    _1274 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _298, 0.0f);
                }
                else
                {
                    _1274.x = 0.0f;
                    _1274.y = 0.0f;
                    _1274.z = 0.0f;
                    _1274.w = 0.0f;
                }
                if (_1032.z)
                {
                    _298 = (_298 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _2419 = uint3(int3(_298));
                    _2416 = uint4(_2419.x, _2419.y, _2419.z, _2416.w);
                    _2416.w = 0u;
                    _198 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_2416.xyz), int(_2416.w))).x;
                    _198 *= 255.0f;
                    _386 = uint(_198);
                    _1032.x = int(_386) == 255;
                    _298 = float3(asfloat(_SkyPrecomputedDirections.Load(_386 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_386 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_386 * 12 + 8)));
                    float3 _2455;
                    if (_1032.x)
                    {
                        _2455 = 0.0f.xxx;
                    }
                    else
                    {
                        _2455 = _298;
                    }
                    _626 = _2455;
                }
                else
                {
                    _626.x = 0.0f;
                    _626.y = 0.0f;
                    _626.z = 0.0f;
                }
                _1613 = _281.xyz;
                _1625.x = _281.w;
                _1625.y = _1248.w;
                _1625.z = _675.w;
                _1631 = _1248.xyz;
                _1637 = _675.xyz;
            }
        }
        else
        {
            _1613.x = 0.0f;
            _1613.y = 0.0f;
            _1613.z = 0.0f;
            _1625.x = 0.0f;
            _1625.y = 0.0f;
            _1625.z = 0.0f;
            _1631.x = 0.0f;
            _1631.y = 0.0f;
            _1631.z = 0.0f;
            _1637.x = 0.0f;
            _1637.y = 0.0f;
            _1637.z = 0.0f;
            _1274.x = 0.0f;
            _1274.y = 0.0f;
            _1274.z = 0.0f;
            _1274.w = 0.0f;
            _626.x = 0.0f;
            _626.y = 0.0f;
            _626.z = 0.0f;
        }
        _459 = _451 != (-1);
        if (_459)
        {
            _2158 = _1625 + (-0.5f).xxx;
            float3 _2510 = _1613 * 4.0f.xxx;
            _2507 = float4(_2510.x, _2510.y, _2510.z, _2507.w);
            _2158 *= _2507.xxx;
            _2517 = _1631 + (-0.5f).xxx;
            float3 _2523 = _2507.yyy * _2517;
            _2507 = float4(_2523.x, _2523.y, _2507.z, _2523.z);
            _2517 = _1637 + (-0.5f).xxx;
            _2517 = _2507.zzz * _2517;
            float3 _2534;
            if (_444 != 0)
            {
                _2534 = _2158;
            }
            else
            {
                _2534 = _1625;
            }
            _1625 = _2534;
            float3 _2543;
            if (_444 != 0)
            {
                _2543 = _2507.xyw;
            }
            else
            {
                _2543 = _1631;
            }
            _1631 = _2543;
            float3 _2553;
            if (_444 != 0)
            {
                _2553 = _2517;
            }
            else
            {
                _2553 = _1637;
            }
            _1637 = _2553;
            _1625.x = dot(_1625, _186.xyz);
            _1625.y = dot(_1631, _186.xyz);
            _1625.z = dot(_1637, _186.xyz);
            _298 = _1613 + _1625;
            float3 _2582 = _186.xyz * 0.48860251903533935546875f.xxx;
            _281 = float4(_281.x, _2582.x, _2582.y, _2582.z);
            _281.x = 0.2820948064327239990234375f;
            _198 = dot(_281, _1274);
            _198 *= _FrameIndex_Weights.z;
            bool2 _2598 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zzww.x, 0.0f.xxxx.y < _FrameIndex_Weights.zzww.y, 0.0f.xxxx.z < _FrameIndex_Weights.zzww.z, 0.0f.xxxx.w < _FrameIndex_Weights.zzww.w).xz;
            _1032 = bool3(_2598.x, _1032.y, _2598.y);
            _2601 = dot(_626, _626);
            _2605 = _2601 < 0.20000000298023223876953125f;
            _2601 = rsqrt(_2601);
            _281 = _2601.xxxx * _626.xyzz;
            float4 _2617;
            if (_2605)
            {
                _2617 = _186.xyzz;
            }
            else
            {
                _2617 = _281;
            }
            _281 = _2617;
            float4 _2627;
            if (_1032.z)
            {
                _2627 = _281;
            }
            else
            {
                _2627 = _186.xyzz;
            }
            _281 = _2627;
            _1248 = float4(_281.xyw.x, _281.xyw.y, _281.xyw.z, _1248.w);
            _1248.w = 1.0f;
            _1613.x = dot(unity_SHAr, _1248);
            _1613.y = dot(unity_SHAg, _1248);
            _1613.z = dot(unity_SHAb, _1248);
            _334 = _281.ywzx * _281;
            _1625.x = dot(unity_SHBr, _334);
            _1625.y = dot(unity_SHBg, _334);
            _1625.z = dot(unity_SHBb, _334);
            _375 = _1248.y * _1248.y;
            _375 = (_1248.x * _1248.x) + (-_375);
            _1625 = (unity_SHC.xyz * _375.xxx) + _1625;
            _1613 += _1625;
            _626 = (_198.xxx * _1613) + _298;
            float3 _2710;
            if (_1032.x)
            {
                _2710 = _626;
            }
            else
            {
                _2710 = _298;
            }
            _298 = _2710;
            _298 *= _FrameIndex_Weights.yyy;
        }
        else
        {
            _186.w = 1.0f;
            _1613.x = dot(unity_SHAr, _186);
            _1613.y = dot(unity_SHAg, _186);
            _1613.z = dot(unity_SHAb, _186);
            _334 = _186.yzzx * _186.xyzz;
            _1625.x = dot(unity_SHBr, _334);
            _1625.y = dot(unity_SHBg, _334);
            _1625.z = dot(unity_SHBb, _334);
            _375 = _186.y * _186.y;
            _375 = (_186.x * _186.x) + (-_375);
            _1625 = (unity_SHC.xyz * _375.xxx) + _1625;
            _2780 = _1613 + _1625;
            _298 = _2780;
        }
        _1613 = _298;
    }
    else
    {
        _186.w = 1.0f;
        _1625.x = dot(unity_SHAr, _186);
        _1625.y = dot(unity_SHAg, _186);
        _1625.z = dot(unity_SHAb, _186);
        _334 = _186.yzzx * _186.xyzz;
        _1631.x = dot(unity_SHBr, _334);
        _1631.y = dot(unity_SHBg, _334);
        _1631.z = dot(unity_SHBb, _334);
        _375 = _186.y * _186.y;
        _375 = (_186.x * _186.x) + (-_375);
        _1631 = (unity_SHC.xyz * _375.xxx) + _1631;
        _1613 = _1625 + _1631;
    }
 _1613=RecoveredIrradiance(vs_TEXCOORD1,_186,_1613);

    _2780 = lerp(_ShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _390 = int(_VirtualLightIndex);
    _626 = 1.0f.xxx + (-_VirtualLightColor[_390]);
    _626 = (_ToggleIgnoreLightColor.xxx * _626) + _VirtualLightColor[_390];
    _2875 = dot(_186.xyz, _VirtualLightDir[_390]);
    _2601 = dot(_186.xyz, _262);
    _2601 = clamp(_2601, 0.0f, 1.0f);
    _375 = ((-_103.x) * 0.959999978542327880859375f) + 0.959999978542327880859375f;
    _2895 = (_103.x * _Smoothness) + (-_375);
    _1625 = _125 * _375.xxx;
    _1631 = _125 + (-0.039999999105930328369140625f).xxx;
    _1631 = (_103.xxx * _1631) + 0.039999999105930328369140625f.xxx;
    _2919 = ((-_103.x) * _Smoothness) + 1.0f;
    _2927 = _2919 * _2919;
    _2927 = max(_2927, 0.0078125f);
    _1637.x = _2927 * _2927;
    _2895 += 1.0f;
    _2895 = clamp(_2895, 0.0f, 1.0f);
    _2942 = (_2927 * 4.0f) + 2.0f;
    _2947 = (_2927.xx * _2927.xx) + float2(-1.0f, 1.0f);
    _2955 = uint(_FPParams0.w);
    _912.x = min(_2955, 32u);
    _2158.x = 0.0f;
    _2158.y = 0.0f;
    _2158.z = 0.0f;
    for (uint _2965 = 0u; _2965 < _912.x; _2965++)
    {
        float3 _2997 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[int(_2965)].www) + _AdditionalLightsPosition[int(_2965)].xyz;
        _675 = float4(_2997.x, _2997.y, _2997.z, _675.w);
        _1078 = dot(_675.xyz, _675.xyz);
        _1078 = max(_1078, 6.103515625e-05f);
        _2185 = rsqrt(_1078);
        float3 _3013 = _2185.xxx * _675.xyz;
        _1901 = float4(_3013.x, _3013.y, _3013.z, _1901.w);
        _2190 = 1.0f / _1078;
        _1078 *= _AdditionalLightsAttenuation[int(_2965)].x;
        _2927 = ((-_1078) * _1078) + 1.0f;
        _2927 = max(_2927, 0.0f);
        _2927 *= _2927;
        _1078 = _2190 * _2927;
        _2927 = dot(_AdditionalLightsSpotDir[int(_2965)].xyz, _1901.xyz);
        _2927 = (_2927 * _AdditionalLightsAttenuation[int(_2965)].z) + _AdditionalLightsAttenuation[int(_2965)].w;
        _2927 = clamp(_2927, 0.0f, 1.0f);
        _2927 *= _2927;
        _1078 *= _2927;
        _2927 = dot(_186.xyz, _1901.xyz);
        _2927 = clamp(_2927, 0.0f, 1.0f);
        _2927 = _1078 * _2927;
        float3 _3081 = _2927.xxx * _AdditionalLightsColor[int(_2965)].xyz;
        _2507 = float4(_3081.x, _3081.y, _3081.z, _2507.w);
        float3 _3090 = (_675.xyz * _2185.xxx) + _262;
        _675 = float4(_3090.x, _3090.y, _3090.z, _675.w);
        _1078 = dot(_675.xyz, _675.xyz);
        _1078 = max(_1078, 1.1754943508222875079687365372222e-38f);
        _1078 = rsqrt(_1078);
        float3 _3106 = _1078.xxx * _675.xyz;
        _675 = float4(_3106.x, _3106.y, _3106.z, _675.w);
        _1078 = dot(_186.xyz, _675.xyz);
        _1078 = clamp(_1078, 0.0f, 1.0f);
        _2185 = dot(_1901.xyz, _675.xyz);
        _2185 = clamp(_2185, 0.0f, 1.0f);
        _1078 *= _1078;
        _1078 = (_1078 * _2947.x) + 1.000010013580322265625f;
        _2927 = _2185 * _2185;
        _1078 *= _1078;
        _2185 = max(_2927, 0.100000001490116119384765625f);
        _1078 *= _2185;
        _1078 = _2942 * _1078;
        _1078 = _1637.x / _1078;
        _2927 = _1078 + (-6.103515625e-05f);
        _2927 = max(_2927, 0.0f);
        _2927 = min(_2927, 1000.0f);
        _2927 += (-_AdditionalLightThreshold);
        _2927 *= _AdditionalLightSharpness;
        _2927 = clamp(_2927, 0.0f, 1.0f);
        _2517 = _2927.xxx * _1631;
        _2517 = (_2517 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _1625;
        _2158 = (_2517 * _2507.xyz) + _2158;
    }
    float2 _3204 = _290.xz * _FPParams1.xy;
    _290 = float3(_3204.x, _3204.y, _290.z);
    _3208 = uint2(_290.xy);
    _3212 = uint2(_FPParams1.zw);
    _3217 = (int(_3208.y) * int(_3212.x)) + int(_3208.x);
    _3217 = int(_3212.y) * _3217;
    float3 _3238 = vs_TEXCOORD1 + (-_WorldSpaceCameraPos);
    _675 = float4(_3238.x, _3238.y, _3238.z, _675.w);
    _213.x = dot(-_213, _675.xyz);
    _3247 = log2(_213.x);
    float _3253;
    if (_181)
    {
        _3253 = _3247;
    }
    else
    {
        _3253 = _213.x;
    }
    _3251 = _3253;
    _3251 = (_3251 * _FPParams0.x) + _FPParams0.y;
    _3268 = uint(_3251);
    _3271 = uint(_FPParams2.x);
    _3271 += 4294967295u;
    _3277 = int(_3212.y) + 2;
    _3268 = min(_3268, _3271);
    _3271 = uint(_3277) * _3268;
    _3289 = (int(_3268) * _3277) + 2;
    _3295 = _3271 >> 2u;
    int _3301 = int(_3271);
    int _3302 = 0;
    int _3303 = 1;
    int _3307 = int(_3271);
    int _3308 = 1;
    int _3309 = 1;
    int2 _3311 = int2(_20(_3301, _3302, _3303), _20(_3307, _3308, _3309));
    _3298 = int3(_3311.x, _3298.y, _3311.y);
    _3315 = int2(uint2(_3298.xx) & asuint(urp_ZBins[int(_3295)].wy));
    int2 _3335 = ~_3298.xz;
    _3332 = int3(_3335.x, _3335.y, _3332.z);
    int2 _3348 = int2(uint2(_3332.xx) & asuint(urp_ZBins[int(_3295)].zx));
    _3298 = int3(_3348.x, _3348.y, _3298.z);
    int2 _3357 = int2(uint2(_3298.xy) | uint2(_3315));
    _3298 = int3(_3357.x, _3357.y, _3298.z);
    _3298.x = int(uint(_3298.z) & uint(_3298.x));
    _3277 = int(uint(_3332.y) & uint(_3298.y));
    _3271 = uint(_3277) | uint(_3298.x);
    _2507 = float4(_2158.x, _2158.y, _2158.z, _2507.w);
    _1092.x = _3217;
    _1092.y = _3289;
    _3390 = 0;
    _3391 = _3271;
    while (true)
    {
        _3295 = _3391 >> 16u;
        _3401 = _3390;
        _912.x = _3391;
        while (true)
        {
            _3410 = _3401 == 0;
            _1041 = _912.x & 65535u;
            _3417 = _3295 >= _1041;
            _3410 = _3417 && _3410;
            if (!_3410)
            {
                break;
            }
            uint _3429 = _912.x;
            int _3432 = 5;
            int _3433 = 11;
            _3212.x = _14(_3429, _3432, _3433);
            _3436 = uint4(_1092.xxyy) + _3212.xxxx;
            _3443 = _3436.yw >> uint2(2u, 2u);
            int _3452 = int(_3436.x);
            int _3453 = 0;
            int _3454 = 1;
            int _3459 = int(_3436.y);
            int _3460 = 1;
            int _3461 = 1;
            int _3466 = int(_3436.z);
            int _3467 = 0;
            int _3468 = 1;
            int _3473 = int(_3436.w);
            int _3474 = 1;
            int _3475 = 1;
            _3448 = int4(_20(_3452, _3453, _3454), _20(_3459, _3460, _3461), _20(_3466, _3467, _3468), _20(_3473, _3474, _3475));
            _3478 = int2(uint2(_3448.xx) & asuint(urp_Tiles[int(_3443.x)].wy));
            _3495 = ~_3448;
            _3498 = int2(uint2(_3495.xx) & asuint(urp_Tiles[int(_3443.x)].zx));
            int2 _3516 = int2(uint2(_3478) | uint2(_3498));
            _3332 = int3(_3516.x, _3332.y, _3516.y);
            _3519 = int(uint(_3448.y) & uint(_3332.x));
            _1044 = int(uint(_3495.y) & uint(_3332.z));
            _3519 = int(uint(_3519) | uint(_1044));
            int2 _3553 = int2(uint2(_3448.zz) & asuint(urp_ZBins[int(_3443.y)].wy));
            _3332 = int3(_3553.x, _3332.y, _3553.y);
            int2 _3567 = int2(uint2(_3495.zz) & asuint(urp_ZBins[int(_3443.y)].zx));
            _1554 = int3(_3567.x, _1554.y, _3567.y);
            int2 _3577 = int2(uint2(_1554.xz) | uint2(_3332.xz));
            _3332 = int3(_3577.x, _3577.y, _3332.z);
            _1044 = int(uint(_3448.w) & uint(_3332.x));
            _3588 = int(uint(_3495.w) & uint(_3332.y));
            _1044 = int(uint(_1044) | uint(_3588));
            _3519 = int(uint(_3519) & uint(_1044));
            _1044 = (-1) << (int(_912.x) & 31);
            _3519 = int(uint(_3519) & uint(_1044));
            _3621 = int(_3212.x) << 5;
            _3212.x = _3295 + (-uint(_3621));
            _3212.x = min(_3212.x, 31u);
            _3212.x = (-_3212.x) + 31u;
            _3212.x = 4294967295u >> (_3212.x & 31u);
            _3401 = int(_3212.x & uint(_3519));
            _3621 = int(_912.x) + 32;
            _912.x = uint(_3621) & 4294967264u;
        }
        _3391 = _912.x;
        if (_3401 == 0)
        {
            break;
        }
        _3277 = 0 - _3401;
        _3295 = uint(_3277) & uint(_3401);
        _3247 = float(_3295);
        _3295 = asuint(_3247) >> 23u;
        _3277 = int(_3295) + (-127);
        _3621 = 1 << (_3277 & 31);
        _3390 = int(uint(_3401) ^ uint(_3621));
        _3621 = int(_3391) + (-32);
        _3621 = int(uint(_3621) & 65504u);
        _3277 += _3621;
        _3277 = int(_2955) + _3277;
        float3 _3722 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[_3277].www) + _AdditionalLightsPosition[_3277].xyz;
        _1901 = float4(_3722.x, _3722.y, _3722.z, _1901.w);
        _3725 = dot(_1901.xyz, _1901.xyz);
        _3725 = max(_3725, 6.103515625e-05f);
        _922 = rsqrt(_3725);
        float3 _3739 = _922.xxx * _1901.xyz;
        _1274 = float4(_3739.x, _3739.y, _3739.z, _1274.w);
        _1078 = 1.0f / _3725;
        _3725 *= _AdditionalLightsAttenuation[_3277].x;
        _2927 = ((-_3725) * _3725) + 1.0f;
        _2927 = max(_2927, 0.0f);
        _2927 *= _2927;
        _3725 = _1078 * _2927;
        _2927 = dot(_AdditionalLightsSpotDir[_3277].xyz, _1274.xyz);
        _2927 = (_2927 * _AdditionalLightsAttenuation[_3277].z) + _AdditionalLightsAttenuation[_3277].w;
        _2927 = clamp(_2927, 0.0f, 1.0f);
        _2927 *= _2927;
        _3725 *= _2927;
        _2927 = dot(_186.xyz, _1274.xyz);
        _2927 = clamp(_2927, 0.0f, 1.0f);
        _2927 = _3725 * _2927;
        _2517 = _2927.xxx * _AdditionalLightsColor[_3277].xyz;
        float3 _3809 = (_1901.xyz * _922.xxx) + _262;
        _1901 = float4(_3809.x, _3809.y, _3809.z, _1901.w);
        _3247 = dot(_1901.xyz, _1901.xyz);
        _3247 = max(_3247, 1.1754943508222875079687365372222e-38f);
        _3247 = rsqrt(_3247);
        float3 _3825 = _3247.xxx * _1901.xyz;
        _1901 = float4(_3825.x, _3825.y, _3825.z, _1901.w);
        _3247 = dot(_186.xyz, _1901.xyz);
        _3247 = clamp(_3247, 0.0f, 1.0f);
        _3725 = dot(_1274.xyz, _1901.xyz);
        _3725 = clamp(_3725, 0.0f, 1.0f);
        _3247 *= _3247;
        _3247 = (_3247 * _2947.x) + 1.000010013580322265625f;
        _2927 = _3725 * _3725;
        _3247 *= _3247;
        _3725 = max(_2927, 0.100000001490116119384765625f);
        _3247 *= _3725;
        _3247 = _2942 * _3247;
        _3247 = _1637.x / _3247;
        _2927 = _3247 + (-6.103515625e-05f);
        _2927 = max(_2927, 0.0f);
        _2927 = min(_2927, 1000.0f);
        _2927 += (-_AdditionalLightThreshold);
        _2927 *= _AdditionalLightSharpness;
        _2927 = clamp(_2927, 0.0f, 1.0f);
        _3885 = _2927.xxx * _1631;
        _3885 = (_3885 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _1625;
        float3 _3910 = (_3885 * _2517) + _2507.xyz;
        _2507 = float4(_3910.x, _3910.y, _3910.z, _2507.w);
    }
    float3 _3913 = float3(_267.xy, _267.z);
    _3921 = RecoveredShadow(_3913.xy,_3913.z);
    _2927 = (-_MainLightShadowParams.x) + 1.0f;
    _2927 = (_3921 * _MainLightShadowParams.x) + _2927;
    _181 = 0.0f >= _267.z;
    _3946 = _267.z >= 1.0f;
    _181 = _181 || _3946;
    _2927 = _181 ? 1.0f : _2927;
    _3251 = dot(_675.xyz, _675.xyz);
    _3251 = (_3251 * _MainLightShadowParams.z) + _MainLightShadowParams.w;
    _3251 = clamp(_3251, 0.0f, 1.0f);
    _2158.x = (-_2927) + 1.0f;
    _2927 = (_3251 * _2158.x) + _2927;
    _3251 = (_2601 * 0.769999980926513671875f) + _2875;
    _2158.x = (_103.y * 1.545454502105712890625f) + (-0.515151500701904296875f);
    _3992 = _2158.x * _2158.x;
    _3998 = _2158.x * _3992;
    _4003 = min(abs(_2158.x), 1.0f);
    _2158.x = ((-_3992) * _2158.x) + _2158.x;
    _2158.x = (_4003 * _2158.x) + _3998;
    _3992 = _3251 + (-_ShadeThreshold);
    _3992 = min(_3992, 1.0f);
    _2158.x = (-_2158.x) + _3992;
    _2158.x *= _ShadeSharpness;
    _2158.x = clamp(_2158.x, 0.0f, 1.0f);
    _4047 = _2927 + (-1.0f);
    _4047 = (_103.w * _4047) + 1.0f;
    _4047 = (-_2927) + _4047;
    _4047 = (_ToggleReceiveShadowGMask * _4047) + _2927;
    _4065 = _4047 * _2158.x;
    _3251 = _2875 * _2927;
    _213 = _3251.xxx * _626;
    _3251 = _2875 + (-1.0f);
    _3251 = (_DirectionalFresnel * _3251) + 1.0f;
    _2927 = dot(-_262, _186.xyz);
    _2927 += _2927;
    _2158 = (_186.xyz * (-_2927.xxx)) + (-_262);
    _2927 = (-_FresnelSmooth) + _FresnelThreshold;
    _4003 = _FresnelSmooth + _FresnelThreshold;
    _4115 = dot(_186.xyz, _262);
    _4115 = clamp(_4115, 0.0f, 1.0f);
    _2875 = (-_4115) + 1.0f;
    _4115 = (-_2927) + _2875;
    _2927 = (-_2927) + _4003;
    _2927 = _4115 / _2927;
    _2927 = clamp(_2927, 0.0f, 1.0f);
    float3 _4148 = max(float3(_FresnelIntensity, _ReflProbeIntensity, _MetalReflProbeIntensity), 0.0f.xxx);
    _267 = float4(_4148.x, _4148.y, _4148.z, _267.w);
    _2875 = _267.x * _2927;
    _3251 *= _2875;
    _2927 = ((-_2919) * 0.699999988079071044921875f) + 1.7000000476837158203125f;
    _2919 *= _2927;
    _2919 *= 6.0f;
    _334 = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, _2158, _2919);
    _2919 = _334.w + (-1.0f);
    _2919 = (unity_SpecCube0_HDR.w * _2919) + 1.0f;
    _2919 = max(_2919, 0.0f);
    _2919 = log2(_2919);
    _2919 *= unity_SpecCube0_HDR.y;
    _2919 = exp2(_2919);
    _2919 *= unity_SpecCube0_HDR.x;
    _2158 = _334.xyz * _2919.xxx;
    _2875 = (-_267.y) + _267.z;
    _4214.x = (_103.x * _2875) + _267.y;
    float3 _4226 = _4214.xxx * _2158;
    _267 = float4(_4226.x, _4226.y, _4226.z, _267.w);
    _2919 = 1.0f / _2947.y;
    float3 _4236 = _267.xyz * _2919.xxx;
    _267 = float4(_4236.x, _4236.y, _4236.z, _267.w);
    _2158 = _213 * _1631;
    _2517 = ((-_1631) * _213) + _2895.xxx;
    _2158 = (_3251.xxx * _2517) + _2158;
    _213 = _267.xyz * _2158;
    _213 = (_1613 * _1625) + _213;
    _4264 = 0.0f < _CustomShadow;
    if (_4264)
    {
        _1613 = (-_213) + float3(_CustomShadowColor.x, _CustomShadowColor.y, _CustomShadowColor.z);
        _1613 = (_CustomShadowBlendWeight.xxx * _1613) + _213;
        _1625 = _213 + (-_1613);
        _1613 = (_4047.xxx * _1625) + _1613;
    }
    else
    {
        _1613 = _213;
    }
    _1625 = _2780 * _ShadeColor;
    _4214.x = (_375 * 0.75f) + 0.25f;
    _2158 = _4214.xxx * _1625;
    float4 _4321 = _ToggleSpecular.xxxx;
    _4317 = any(bool4(0.0f.xxxx.x != _4321.x, 0.0f.xxxx.y != _4321.y, 0.0f.xxxx.z != _4321.z, 0.0f.xxxx.w != _4321.w));
    if (_4317)
    {
        _4327 = _SpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
        _2517 = _4327.zzw + _4327.xyy;
        _2517 = (_SpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _2517;
        float3 _4351 = _2517.yyy * unity_ObjectToWorld[1].xyz;
        _267 = float4(_4351.x, _4351.y, _4351.z, _267.w);
        float3 _4362 = (unity_ObjectToWorld[0].xyz * _2517.xxx) + _267.xyz;
        _267 = float4(_4362.x, _4362.y, _4362.z, _267.w);
        float3 _4373 = (unity_ObjectToWorld[2].xyz * _2517.zzz) + _267.xyz;
        _267 = float4(_4373.x, _4373.y, _4373.z, _267.w);
        _2517 = _267.xyz + _VirtualLightDir[_390];
        _2895 = dot(_2517, _2517);
        _2895 = max(_2895, 6.103515625e-05f);
        _2895 = rsqrt(_2895);
        _3885 = _2895.xxx * _2517;
        float3 _4398 = (_2517 * _2895.xxx) + _262;
        _267 = float4(_4398.x, _4398.y, _4398.z, _267.w);
        _4047 = dot(_267.xyz, _267.xyz);
        _4047 = max(_4047, 1.1754943508222875079687365372222e-38f);
        _4047 = rsqrt(_4047);
        float3 _4414 = _4047.xxx * _267.xyz;
        _267 = float4(_4414.x, _4414.y, _4414.z, _267.w);
        _4047 = dot(_186.xyz, _267.xyz);
        _4047 = clamp(_4047, 0.0f, 1.0f);
        _4047 = log2(_4047);
        _4047 *= _SpecExp;
        _4047 = exp2(_4047);
        _3251 = dot(_3885, _267.xyz);
        _3251 = clamp(_3251, 0.0f, 1.0f);
        _4047 *= _4047;
        _4047 = (_4047 * _2947.x) + 1.000010013580322265625f;
        _2895 = _3251 * _3251;
        _4047 *= _4047;
        _3251 = max(_2895, 0.100000001490116119384765625f);
        _4047 *= _3251;
        _4047 = _2942 * _4047;
        _4047 = _1637.x / _4047;
        _2895 = _4047 + (-6.103515625e-05f);
        _2895 = max(_2895, 0.0f);
        _2895 = min(_2895, 100.0f);
        _2895 += (-_SpecThreshold);
        _2895 *= _SpecSharpness;
        _2517 = _2895.xxx * _1631;
        _2517 *= float3(float3(_SpecStrength, _SpecStrength, _SpecStrength));
        _2517 *= float3(_SpecTintColor.x, _SpecTintColor.y, _SpecTintColor.z);
    }
    else
    {
        float3 _4516 = (_139 * _253.xxx) + _VirtualLightDir[_390];
        _267 = float4(_4516.x, _4516.y, _4516.z, _267.w);
        _4047 = dot(_267.xyz, _267.xyz);
        _4047 = max(_4047, 1.1754943508222875079687365372222e-38f);
        _4047 = rsqrt(_4047);
        float3 _4532 = _4047.xxx * _267.xyz;
        _267 = float4(_4532.x, _4532.y, _4532.z, _267.w);
        _4047 = dot(_186.xyz, _267.xyz);
        _4047 = clamp(_4047, 0.0f, 1.0f);
        _3251 = dot(_VirtualLightDir[_390], _267.xyz);
        _3251 = clamp(_3251, 0.0f, 1.0f);
        _4047 *= _4047;
        _4047 = (_4047 * _2947.x) + 1.000010013580322265625f;
        _139.x = _3251 * _3251;
        _4047 *= _4047;
        _3251 = max(_139.x, 0.100000001490116119384765625f);
        _4047 *= _3251;
        _4047 = _2942 * _4047;
        _4047 = _1637.x / _4047;
        _139.x = _4047 + (-6.103515625e-05f);
        _139.x = max(_139.x, 0.0f);
        _139.x = min(_139.x, 1000.0f);
        _2517 = _139.xxx * _1631;
    }
    _139 = (_125 * _375.xxx) + _2517;
    _139 = ((-_1625) * _4214.xxx) + _139;
    _139 = (_4065.xxx * _139) + _2158;
    _4264 = 0.0f < _ToggleInvSpecular;
    if (_4264)
    {
        _4619 = _InvSpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
        _1625 = _4619.zzw + _4619.xyy;
        _1625 = (_InvSpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _1625;
        float3 _4641 = _1625.yyy * unity_ObjectToWorld[1].xyz;
        _4214 = float4(_4641.x, _4641.y, _4214.z, _4641.z);
        float3 _4652 = (unity_ObjectToWorld[0].xyz * _1625.xxx) + _4214.xyw;
        _4214 = float4(_4652.x, _4652.y, _4214.z, _4652.z);
        float3 _4663 = (unity_ObjectToWorld[2].xyz * _1625.zzz) + _4214.xyw;
        _4214 = float4(_4663.x, _4663.y, _4214.z, _4663.z);
        _198 = dot(_4214.xyw, _4214.xyw);
        _198 = max(_198, 1.1754943508222875079687365372222e-38f);
        _198 = rsqrt(_198);
        _262 = (_4214.xyw * _198.xxx) + _262;
        _4214.x = dot(_186.xyz, _262);
        _4214.x = (-_4214.x) + 1.0f;
        _4214.x = clamp(_4214.x, 0.0f, 1.0f);
        _253 = log2(_4214.x);
        _253 *= _InvSpecExp;
        _253 = exp2(_253);
        _253 = (_253 * _103.z) + (-_InvSpecThreshold);
        _253 *= _InvSpecSharpness;
        _253 = clamp(_253, 0.0f, 1.0f);
        _253 *= _InvSpecStrength;
        _262 = _253.xxx * _InvSpecColor;
    }
    else
    {
        _262.x = 0.0f;
        _262.y = 0.0f;
        _262.z = 0.0f;
    }
    _1613 *= float3(float3(_EnvLightStrength, _EnvLightStrength, _EnvLightStrength));
    _139 = (_139 * _626) + _1613;
    _139 = (_262 * _626) + _139;
    _139 = _2507.xyz + _139;
    float3 _4772 = (_173 * _EmissionStrength.xxx) + _139;
    _4765 = float4(_4772.x, _4772.y, _4772.z, _4765.w);
    _4264 = _Surface == 1.0f;
    float _4779;
    if (_4264)
    {
        _4779 = _74.x;
    }
    else
    {
        _4779 = 1.0f;
    }
    _4765.w = _4779;
}

SPIRV_Cross_Output frag(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    vs_TEXCOORD0 = stage_input.vs_TEXCOORD0;
    vs_TEXCOORD1 = stage_input.vs_TEXCOORD1;
    vs_TEXCOORD2 = stage_input.vs_TEXCOORD2;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._4765 = _4765;
    float fog=saturate((distance(stage_input.vs_TEXCOORD1,_WorldSpaceCameraPos)-_RecoveredFogRange.x)/max(.01,_RecoveredFogRange.y-_RecoveredFogRange.x))*_FogEnable;stage_output._4765.rgb=lerp(stage_output._4765.rgb,_RecoveredFogColor.rgb,fog);return stage_output;
}
