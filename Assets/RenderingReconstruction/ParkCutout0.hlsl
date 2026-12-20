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
static const int _405 = SPIRV_CROSS_CONSTANT_ID_1;
static const uint _406 = (uint(_405) + 0u);
static const uint _408 = (_406 & 2147483648u);
static const int _409 = int(_408 + 0u);
static const int _411 = (-_405);

struct _690
{
    uint _m0[3];
};

struct _879
{
    uint _m0[1];
};

struct _1165
{
    uint _m0[1];
};

struct _1341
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
    float4 _108_m4;
    float4 _108_m5;
    float4 _108_m6;
    float4 _BaseColor;
    float _Saturation;
    float4 _108_m9;
    float4 _108_m10;
    float _108_m11;
    float _Cutoff;
    float _Smoothness;
    float _Metallic;
    float _108_m15;
    float _108_m16;
    float _108_m17;
    float _108_m18;
    float _108_m19;
    float _108_m20;
    float _108_m21;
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
    float _108_m44;
    float _DitherAlpha;
    float _108_m46;
    float _108_m47;
    float _DirectionalFresnel;
    float _FresnelThreshold;
    float _FresnelSmooth;
    float _FresnelIntensity;
    float _ReflProbeIntensity;
    float _MetalReflProbeIntensity;
    float _CustomShadow;
    float _CustomShadowBlendWeight;
    float3 _CustomShadowColor;
    float _108_m57;
    float4 _108_m58;
    float4 _108_m59;
    float4 _108_m60;
    float4 _108_m61;



    float4 _MainLightWorldToShadow[20];
    float4 _CascadeShadowSplitSpheres0;
    float4 _CascadeShadowSplitSpheres1;
    float4 _CascadeShadowSplitSpheres2;
    float4 _CascadeShadowSplitSpheres3;
    float4 _CascadeShadowSplitSphereRadii;
    float4 _249_m6;
    float4 _249_m7;
    float4 _MainLightShadowParams;
    float4 _249_m9;
    float4 _249_m10;
    float4 _249_m11;
    float4 _249_m12;
    float4 _249_m13;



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


    float4 _1071_m2;
    float4 _1071_m3;

    float4 _1071_m5;
    float4 _1071_m6[2];
    float4 _1071_m7;

    float4 _1071_m9;
    float4 _1071_m10;
    float4 _1071_m11;
    float4 _1071_m12;
    float4 _1071_m13;
    float4 _1071_m14;
    float4 _1071_m15;
    float4 _1071_m16;
    float4 _1071_m17;
    float4 _1071_m18;
    float4 _1071_m19;







    float4 _1071_m27;
    float4 _1071_m28;
    float4 _1071_m29[4];
    float4 _1071_m30[4];
    float4 _1071_m31;
    float4 _1071_m32;
    float4 _1071_m33;


ByteAddressBuffer _AntiLeakData;
ByteAddressBuffer _SkyPrecomputedDirections;

    float4 _AdditionalLightsPosition[32];
    float4 _AdditionalLightsColor[32];
    float4 _AdditionalLightsAttenuation[32];
    float4 _AdditionalLightsSpotDir[32];
    float4 _3057_m4[32];
    float _3057_m5[32];



    float4 urp_ZBins[1024];



    float4 urp_Tiles[1024];


Texture2D<float4> _BaseMap;
SamplerState sampler_BaseMap;
Texture3D<float4> _APVResValidity;
Texture3D<float4> _APVResL0_L1Rx;
SamplerState sampler_LinearClamp;
Texture3D<float4> _APVResL1G_L1Ry;
Texture3D<float4> _APVResL1B_L1Rz;
Texture3D<float4> _SkyOcclusionTexL0L1;
Texture3D<float4> _SkyShadingDirectionIndicesTex;
Texture2D<float4> _MaskMap;
SamplerState sampler_MaskMap;
Texture2D<float4> _ShadeMap;
SamplerState sampler_ShadeMap;
Texture2D<float4> _MainLightShadowmapTexture;
SamplerComparisonState sampler_MainLightShadowmapTexture;



static float4 gl_FragCoord;
static float2 vs_TEXCOORD0;
static float3 vs_TEXCOORD1;
static float3 vs_TEXCOORD2;
static float4 _4821;

struct SPIRV_Cross_Input
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD2 : TEXCOORD2;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 _4821 : SV_Target0;
};

static float4 _74;
static float4 _103;
static float3 _116;
static float _124;
static float _130;
static bool _152;
static float3 _157;
static float3 _167;
static float3 _194;
static float4 _218;
static float3 _225;
static float3 _239;
static float3 _255;
static float4 _262;
static float3 _272;
static float4 _280;
static bool4 _301;
static float4 _307;
static float3 _324;
static uint _361;
static int _366;
static int _404;
static int _410;
static int _417;
static bool _425;
static float _459;
static float3 _485;
static bool3 _553;
static bool3 _610;
static float4 _653;
static uint3 _665;
static uint _705;
static uint4 _720;
static uint4 _728;
static uint4 _787;
static int3 _802;
static int _852;
static uint _905;
static float _923;
static bool _1031;
static int _1043;
static float _1077;
static int4 _1091;
static float4 _1209;
static float4 _1254;
static bool2 _1271;
static float4 _1282;
static bool _1334;
static uint4 _1384;
static uint3 _1406;
static float3 _1412;
static int4 _1415;
static float4 _1420;
static uint4 _1455;
static uint4 _1462;
static uint4 _1497;
static float4 _1501;
static int3 _1506;
static float4 _1512;
static float _1557;
static int3 _1568;
static float3 _1623;
static float3 _1635;
static float3 _1641;
static float4 _1647;
static bool2 _1659;
static float4 _1744;
static float4 _1755;
static float4 _1767;
static float4 _1915;
static uint _2020;
static int _2023;
static float _2049;
static float _2152;
static float3 _2173;
static float _2205;
static uint4 _2222;
static float4 _2230;
static bool2 _2386;
static uint4 _2416;
static bool _2436;
static float3 _2440;
static float4 _2511;
static float3 _2521;
static bool _2615;
static float3 _2793;
static float3 _2870;
static float _2881;
static bool _2900;
static int _2910;
static float3 _2962;
static float _2987;
static float _3001;
static float _3015;
static uint _3029;
static float _3079;
static float _3089;
static float _3098;
static uint3 _3288;
static float _3329;
static float3 _3333;
static uint _3353;
static uint _3357;
static int _3363;
static int _3375;
static uint _3381;
static int3 _3384;
static int3 _3400;
static int2 _3420;
static int _3477;
static uint _3478;
static int _3488;
static uint _3490;
static uint4 _3518;
static uint2 _3526;
static int4 _3531;
static int4 _3577;
static int _3603;
static int3 _3640;
static int _3673;
static int _3705;
static float3 _3955;
static float _3991;
static bool _4019;
static float _4054;
static float _4080;
static float _4087;
static float _4152;
static float _4213;
static bool _4349;
static float4 _4411;
static float _4457;
static bool _4668;
static bool _4849;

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
    _103 = _74.wxyz * _BaseColor.wxyz;
    _116.x = _Saturation * (-0.00999999977648258209228515625f);
    _124 = (_Saturation * 0.00999999977648258209228515625f) + 1.0f;
    _130 = dot(_103.yzw, float3(0.21267290413379669189453125f, 0.715152204036712646484375f, 0.072175003588199615478515625f));
    _116.x *= _130;
    _116 = (_103.yzw * _124.xxx) + _116.xxx;
    _152 = unity_OrthoParams.w == 0.0f;
    _157 = (-vs_TEXCOORD1) + _WorldSpaceCameraPos;
    _167.x = dot(_157, _157);
    _167.x = rsqrt(_167.x);
    _157 *= _167.xxx;
    _167.x = unity_MatrixV[0].z;
    _167.y = unity_MatrixV[1].z;
    _167.z = unity_MatrixV[2].z;
    float3 _197;
    if (_152)
    {
        _197 = _157;
    }
    else
    {
        _197 = _167;
    }
    _194 = _197;
    _157.x = dot(vs_TEXCOORD2, vs_TEXCOORD2);
    _157.x = max(_157.x, 1.1754943508222875079687365372222e-38f);
    _157.x = rsqrt(_157.x);
    float3 _222 = _157.xxx * vs_TEXCOORD2;
    _218 = float4(_222.x, _222.y, _222.z, _218.w);
    _225.x = dot(_194, _194);
    _225.x = max(_225.x, 6.103515625e-05f);
    _225.x = rsqrt(_225.x);
    _239 = _194 * _225.xxx;
    _157 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres0.xyz);
    _255 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres1.xyz);
    float3 _269 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres2.xyz);
    _262 = float4(_269.x, _269.y, _269.z, _262.w);
    _272 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres3.xyz);
    _280.x = dot(_157, _157);
    _280.y = dot(_255, _255);
    _280.z = dot(_262.xyz, _262.xyz);
    _280.w = dot(_272, _272);
    _301 = bool4(_280.x < _CascadeShadowSplitSphereRadii.x, _280.y < _CascadeShadowSplitSphereRadii.y, _280.z < _CascadeShadowSplitSphereRadii.z, _280.w < _CascadeShadowSplitSphereRadii.w);
    _307.x = float(_301.x);
    _307.y = float(_301.y);
    _307.z = float(_301.z);
    _307.w = float(_301.w);
    _324.x = _301.x ? (-1.0f) : (-0.0f);
    _324.y = _301.y ? (-1.0f) : (-0.0f);
    _324.z = _301.z ? (-1.0f) : (-0.0f);
    _324 = _307.yzw + _324;
    float3 _345 = max(_324, 0.0f.xxx);
    _307 = float4(_307.x, _345.x, _345.y, _345.z);
    _324.x = dot(_307, float4(4.0f, 3.0f, 2.0f, 1.0f));
    _324.x = (-_324.x) + 4.0f;
    _361 = uint(_324.x);
    _366 = int(_361) << 2;
    _255 = vs_TEXCOORD1.yyy * _MainLightWorldToShadow[_366 + 1].xyz;
    _255 = (_MainLightWorldToShadow[_366].xyz * vs_TEXCOORD1.xxx) + _255;
    _255 = (_MainLightWorldToShadow[_366 + 2].xyz * vs_TEXCOORD1.zzz) + _255;
    _157 = _255 + _MainLightWorldToShadow[_366 + 3].xyz;
    _404 = _409;
    _410 = max(_405, _411);
    _410 = int(uint(_410) & 1u);
    _417 = 0 - _410;
    _404 = (_404 != 0) ? _417 : _410;
    _425 = 0 < _404;
    float2 _430;
    if (_425)
    {
        _430 = _ScaledScreenParams.yx;
    }
    else
    {
        _430 = _ScaledScreenParams.xy;
    }
    _255 = float3(_430.x, _430.y, _255.z);
    float2 _449 = 1.0f.xx / float2(_255.xy);
    _255 = float3(_449.x, _449.y, _255.z);
    float2 _456 = _255.xy * _57.xy;
    _255 = float3(_456.x, _456.y, _255.z);
    _459 = (_255.y * _ScaleBiasRt.x) + _ScaleBiasRt.y;
    _255.z = (-_459) + 1.0f;
    if (_EnableProbeVolumes != 0u)
    {
        _459 = trunc(_FrameIndex_Weights.x);
        float2 _494 = (_459.xx * float2(2.0829999446868896484375f, 4.867000102996826171875f)) + _57.xy;
        _485 = float3(_494.x, _485.y, _494.y);
        _459 = dot(_485.xz, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f));
        _459 = frac(_459);
        _459 *= 52.98291778564453125f;
        _459 = frac(_459);
        float2 _515 = _459.xx * float2(100.0f, 1000.0f);
        _485 = float3(_515.x, _485.y, _515.y);
        float2 _520 = frac(_485.xz);
        _485 = float3(_520.x, _485.y, _520.y);
        float2 _527 = _485.xz + (-0.5f).xx;
        _485 = float3(_527.x, _485.y, _527.y);
        _272 = _485.zzz * unity_MatrixInvV[0].xyz;
        _272 = (unity_MatrixInvV[1].xyz * _485.xxx) + _272;
        _272 = (_194 * _225.xxx) + _272;
        _553.x = 0.0f < _MinEntryPos_Noise.w;
        _459 *= _MinEntryPos_Noise.w;
        _272 = (_459.xxx * _272) + vs_TEXCOORD1;
        float3 _570;
        if (_553.x)
        {
            _570 = _272;
        }
        else
        {
            _570 = vs_TEXCOORD1;
        }
        _272 = _570;
        _272 += (-_Offset_LayerCount.xyz);
        _272 = (_218.xyz * _Biases_NormalizationClamp.xxx) + _272;
        _272 = (_239 * _Biases_NormalizationClamp.yyy) + _272;
        float3 _602 = _272 * _MaxLoadedCellInEntries_RcpIndirectionEntryDim.www;
        _280 = float4(_602.x, _602.y, _602.z, _280.w);
        float3 _607 = floor(_280.xyz);
        _280 = float4(_607.x, _607.y, _607.z, _280.w);
        _610 = bool4(_280.xyzx.x >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.x, _280.xyzx.y >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.y, _280.xyzx.z >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.z, _280.xyzx.w >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.w).xyz;
        _425 = _610.y && _610.x;
        _425 = _610.z && _425;
        _610 = bool4(_MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.x >= _280.xyzx.x, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.y >= _280.xyzx.y, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.z >= _280.xyzx.z, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.w >= _280.xyzx.w).xyz;
        _553.x = _610.y && _610.x;
        _553.x = _610.z && _553.x;
        _425 = _425 && _553.x;
        if (_425)
        {
            float3 _660 = _280.xyz + (-_MinEntryPos_Noise.xyz);
            _653 = float4(_660.x, _660.y, _660.z, _653.w);
            _665 = uint3(_653.xyz);
            _404 = (int(_665.y) * int(_EntryCount_X_XY_LeakReduction.x)) + int(_665.x);
            _404 = (int(_665.z) * int(_EntryCount_X_XY_LeakReduction.y)) + _404;
            _665 = uint3(_APVResCellIndices.Load(_404 * 12 + 0), _APVResCellIndices.Load(_404 * 12 + 4), _APVResCellIndices.Load(_404 * 12 + 8));
            _705 = _665.x >> 29u;
            _459 = float(_705);
            _459 *= 1.58496248722076416015625f;
            _459 = exp2(_459);
            _459 = round(_459);
            uint3 _725 = _665 & uint3(536870911u, 1023u, 1023u);
            _720 = uint4(_725.x, _725.y, _725.z, _720.w);
            uint _729 = _665.y;
            int _732 = 10;
            int _733 = 10;
            uint _735 = _665.z;
            int _738 = 10;
            int _739 = 10;
            uint _742 = _665.z;
            int _745 = 20;
            int _746 = 10;
            uint _748 = _665.y;
            int _751 = 20;
            int _752 = 10;
            _728 = uint4(_14(_729, _732, _733), _14(_735, _738, _739), _14(_742, _745, _746), _14(_748, _751, _752));
            _553.x = int(_665.x) != (-1);
            float3 _768 = ((-_280.xyz) * _MinLoadedCellInEntries_IndirectionEntryDim.www) + _272;
            _280 = float4(_768.x, _768.y, _768.z, _280.w);
            _459 *= _PoolDim_MinBrickSize.w;
            float3 _779 = _280.xyz / _459.xxx;
            _280 = float4(_779.x, _779.y, _779.z, _280.w);
            float3 _784 = floor(_280.xyz);
            _280 = float4(_784.x, _784.y, _784.z, _280.w);
            uint3 _790 = uint3(_280.xyz);
            _787 = uint4(_790.x, _790.y, _790.z, _787.w);
            uint3 _797 = min(_787.xyz, uint3(26u, 26u, 26u));
            _787 = uint4(_797.x, _797.y, _797.z, _787.w);
            _802.x = 0 - int(_720.y);
            int2 _814 = int2(0, 0) - int2(_728.xw);
            _802 = int3(_802.x, _814.x, _814.y);
            uint3 _821 = _787.xyz + uint3(_802);
            _787 = uint4(_821.x, _821.y, _821.z, _787.w);
            _728.x = _720.z;
            _610 = bool4(_787.xyzx.x < _728.xyzx.x, _787.xyzx.y < _728.xyzx.y, _787.xyzx.z < _728.xyzx.z, _787.xyzx.w < _728.xyzx.w).xyz;
            _425 = _610.y && _610.x;
            _425 = _610.z && _425;
            if (_425)
            {
                _404 = int(_728.y) * int(_720.z);
                _852 = (int(_787.x) * int(_728.y)) + int(_787.y);
                _404 = (int(_787.z) * _404) + _852;
                _404 = (int(_720.x) * 243) + _404;
                _705 = _APVResIndex.Load(_404 * 4 + 0);
            }
            else
            {
                _705 = 4294967295u;
            }
            _705 = _553.x ? _705 : 4294967295u;
        }
        else
        {
            _705 = 4294967295u;
        }
        _417 = int((int(_705) != (-1)) ? 4294967295u : 0u);
        _852 = ~_417;
        if (_417 != 0)
        {
            _905 = _705 >> 28u;
            _705 &= 268435455u;
            _459 = float(_705);
            _280.x = _459 * _RcpPoolDim_XY.w;
            _280.z = floor(_280.x);
            _923 = _PoolDim_MinBrickSize.y * _PoolDim_MinBrickSize.x;
            _459 = ((-_280.z) * _923) + _459;
            _923 = _459 * _RcpPoolDim_XY.x;
            _280.y = floor(_923);
            _459 = ((-_280.y) * _PoolDim_MinBrickSize.x) + _459;
            _280.x = floor(_459);
            _459 = float(_905);
            _459 *= 1.58496248722076416015625f;
            _459 = exp2(_459);
            _459 *= _PoolDim_MinBrickSize.w;
            _272 /= _459.xxx;
            _272 = frac(_272);
            float3 _974 = _280.xyz + 0.5f.xxx;
            _280 = float4(_974.x, _974.y, _974.z, _280.w);
            _272 = (_272 * 3.0f.xxx) + _280.xyz;
            _272 *= _RcpPoolDim_XY.xyz;
            _425 = int(_EntryCount_X_XY_LeakReduction.z) == 2;
            if (_425)
            {
                float3 _1001 = (_272 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                _280 = float4(_1001.x, _1001.y, _1001.z, _280.w);
                float3 _1006 = frac(_280.yzx);
                _653 = float4(_1006.x, _1006.y, _1006.z, _653.w);
                uint3 _1012 = uint3(int3(_280.xyz));
                _728 = uint4(_1012.x, _1012.y, _1012.z, _728.w);
                _728.w = 0u;
                _459 = _APVResValidity.Load(int4(int3(_728.xyz), int(_728.w))).x;
                _905 = uint(_Offset_LayerCount.w);
                _1031 = int(_905) == 1;
                _280.x = _459 * 255.0f;
                _787.x = uint(_280.x);
                _1043 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                _1043 = int(uint(_1043) | _ProbeVolumeLayerMask.z);
                _1043 = int(uint(_1043) | _ProbeVolumeLayerMask.w);
                _1043 = int(uint(_1043) & asuint(unity_RenderingLayer.x));
                float _1081;
                if (_1043 != 0)
                {
                    _1081 = unity_RenderingLayer.x;
                }
                else
                {
                    _1081 = asfloat(-1);
                }
                _1077 = _1081;
                _1091 = int4(asuint(_1077.xxxx) & _ProbeVolumeLayerMask);
                _1077 = (_1091.x != 0) ? _459 : 0.0f;
                uint3 _1112 = asuint(_459.xxx) >> uint3(8u, 16u, 24u);
                _720 = uint4(_1112.x, _1112.y, _1112.z, _720.w);
                _459 = asfloat(asuint(_1077) | _720.x);
                _459 = (_1091.y != 0) ? _459 : _1077;
                _1077 = asfloat(_720.y | asuint(_459));
                _459 = (_1091.z != 0) ? _1077 : _459;
                _1077 = asfloat(_720.z | asuint(_459));
                _459 = (_1091.w != 0) ? _1077 : _459;
                _705 = asuint(_459) & 255u;
                uint _1156;
                if (_1031)
                {
                    _1156 = _787.x;
                }
                else
                {
                    _1156 = _705;
                }
                _705 = _1156;
                _905 = _AntiLeakData.Load(_705 * 4 + 0);
                _728 = _905.xxxx & uint4(4u, 2u, 32u, 16u);
                _262 = float4(_728);
                _262 = min(_262, 1.0f.xxxx);
                float2 _1191 = (_262.yw * _653.zx) + (-_653.zx);
                _280 = float4(_1191.x, _1191.y, _280.z, _280.w);
                float2 _1198 = _262.xz + _280.xy;
                _280 = float4(_1198.x, _1198.y, _280.z, _280.w);
                uint2 _1206 = _905.xx & uint2(256u, 128u);
                _720 = uint4(_1206.x, _1206.y, _720.z, _720.w);
                float2 _1212 = float2(_720.xy);
                _1209 = float4(_1212.x, _1212.y, _1209.z, _1209.w);
                float2 _1217 = min(_1209.xy, 1.0f.xx);
                _1209 = float4(_1217.x, _1217.y, _1209.z, _1209.w);
                _923 = (_1209.y * _653.y) + (-_653.y);
                _280.z = _923 + _1209.x;
                float3 _1241 = (_280.xyz * _RcpPoolDim_XY.xyz) + _272;
                _280 = float4(_1241.x, _1241.y, _1241.z, _280.w);
                _262 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _280.xyz, 0.0f).wxyz;
                _1254 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _280.xyz, 0.0f);
                _1209 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _280.xyz, 0.0f);
                _1271 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                if (_1271.x)
                {
                    _1282 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _280.xyz, 0.0f);
                }
                else
                {
                    _1282.x = 0.0f;
                    _1282.y = 0.0f;
                    _1282.z = 0.0f;
                    _1282.w = 0.0f;
                }
                if (_1271.y)
                {
                    float3 _1305 = (_280.xyz * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    _280 = float4(_1305.x, _1305.y, _1305.z, _280.w);
                    uint3 _1311 = uint3(int3(_280.xyz));
                    _787 = uint4(_1311.x, _1311.y, _1311.z, _787.w);
                    _787.w = 0u;
                    _280.x = _SkyShadingDirectionIndicesTex.Load(int4(int3(_787.xyz), int(_787.w))).x;
                    _280.x *= 255.0f;
                    _787.x = uint(_280.x);
                    _1334 = int(_787.x) == 255;
                    float3 _1361 = float3(asfloat(_SkyPrecomputedDirections.Load(_787.x * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_787.x * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_787.x * 12 + 8)));
                    _280 = float4(_1361.x, _280.y, _1361.y, _1361.z);
                    float3 _1365;
                    if (_1334)
                    {
                        _1365 = 0.0f.xxx;
                    }
                    else
                    {
                        _1365 = _280.xzw;
                    }
                    _280 = float4(_1365.x, _1365.y, _1365.z, _280.w);
                }
                else
                {
                    _280.x = 0.0f;
                    _280.y = 0.0f;
                    _280.z = 0.0f;
                }
                _425 = int(_705) != 255;
                if (_425)
                {
                    uint _1386 = _905;
                    int _1387 = 1;
                    int _1388 = 2;
                    uint _1391 = _905;
                    int _1392 = 4;
                    int _1393 = 2;
                    uint _1396 = _905;
                    int _1397 = 7;
                    int _1398 = 2;
                    uint _1401 = _905;
                    int _1402 = 10;
                    int _1403 = 2;
                    _1384 = uint4(_14(_1386, _1387, _1388), _14(_1391, _1392, _1393), _14(_1396, _1397, _1398), _14(_1401, _1402, _1403));
                    _1406 = _905.xxx & uint3(1u, 8u, 64u);
                    _1412 = float3(_1406);
                    _1415 = int4(_1384) + int4(-1, -1, -1, -1);
                    _1420 = float4(_1415);
                    _459 = (_1420.x * _653.z) + _1412.x;
                    float2 _1433 = min(_1412.yz, 1.0f.xx);
                    _1412 = float3(_1433.x, _1433.y, _1412.z);
                    float2 _1443 = (_1420.yz * _653.xy) + _1412.xy;
                    _1412 = float3(_1443.x, _1443.y, _1412.z);
                    _459 *= _1412.x;
                    _1420.x = _1412.y * _459;
                    _1455 = _905.xxxx >> uint4(9u, 9u, 18u, 18u);
                    uint _1465 = _905;
                    int _1466 = 13;
                    int _1467 = 2;
                    uint _1471 = _905;
                    int _1472 = 16;
                    int _1473 = 2;
                    uint _1476 = _905;
                    int _1477 = 9;
                    int _1478 = 1;
                    uint _1482 = _905;
                    int _1483 = 19;
                    int _1484 = 2;
                    _1462 = uint4(_14(_1465, _1466, _1467), _14(_1471, _1472, _1473), _14(_1476, _1477, _1478), _14(_1482, _1483, _1484));
                    _923 = float(_1462.z);
                    _923 = (_1420.w * _653.z) + _923;
                    _1497 = _1455 & uint4(8u, 64u, 8u, 64u);
                    _1501 = float4(_1497);
                    _1501 = min(_1501, 1.0f.xxxx);
                    _1506 = int3(_1462.xyw) + int3(-1, -1, -1);
                    float3 _1514 = float3(_1506);
                    _1512 = float4(_1514.x, _1514.y, _1514.z, _1512.w);
                    float2 _1524 = (_1512.xy * _653.xy) + _1501.xy;
                    _1412 = float3(_1524.x, _1412.y, _1524.y);
                    _923 *= _1412.x;
                    _1420.y = _1412.z * _923;
                    uint _1538 = _905;
                    int _1539 = 22;
                    int _1540 = 2;
                    uint _1544 = _905;
                    int _1545 = 25;
                    int _1546 = 2;
                    uint _1550 = _905;
                    int _1551 = 18;
                    int _1552 = 1;
                    uint3 _1554 = uint3(_14(_1538, _1539, _1540), _14(_1544, _1545, _1546), _14(_1550, _1551, _1552));
                    _1462 = uint4(_1554.x, _1554.y, _1462.z, _1554.z);
                    _1557 = float(_1462.w);
                    _1557 = (_1512.z * _653.z) + _1557;
                    int2 _1573 = int2(_1462.xy) + int2(-1, -1);
                    _1568 = int3(_1573.x, _1568.y, _1573.y);
                    float2 _1578 = float2(_1568.xz);
                    _1412 = float3(_1578.x, _1412.y, _1578.y);
                    float2 _1588 = (_1412.xz * _653.xy) + _1501.zw;
                    _1412 = float3(_1588.x, _1412.y, _1588.y);
                    _1557 *= _1412.x;
                    _1420.z = _1412.z * _1557;
                    _459 = (_459 * _1412.y) + _1420.y;
                    _459 = (_1557 * _1412.z) + _459;
                    _459 = max(_459, 9.9999997473787516355514526367188e-05f);
                    _459 = 1.0f / _459;
                    _1412 = _459.xxx * _1420.xyz;
                    _1623 = _262.yzw * _1412.xxx;
                    _262.y = _1254.w;
                    _262.z = _1209.w;
                    _1635 = _1412.xxx * _262.xyz;
                    _1641 = _1254.xyz * _1412.xxx;
                    float3 _1652 = _1209.xyz * _1412.xxx;
                    _1647 = float4(_1652.x, _1652.y, _1652.z, _1647.w);
                    _1282 = _1412.xxxx * _1282;
                    _1659 = bool4(_1412.yzyy.x != 0.0f.xxxx.x, _1412.yzyy.y != 0.0f.xxxx.y, _1412.yzyy.z != 0.0f.xxxx.z, _1412.yzyy.w != 0.0f.xxxx.w).xy;
                    if (_1659.x)
                    {
                        _1462 = _1455.yyyy & uint4(4u, 2u, 32u, 16u);
                        _1512 = float4(_1462);
                        _1512 = min(_1512, 1.0f.xxxx);
                        float2 _1683 = (_1512.yw * _653.zx) + (-_653.zx);
                        _1420 = float4(_1683.x, _1420.y, _1683.y, _1420.w);
                        float2 _1690 = _1420.xz + _1512.xz;
                        _1512 = float4(_1690.x, _1690.y, _1512.z, _1512.w);
                        uint2 _1695 = _1455.yy & uint2(256u, 128u);
                        _1384 = uint4(_1695.x, _1384.y, _1695.y, _1384.w);
                        float2 _1700 = float2(_1384.xz);
                        _1420 = float4(_1700.x, _1420.y, _1700.y, _1420.w);
                        float2 _1705 = min(_1420.xz, 1.0f.xx);
                        _1420 = float4(_1705.x, _1420.y, _1705.y, _1420.w);
                        _459 = (_1420.z * _653.y) + (-_653.y);
                        _1512.z = _459 + _1420.x;
                        float3 _1729 = (_1512.xyz * _RcpPoolDim_XY.xyz) + _272;
                        _1420 = float4(_1729.x, _1420.y, _1729.y, _1729.z);
                        _1512 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1420.xzw, 0.0f);
                        _1501 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1420.xzw, 0.0f);
                        _1744 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1420.xzw, 0.0f);
                        if (_1271.x)
                        {
                            _1755 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1420.xzw, 0.0f);
                        }
                        else
                        {
                            _1755.x = 0.0f;
                            _1755.y = 0.0f;
                            _1755.z = 0.0f;
                            _1755.w = 0.0f;
                        }
                        _1767.x = _1512.w;
                        _1767.y = _1501.w;
                        _1767.z = _1744.w;
                        _1623 = (_1512.xyz * _1412.yyy) + _1623;
                        _1635 = (_1767.xyz * _1412.yyy) + _1635;
                        _1641 = (_1501.xyz * _1412.yyy) + _1641;
                        float3 _1805 = (_1744.xyz * _1412.yyy) + _1647.xyz;
                        _1647 = float4(_1805.x, _1805.y, _1805.z, _1647.w);
                        _1282 = (_1755 * _1412.yyyy) + _1282;
                    }
                    if (_1659.y)
                    {
                        _1384 = _1455.wwww & uint4(4u, 2u, 32u, 16u);
                        _1420 = float4(_1384);
                        _1420 = min(_1420, 1.0f.xxxx);
                        float2 _1833 = (_1420.yw * _653.zx) + (-_653.zx);
                        _653 = float4(_1833.x, _653.y, _1833.y, _653.w);
                        float2 _1840 = _653.xz + _1420.xz;
                        _1420 = float4(_1840.x, _1840.y, _1420.z, _1420.w);
                        uint2 _1845 = _1455.ww & uint2(256u, 128u);
                        _665 = uint3(_1845.x, _665.y, _1845.y);
                        float2 _1850 = float2(_665.xz);
                        _653 = float4(_1850.x, _653.y, _1850.y, _653.w);
                        float2 _1855 = min(_653.xz, 1.0f.xx);
                        _653 = float4(_1855.x, _653.y, _1855.y, _653.w);
                        _459 = (_653.z * _653.y) + (-_653.y);
                        _1420.z = _459 + _653.x;
                        float3 _1879 = (_1420.xyz * _RcpPoolDim_XY.xyz) + _272;
                        _653 = float4(_1879.x, _1879.y, _1879.z, _653.w);
                        _1420 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _653.xyz, 0.0f);
                        _1767 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _653.xyz, 0.0f);
                        _1512 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _653.xyz, 0.0f);
                        if (_1271.x)
                        {
                            _653 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _653.xyz, 0.0f);
                        }
                        else
                        {
                            _653.x = 0.0f;
                            _653.y = 0.0f;
                            _653.z = 0.0f;
                            _653.w = 0.0f;
                        }
                        _1915.x = _1420.w;
                        _1915.y = _1767.w;
                        _1915.z = _1512.w;
                        _1623 = (_1420.xyz * _1412.zzz) + _1623;
                        _1635 = (_1915.xyz * _1412.zzz) + _1635;
                        _1641 = (_1767.xyz * _1412.zzz) + _1641;
                        float3 _1953 = (_1512.xyz * _1412.zzz) + _1647.xyz;
                        _1647 = float4(_1953.x, _1953.y, _1953.z, _1647.w);
                        _1282 = (_653 * _1412.zzzz) + _1282;
                    }
                }
                else
                {
                    _1623 = _262.yzw;
                    _1635.x = _262.x;
                    _1635.y = _1254.w;
                    _1635.z = _1209.w;
                    _1641 = _1254.xyz;
                    _1647 = float4(_1209.xyz.x, _1209.xyz.y, _1209.xyz.z, _1647.w);
                }
            }
            else
            {
                _425 = int(_EntryCount_X_XY_LeakReduction.z) == 1;
                if (_425)
                {
                    float3 _1993 = (_272 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    _653 = float4(_1993.x, _1993.y, _1993.z, _653.w);
                    uint3 _1999 = uint3(int3(_653.xyz));
                    _728 = uint4(_1999.x, _1999.y, _1999.z, _728.w);
                    _728.w = 0u;
                    _459 = _APVResValidity.Load(int4(int3(_728.xyz), int(_728.w))).x;
                    _905 = uint(_Offset_LayerCount.w);
                    _1031 = int(_905) == 1;
                    _923 = _459 * 255.0f;
                    _2020 = uint(_923);
                    _2023 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                    _2023 = int(uint(_2023) | _ProbeVolumeLayerMask.z);
                    _2023 = int(uint(_2023) | _ProbeVolumeLayerMask.w);
                    _2023 = int(uint(_2023) & asuint(unity_RenderingLayer.x));
                    float _2052;
                    if (_2023 != 0)
                    {
                        _2052 = unity_RenderingLayer.x;
                    }
                    else
                    {
                        _2052 = asfloat(-1);
                    }
                    _2049 = _2052;
                    _1091 = int4(asuint(_2049.xxxx) & _ProbeVolumeLayerMask);
                    _2049 = (_1091.x != 0) ? _459 : 0.0f;
                    uint3 _2075 = asuint(_459.xxx) >> uint3(8u, 16u, 24u);
                    _720 = uint4(_2075.x, _2075.y, _2075.z, _720.w);
                    _459 = asfloat(asuint(_2049) | _720.x);
                    _459 = (_1091.y != 0) ? _459 : _2049;
                    _2049 = asfloat(_720.y | asuint(_459));
                    _459 = (_1091.z != 0) ? _2049 : _459;
                    _2049 = asfloat(_720.z | asuint(_459));
                    _459 = (_1091.w != 0) ? _2049 : _459;
                    _705 = asuint(_459) & 255u;
                    _705 = _1031 ? _2020 : _705;
                    _1031 = int(_705) != 255;
                    if (_1031)
                    {
                        float3 _2129 = frac(_653.xyz);
                        _653 = float4(_2129.x, _2129.y, _2129.z, _653.w);
                        float3 _2136 = (-_653.xyz) + 1.0f.xxx;
                        _1209 = float4(_2136.x, _2136.y, _2136.z, _1209.w);
                        _1557 = _1209.y * _1209.x;
                        _923 = _1209.z * _1557;
                        _728 = _705.xxxx & uint4(1u, 2u, 4u, 8u);
                        _2152 = float(int(_728.x));
                        _1254 = _653.xxyy * _1209.yyxx;
                        _1915 = _1209.zzzz * _1254.yyww;
                        uint3 _2170 = min(_728.yzw, uint3(1u, 1u, 1u));
                        _720 = uint4(_2170.x, _2170.y, _720.z, _2170.z);
                        _2173 = float3(int3(_720.xyw));
                        _262 = _1915 * _2173.xxyy;
                        _923 = (_923 * _2152) + _262.y;
                        _923 = (_1915.w * _2173.y) + _923;
                        _2049 = _653.y * _653.x;
                        _1209.x = _1209.z * _2049;
                        _2205 = _2173.z * _1209.x;
                        _923 = (_1209.x * _2173.z) + _923;
                        _1557 = _653.z * _1557;
                        _2222 = _705.xxxx & uint4(16u, 32u, 64u, 128u);
                        _2222 = min(_2222, uint4(1u, 1u, 1u, 1u));
                        _2230 = float4(int4(_2222));
                        _459 = _1557 * _2230.x;
                        _1557 = (_1557 * _2230.x) + _923;
                        _1254 = _653.zzzz * _1254;
                        _1420 = _2230.yyzz * _1254;
                        _1557 = (_1254.y * _2230.y) + _1557;
                        _1557 = (_1254.w * _2230.z) + _1557;
                        _923 = _653.z * _2049;
                        _2049 = _2230.w * _923;
                        _1557 = (_923 * _2230.w) + _1557;
                        _1557 = max(_1557, 9.9999997473787516355514526367188e-05f);
                        _1557 = 1.0f / _1557;
                        _262 *= _1557.xxxx;
                        float3 _2295 = (_262.xyy * float3(1.0f, 0.0f, 0.0f)) + (-_653.xyz);
                        _653 = float4(_2295.x, _2295.y, _2295.z, _653.w);
                        float3 _2304 = (_262.zwz * float3(0.0f, 1.0f, 0.0f)) + _653.xyz;
                        _653 = float4(_2304.x, _2304.y, _2304.z, _653.w);
                        _923 = _1557 * _2205;
                        float3 _2316 = (_923.xxx * float3(1.0f, 1.0f, 0.0f)) + _653.xyz;
                        _653 = float4(_2316.x, _2316.y, _2316.z, _653.w);
                        _459 *= _1557;
                        float3 _2328 = (_459.xxx * float3(0.0f, 0.0f, 1.0f)) + _653.xyz;
                        _653 = float4(_2328.x, _2328.y, _2328.z, _653.w);
                        _262 = _1557.xxxx * _1420;
                        float3 _2341 = (_262.xyx * float3(1.0f, 0.0f, 1.0f)) + _653.xyz;
                        _653 = float4(_2341.x, _2341.y, _2341.z, _653.w);
                        float3 _2350 = (_262.zww * float3(0.0f, 1.0f, 1.0f)) + _653.xyz;
                        _653 = float4(_2350.x, _2350.y, _2350.z, _653.w);
                        float3 _2360 = (_2049.xxx * _1557.xxx) + _653.xyz;
                        _653 = float4(_2360.x, _2360.y, _2360.z, _653.w);
                        _272 = (_653.xyz * _RcpPoolDim_XY.xyz) + _272;
                    }
                }
                _262 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _272, 0.0f);
                _1254 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _272, 0.0f);
                _653 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _272, 0.0f);
                _2386 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                if (_2386.x)
                {
                    _1282 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _272, 0.0f);
                }
                else
                {
                    _1282.x = 0.0f;
                    _1282.y = 0.0f;
                    _1282.z = 0.0f;
                    _1282.w = 0.0f;
                }
                if (_2386.y)
                {
                    _272 = (_272 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _2419 = uint3(int3(_272));
                    _2416 = uint4(_2419.x, _2419.y, _2419.z, _2416.w);
                    _2416.w = 0u;
                    _459 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_2416.xyz), int(_2416.w))).x;
                    _459 *= 255.0f;
                    _705 = uint(_459);
                    _2436 = int(_705) == 255;
                    _2440 = float3(asfloat(_SkyPrecomputedDirections.Load(_705 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_705 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_705 * 12 + 8)));
                    float3 _2455;
                    if (_2436)
                    {
                        _2455 = 0.0f.xxx;
                    }
                    else
                    {
                        _2455 = _2440;
                    }
                    _280 = float4(_2455.x, _2455.y, _2455.z, _280.w);
                }
                else
                {
                    _280.x = 0.0f;
                    _280.y = 0.0f;
                    _280.z = 0.0f;
                }
                _1623 = _262.xyz;
                _1635.x = _262.w;
                _1635.y = _1254.w;
                _1635.z = _653.w;
                _1641 = _1254.xyz;
                _1647 = float4(_653.xyz.x, _653.xyz.y, _653.xyz.z, _1647.w);
            }
        }
        else
        {
            _1623.x = 0.0f;
            _1623.y = 0.0f;
            _1623.z = 0.0f;
            _1635.x = 0.0f;
            _1635.y = 0.0f;
            _1635.z = 0.0f;
            _1641.x = 0.0f;
            _1641.y = 0.0f;
            _1641.z = 0.0f;
            _1647.x = 0.0f;
            _1647.y = 0.0f;
            _1647.z = 0.0f;
            _1282.x = 0.0f;
            _1282.y = 0.0f;
            _1282.z = 0.0f;
            _1282.w = 0.0f;
            _280.x = 0.0f;
            _280.y = 0.0f;
            _280.z = 0.0f;
        }
        _425 = _852 != (-1);
        if (_425)
        {
            _2173 = _1635 + (-0.5f).xxx;
            float3 _2514 = _1623 * 4.0f.xxx;
            _2511 = float4(_2514.x, _2514.y, _2514.z, _2511.w);
            _2173 *= _2511.xxx;
            _2521 = _1641 + (-0.5f).xxx;
            float3 _2527 = _2511.yyy * _2521;
            _2511 = float4(_2527.x, _2527.y, _2511.z, _2527.z);
            _2521 = _1647.xyz + (-0.5f).xxx;
            _2521 = _2511.zzz * _2521;
            float3 _2539;
            if (_417 != 0)
            {
                _2539 = _2173;
            }
            else
            {
                _2539 = _1635;
            }
            _1635 = _2539;
            float3 _2548;
            if (_417 != 0)
            {
                _2548 = _2511.xyw;
            }
            else
            {
                _2548 = _1641;
            }
            _1641 = _2548;
            float3 _2558;
            if (_417 != 0)
            {
                _2558 = _2521;
            }
            else
            {
                _2558 = _1647.xyz;
            }
            _1647 = float4(_2558.x, _2558.y, _2558.z, _1647.w);
            _1635.x = dot(_1635, _218.xyz);
            _1635.y = dot(_1641, _218.xyz);
            _1635.z = dot(_1647.xyz, _218.xyz);
            _272 = _1623 + _1635;
            float3 _2591 = _218.xyz * 0.48860251903533935546875f.xxx;
            _262 = float4(_262.x, _2591.x, _2591.y, _2591.z);
            _262.x = 0.2820948064327239990234375f;
            _459 = dot(_262, _1282);
            _459 *= _FrameIndex_Weights.z;
            bool2 _2607 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zzww.x, 0.0f.xxxx.y < _FrameIndex_Weights.zzww.y, 0.0f.xxxx.z < _FrameIndex_Weights.zzww.z, 0.0f.xxxx.w < _FrameIndex_Weights.zzww.w).xz;
            _553 = bool3(_2607.x, _553.y, _2607.y);
            _1557 = dot(_280.xyz, _280.xyz);
            _2615 = _1557 < 0.20000000298023223876953125f;
            _1557 = rsqrt(_1557);
            _262 = _1557.xxxx * _280.xyzz;
            float4 _2627;
            if (_2615)
            {
                _2627 = _218.xyzz;
            }
            else
            {
                _2627 = _262;
            }
            _262 = _2627;
            float4 _2637;
            if (_553.z)
            {
                _2637 = _262;
            }
            else
            {
                _2637 = _218.xyzz;
            }
            _262 = _2637;
            _280 = float4(_262.xyw.x, _262.xyw.y, _262.xyw.z, _280.w);
            _280.w = 1.0f;
            _1623.x = dot(unity_SHAr, _280);
            _1623.y = dot(unity_SHAg, _280);
            _1623.z = dot(unity_SHAb, _280);
            _307 = _262.ywzx * _262;
            _1635.x = dot(unity_SHBr, _307);
            _1635.y = dot(unity_SHBg, _307);
            _1635.z = dot(unity_SHBb, _307);
            _2152 = _280.y * _280.y;
            _2152 = (_280.x * _280.x) + (-_2152);
            _1635 = (unity_SHC.xyz * _2152.xxx) + _1635;
            _1623 += _1635;
            float3 _2717 = (_459.xxx * _1623) + _272;
            _280 = float4(_2717.x, _2717.y, _2717.z, _280.w);
            float3 _2722;
            if (_553.x)
            {
                _2722 = _280.xyz;
            }
            else
            {
                _2722 = _272;
            }
            _272 = _2722;
            _272 *= _FrameIndex_Weights.yyy;
        }
        else
        {
            _218.w = 1.0f;
            _1623.x = dot(unity_SHAr, _218);
            _1623.y = dot(unity_SHAg, _218);
            _1623.z = dot(unity_SHAb, _218);
            _307 = _218.yzzx * _218.xyzz;
            _1635.x = dot(unity_SHBr, _307);
            _1635.y = dot(unity_SHBg, _307);
            _1635.z = dot(unity_SHBb, _307);
            _2152 = _218.y * _218.y;
            _2152 = (_218.x * _218.x) + (-_2152);
            _1635 = (unity_SHC.xyz * _2152.xxx) + _1635;
            _2793 = _1623 + _1635;
            _272 = _2793;
        }
        _1623 = _272;
    }
    else
    {
        _218.w = 1.0f;
        _1635.x = dot(unity_SHAr, _218);
        _1635.y = dot(unity_SHAg, _218);
        _1635.z = dot(unity_SHAb, _218);
        _307 = _218.yzzx * _218.xyzz;
        _1641.x = dot(unity_SHBr, _307);
        _1641.y = dot(unity_SHBg, _307);
        _1641.z = dot(unity_SHBb, _307);
        _2152 = _218.y * _218.y;
        _2152 = (_218.x * _218.x) + (-_2152);
        _1641 = (unity_SHC.xyz * _2152.xxx) + _1641;
        _1623 = _1635 + _1641;
    }
 _1623=RecoveredIrradiance(vs_TEXCOORD1,_218,_1623);

    _2793 = lerp(_MaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightMaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).yzw;
    _2870 = lerp(_ShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _2881 = (_74.w * _BaseColor.w) + (-_Cutoff);
    _459 = (-_DitherAlpha) + 1.0f;
    _2881 = min(_2881, _459);
    _2900 = _2881 < 0.0f;
    if ((int(_2900) * (-1)) != 0)
    {
        discard;
    }
    _2910 = int(_VirtualLightIndex);
    float3 _2918 = 1.0f.xxx + (-_VirtualLightColor[_2910]);
    _653 = float4(_2918.x, _2918.y, _2918.z, _653.w);
    float3 _2930 = (_ToggleIgnoreLightColor.xxx * _653.xyz) + _VirtualLightColor[_2910];
    _653 = float4(_2930.x, _2930.y, _2930.z, _653.w);
    _459 = dot(_218.xyz, _VirtualLightDir[_2910]);
    _485.x = dot(_218.xyz, _239);
    _485.x = clamp(_485.x, 0.0f, 1.0f);
    _2152 = ((-_Metallic) * 0.959999978542327880859375f) + 0.959999978542327880859375f;
    _1635.x = (-_2152) + _Smoothness;
    _2962 = _116 * _2152.xxx;
    _1641 = _116 + (-0.039999999105930328369140625f).xxx;
    _1641 = (float3(float3(_Metallic, _Metallic, _Metallic)) * _1641) + 0.039999999105930328369140625f.xxx;
    _2987 = (-_Smoothness) + 1.0f;
    _1647.x = _2987 * _2987;
    _1647.x = max(_1647.x, 0.0078125f);
    _3001 = _1647.x * _1647.x;
    _1635.x += 1.0f;
    _1635.x = clamp(_1635.x, 0.0f, 1.0f);
    _3015 = (_1647.x * 4.0f) + 2.0f;
    float2 _3026 = (_1647.xx * _1647.xx) + float2(-1.0f, 1.0f);
    _1647 = float4(_3026.x, _1647.y, _1647.z, _3026.y);
    _3029 = uint(_FPParams0.w);
    _905 = min(_3029, 32u);
    _2173.x = 0.0f;
    _2173.y = 0.0f;
    _2173.z = 0.0f;
    for (uint _3038 = 0u; _3038 < _905; _3038++)
    {
        float3 _3069 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[int(_3038)].www) + _AdditionalLightsPosition[int(_3038)].xyz;
        _1209 = float4(_3069.x, _3069.y, _3069.z, _1209.w);
        _2049 = dot(_1209.xyz, _1209.xyz);
        _2049 = max(_2049, 6.103515625e-05f);
        _3079 = rsqrt(_2049);
        float3 _3086 = _3079.xxx * _1209.xyz;
        _1282 = float4(_3086.x, _3086.y, _3086.z, _1282.w);
        _3089 = 1.0f / _2049;
        _2049 *= _AdditionalLightsAttenuation[int(_3038)].x;
        _3098 = ((-_2049) * _2049) + 1.0f;
        _3098 = max(_3098, 0.0f);
        _3098 *= _3098;
        _2049 = _3089 * _3098;
        _3098 = dot(_AdditionalLightsSpotDir[int(_3038)].xyz, _1282.xyz);
        _3098 = (_3098 * _AdditionalLightsAttenuation[int(_3038)].z) + _AdditionalLightsAttenuation[int(_3038)].w;
        _3098 = clamp(_3098, 0.0f, 1.0f);
        _3098 *= _3098;
        _2049 *= _3098;
        _3098 = dot(_218.xyz, _1282.xyz);
        _3098 = clamp(_3098, 0.0f, 1.0f);
        _3098 = _2049 * _3098;
        float3 _3156 = _3098.xxx * _AdditionalLightsColor[int(_3038)].xyz;
        _2511 = float4(_3156.x, _3156.y, _3156.z, _2511.w);
        float3 _3165 = (_1209.xyz * _3079.xxx) + _239;
        _1209 = float4(_3165.x, _3165.y, _3165.z, _1209.w);
        _2049 = dot(_1209.xyz, _1209.xyz);
        _2049 = max(_2049, 1.1754943508222875079687365372222e-38f);
        _2049 = rsqrt(_2049);
        float3 _3181 = _2049.xxx * _1209.xyz;
        _1209 = float4(_3181.x, _3181.y, _3181.z, _1209.w);
        _2049 = dot(_218.xyz, _1209.xyz);
        _2049 = clamp(_2049, 0.0f, 1.0f);
        _1209.x = dot(_1282.xyz, _1209.xyz);
        _1209.x = clamp(_1209.x, 0.0f, 1.0f);
        _2049 *= _2049;
        _2049 = (_2049 * _1647.x) + 1.000010013580322265625f;
        _3098 = _1209.x * _1209.x;
        _2049 *= _2049;
        _1209.x = max(_3098, 0.100000001490116119384765625f);
        _2049 *= _1209.x;
        _2049 = _3015 * _2049;
        _2049 = _3001 / _2049;
        _3098 = _2049 + (-6.103515625e-05f);
        _3098 = max(_3098, 0.0f);
        _3098 = min(_3098, 1000.0f);
        _3098 += (-_AdditionalLightThreshold);
        _3098 *= _AdditionalLightSharpness;
        _3098 = clamp(_3098, 0.0f, 1.0f);
        _2521 = _1641 * _3098.xxx;
        _2521 = (_2521 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _2962;
        _2173 = (_2521 * _2511.xyz) + _2173;
    }
    float2 _3285 = _255.xz * _FPParams1.xy;
    _255 = float3(_3285.x, _255.y, _3285.y);
    uint2 _3291 = uint2(_255.xz);
    _3288 = uint3(_3291.x, _3288.y, _3291.y);
    uint2 _3297 = uint2(_FPParams1.zw);
    _720 = uint4(_3297.x, _3297.y, _720.z, _720.w);
    _410 = (int(_3288.z) * int(_720.x)) + int(_3288.x);
    _410 = int(_720.y) * _410;
    float3 _3320 = vs_TEXCOORD1 + (-_WorldSpaceCameraPos);
    _1209 = float4(_3320.x, _1209.y, _3320.y, _3320.z);
    _167.x = dot(-_167, _1209.xzw);
    _3329 = log2(_167.x);
    float _3335;
    if (_152)
    {
        _3335 = _3329;
    }
    else
    {
        _3335 = _167.x;
    }
    _3333.x = _3335;
    _3333.x = (_3333.x * _FPParams0.x) + _FPParams0.y;
    _3353 = uint(_3333.x);
    _3357 = uint(_FPParams2.x);
    _3357 += 4294967295u;
    _3363 = int(_720.y) + 2;
    _3353 = min(_3353, _3357);
    _3357 = uint(_3363) * _3353;
    _3375 = (int(_3353) * _3363) + 2;
    _3381 = _3357 >> 2u;
    int _3387 = int(_3357);
    int _3388 = 0;
    int _3389 = 1;
    int _3393 = int(_3357);
    int _3394 = 1;
    int _3395 = 1;
    int2 _3397 = int2(_20(_3387, _3388, _3389), _20(_3393, _3394, _3395));
    _3384 = int3(_3397.x, _3384.y, _3397.y);
    int2 _3416 = int2(uint2(_3384.xx) & asuint(urp_ZBins[int(_3381)].wy));
    _3400 = int3(_3416.x, _3416.y, _3400.z);
    _3420 = ~_3384.xz;
    int2 _3434 = int2(uint2(_3420.xx) & asuint(urp_ZBins[int(_3381)].zx));
    _3384 = int3(_3434.x, _3434.y, _3384.z);
    int2 _3444 = int2(uint2(_3384.xy) | uint2(_3400.xy));
    _3384 = int3(_3444.x, _3444.y, _3384.z);
    _3384.x = int(uint(_3384.z) & uint(_3384.x));
    _3363 = int(uint(_3420.y) & uint(_3384.y));
    _3357 = uint(_3363) | uint(_3384.x);
    _2511 = float4(_2173.x, _2173.y, _2173.z, _2511.w);
    _1091.x = _410;
    _1091.y = _3375;
    _3477 = 0;
    _3478 = _3357;
    while (true)
    {
        _3381 = _3478 >> 16u;
        _3488 = _3477;
        _3490 = _3478;
        while (true)
        {
            _1031 = _3488 == 0;
            _2020 = _3490 & 65535u;
            _2615 = _3381 >= _2020;
            _1031 = _1031 && _2615;
            if (!_1031)
            {
                break;
            }
            uint _3513 = _3490;
            int _3515 = 5;
            int _3516 = 11;
            _905 = _14(_3513, _3515, _3516);
            _3518 = uint4(_1091.xxyy) + _905.xxxx;
            _3526 = _3518.yw >> uint2(2u, 2u);
            int _3535 = int(_3518.x);
            int _3536 = 0;
            int _3537 = 1;
            int _3542 = int(_3518.y);
            int _3543 = 1;
            int _3544 = 1;
            int _3549 = int(_3518.z);
            int _3550 = 0;
            int _3551 = 1;
            int _3556 = int(_3518.w);
            int _3557 = 1;
            int _3558 = 1;
            _3531 = int4(_20(_3535, _3536, _3537), _20(_3542, _3543, _3544), _20(_3549, _3550, _3551), _20(_3556, _3557, _3558));
            _3420 = int2(uint2(_3531.xx) & asuint(urp_Tiles[int(_3526.x)].wy));
            _3577 = ~_3531;
            int2 _3591 = int2(uint2(_3577.xx) & asuint(urp_Tiles[int(_3526.x)].zx));
            _1415 = int4(_3591.x, _3591.y, _1415.z, _1415.w);
            int2 _3600 = int2(uint2(_3420) | uint2(_1415.xy));
            _3400 = int3(_3600.x, _3400.y, _3600.y);
            _3603 = int(uint(_3531.y) & uint(_3400.x));
            _2023 = int(uint(_3577.y) & uint(_3400.z));
            _3603 = int(uint(_3603) | uint(_2023));
            int2 _3637 = int2(uint2(_3531.zz) & asuint(urp_ZBins[int(_3526.y)].wy));
            _3400 = int3(_3637.x, _3400.y, _3637.y);
            int2 _3652 = int2(uint2(_3577.zz) & asuint(urp_ZBins[int(_3526.y)].zx));
            _3640 = int3(_3652.x, _3640.y, _3652.y);
            int2 _3662 = int2(uint2(_3640.xz) | uint2(_3400.xz));
            _3400 = int3(_3662.x, _3662.y, _3400.z);
            _2023 = int(uint(_3531.w) & uint(_3400.x));
            _3673 = int(uint(_3577.w) & uint(_3400.y));
            _2023 = int(uint(_2023) | uint(_3673));
            _3603 = int(uint(_3603) & uint(_2023));
            _2023 = (-1) << (int(_3490) & 31);
            _3603 = int(uint(_3603) & uint(_2023));
            _3705 = int(_905) << 5;
            _905 = _3381 + (-uint(_3705));
            _905 = min(_905, 31u);
            _905 = (-_905) + 31u;
            _905 = 4294967295u >> (_905 & 31u);
            _3488 = int(_905 & uint(_3603));
            _3705 = int(_3490) + 32;
            _3490 = uint(_3705) & 4294967264u;
        }
        _3478 = _3490;
        if (_3488 == 0)
        {
            break;
        }
        _3363 = 0 - _3488;
        _3381 = uint(_3363) & uint(_3488);
        _3329 = float(_3381);
        _3381 = asuint(_3329) >> 23u;
        _3363 = int(_3381) + (-127);
        _3705 = 1 << (_3363 & 31);
        _3477 = int(uint(_3488) ^ uint(_3705));
        _3705 = int(_3478) + (-32);
        _3705 = int(uint(_3705) & 65504u);
        _3363 += _3705;
        _3363 = int(_3029) + _3363;
        float3 _3794 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[_3363].www) + _AdditionalLightsPosition[_3363].xyz;
        _1282 = float4(_3794.x, _3794.y, _3794.z, _1282.w);
        _1557 = dot(_1282.xyz, _1282.xyz);
        _1557 = max(_1557, 6.103515625e-05f);
        _923 = rsqrt(_1557);
        float3 _3810 = _923.xxx * _1282.xyz;
        _1420 = float4(_3810.x, _3810.y, _3810.z, _1420.w);
        _2049 = 1.0f / _1557;
        _1557 *= _AdditionalLightsAttenuation[_3363].x;
        _3098 = ((-_1557) * _1557) + 1.0f;
        _3098 = max(_3098, 0.0f);
        _3098 *= _3098;
        _1557 = _2049 * _3098;
        _3098 = dot(_AdditionalLightsSpotDir[_3363].xyz, _1420.xyz);
        _3098 = (_3098 * _AdditionalLightsAttenuation[_3363].z) + _AdditionalLightsAttenuation[_3363].w;
        _3098 = clamp(_3098, 0.0f, 1.0f);
        _3098 *= _3098;
        _1557 *= _3098;
        _3098 = dot(_218.xyz, _1420.xyz);
        _3098 = clamp(_3098, 0.0f, 1.0f);
        _3098 = _1557 * _3098;
        _2521 = _3098.xxx * _AdditionalLightsColor[_3363].xyz;
        float3 _3880 = (_1282.xyz * _923.xxx) + _239;
        _1282 = float4(_3880.x, _3880.y, _3880.z, _1282.w);
        _3329 = dot(_1282.xyz, _1282.xyz);
        _3329 = max(_3329, 1.1754943508222875079687365372222e-38f);
        _3329 = rsqrt(_3329);
        float3 _3896 = _3329.xxx * _1282.xyz;
        _1282 = float4(_3896.x, _3896.y, _3896.z, _1282.w);
        _3329 = dot(_218.xyz, _1282.xyz);
        _3329 = clamp(_3329, 0.0f, 1.0f);
        _1557 = dot(_1420.xyz, _1282.xyz);
        _1557 = clamp(_1557, 0.0f, 1.0f);
        _3329 *= _3329;
        _3329 = (_3329 * _1647.x) + 1.000010013580322265625f;
        _3098 = _1557 * _1557;
        _3329 *= _3329;
        _1557 = max(_3098, 0.100000001490116119384765625f);
        _3329 *= _1557;
        _3329 = _3015 * _3329;
        _3329 = _3001 / _3329;
        _3098 = _3329 + (-6.103515625e-05f);
        _3098 = max(_3098, 0.0f);
        _3098 = min(_3098, 1000.0f);
        _3098 += (-_AdditionalLightThreshold);
        _3098 *= _AdditionalLightSharpness;
        _3098 = clamp(_3098, 0.0f, 1.0f);
        _3955 = _1641 * _3098.xxx;
        _3955 = (_3955 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _2962;
        float3 _3980 = (_3955 * _2521) + _2511.xyz;
        _2511 = float4(_3980.x, _3980.y, _3980.z, _2511.w);
    }
    float3 _3983 = float3(_157.xy, _157.z);
    _3991 = RecoveredShadow(_3983.xy,_3983.z);
    _2173.x = (-_MainLightShadowParams.x) + 1.0f;
    _2173.x = (_3991 * _MainLightShadowParams.x) + _2173.x;
    _152 = 0.0f >= _157.z;
    _4019 = _157.z >= 1.0f;
    _152 = _4019 || _152;
    float _4027;
    if (_152)
    {
        _4027 = 1.0f;
    }
    else
    {
        _4027 = _2173.x;
    }
    _2173.x = _4027;
    _3333.x = dot(_1209.xzw, _1209.xzw);
    _3333.x = (_3333.x * _MainLightShadowParams.z) + _MainLightShadowParams.w;
    _3333.x = clamp(_3333.x, 0.0f, 1.0f);
    _4054 = (-_2173.x) + 1.0f;
    _2173.x = (_3333.x * _4054) + _2173.x;
    _3333.x = (_485.x * 0.769999980926513671875f) + _459;
    _4054 = (_2793.x * 1.545454502105712890625f) + (-0.515151500701904296875f);
    _4080 = _4054 * _4054;
    _3098 = _4054 * _4080;
    _4087 = min(abs(_4054), 1.0f);
    _4054 = ((-_4080) * _4054) + _4054;
    _4054 = (_4087 * _4054) + _3098;
    _4080 = _3333.x + (-_ShadeThreshold);
    _4080 = min(_4080, 1.0f);
    _4054 = (-_4054) + _4080;
    _4054 *= _ShadeSharpness;
    _4054 = clamp(_4054, 0.0f, 1.0f);
    _3333.x = _2173.x + (-1.0f);
    _3333.x = (_2793.z * _3333.x) + 1.0f;
    _3333.x = (-_2173.x) + _3333.x;
    _3333.x = (_ToggleReceiveShadowGMask * _3333.x) + _2173.x;
    _157.x = _3333.x * _4054;
    _4152 = _459 * _2173.x;
    _167 = _4152.xxx * _653.xyz;
    _4152 = _459 + (-1.0f);
    _4152 = (_DirectionalFresnel * _4152) + 1.0f;
    _2173.x = dot(-_239, _218.xyz);
    _2173.x += _2173.x;
    _2173 = (_218.xyz * (-_2173.xxx)) + (-_239);
    _3098 = (-_FresnelSmooth) + _FresnelThreshold;
    _4087 = _FresnelSmooth + _FresnelThreshold;
    _2521.x = dot(_218.xyz, _239);
    _2521.x = clamp(_2521.x, 0.0f, 1.0f);
    _4213 = (-_2521.x) + 1.0f;
    _2521.x = (-_3098) + _4213;
    _3098 = (-_3098) + _4087;
    _3098 = _2521.x / _3098;
    _3098 = clamp(_3098, 0.0f, 1.0f);
    _255 = max(float3(_FresnelIntensity, _ReflProbeIntensity, _MetalReflProbeIntensity), 0.0f.xxx);
    _4213 = _255.x * _3098;
    _4152 *= _4213;
    _3098 = ((-_2987) * 0.699999988079071044921875f) + 1.7000000476837158203125f;
    _2987 *= _3098;
    _2987 *= 6.0f;
    _307 = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, _2173, _2987);
    _2987 = _307.w + (-1.0f);
    _2987 = (unity_SpecCube0_HDR.w * _2987) + 1.0f;
    _2987 = max(_2987, 0.0f);
    _2987 = log2(_2987);
    _2987 *= unity_SpecCube0_HDR.y;
    _2987 = exp2(_2987);
    _2987 *= unity_SpecCube0_HDR.x;
    _2173 = _307.xyz * _2987.xxx;
    _4213 = (-_255.y) + _255.z;
    _4213 = (_Metallic * _4213) + _255.y;
    _255 = _4213.xxx * _2173;
    _2987 = 1.0f / _1647.w;
    _255 *= _2987.xxx;
    _2173 = _167 * _1641;
    _2521 = ((-_1641) * _167) + _1635.xxx;
    _2173 = (_4152.xxx * _2521) + _2173;
    _167 = _255 * _2173;
    _167 = (_1623 * _2962) + _167;
    _4349 = 0.0f < _CustomShadow;
    if (_4349)
    {
        _1623 = (-_167) + float3(_CustomShadowColor.x, _CustomShadowColor.y, _CustomShadowColor.z);
        _1623 = (_CustomShadowBlendWeight.xxx * _1623) + _167;
        _1635 = _167 + (-_1623);
        _1623 = (_3333.xxx * _1635) + _1623;
    }
    else
    {
        _1623 = _167;
    }
    _1635 = _2870 * _ShadeColor;
    _3333.x = (_2152 * 0.75f) + 0.25f;
    _2173 = _3333.xxx * _1635;
    float4 _4405 = _ToggleSpecular.xxxx;
    _4349 = any(bool4(0.0f.xxxx.x != _4405.x, 0.0f.xxxx.y != _4405.y, 0.0f.xxxx.z != _4405.z, 0.0f.xxxx.w != _4405.w));
    if (_4349)
    {
        _4411 = _SpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
        _2521 = _4411.zzw + _4411.xyy;
        _2521 = (_SpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _2521;
        _255 = _2521.yyy * unity_ObjectToWorld[1].xyz;
        _255 = (unity_ObjectToWorld[0].xyz * _2521.xxx) + _255;
        _255 = (unity_ObjectToWorld[2].xyz * _2521.zzz) + _255;
        _2521 = _255 + _VirtualLightDir[_2910];
        _4457 = dot(_2521, _2521);
        _4457 = max(_4457, 6.103515625e-05f);
        _4457 = rsqrt(_4457);
        _3955 = _4457.xxx * _2521;
        _255 = (_2521 * _4457.xxx) + _239;
        _4152 = dot(_255, _255);
        _4152 = max(_4152, 1.1754943508222875079687365372222e-38f);
        _4152 = rsqrt(_4152);
        _255 = _4152.xxx * _255;
        _4152 = dot(_218.xyz, _255);
        _4152 = clamp(_4152, 0.0f, 1.0f);
        _4152 = log2(_4152);
        _4152 *= _SpecExp;
        _4152 = exp2(_4152);
        _4213 = dot(_3955, _255);
        _4213 = clamp(_4213, 0.0f, 1.0f);
        _4152 *= _4152;
        _4152 = (_4152 * _1647.x) + 1.000010013580322265625f;
        _4457 = _4213 * _4213;
        _4152 *= _4152;
        _4213 = max(_4457, 0.100000001490116119384765625f);
        _4152 = _4213 * _4152;
        _4152 = _3015 * _4152;
        _4152 = _3001 / _4152;
        _4457 = _4152 + (-6.103515625e-05f);
        _4457 = max(_4457, 0.0f);
        _4457 = min(_4457, 100.0f);
        _4457 += (-_SpecThreshold);
        _4457 *= _SpecSharpness;
        _2521 = _4457.xxx * _1641;
        _2521 *= float3(float3(_SpecStrength, _SpecStrength, _SpecStrength));
        _2521 *= float3(_SpecTintColor.x, _SpecTintColor.y, _SpecTintColor.z);
    }
    else
    {
        _255 = (_194 * _225.xxx) + _VirtualLightDir[_2910];
        _4152 = dot(_255, _255);
        _4152 = max(_4152, 1.1754943508222875079687365372222e-38f);
        _4152 = rsqrt(_4152);
        _255 = _4152.xxx * _255;
        _4152 = dot(_218.xyz, _255);
        _4152 = clamp(_4152, 0.0f, 1.0f);
        _2881 = dot(_VirtualLightDir[_2910], _255);
        _2881 = clamp(_2881, 0.0f, 1.0f);
        _4152 *= _4152;
        _4152 = (_4152 * _1647.x) + 1.000010013580322265625f;
        _194.x = _2881 * _2881;
        _2881 = _4152 * _4152;
        _4152 = max(_194.x, 0.100000001490116119384765625f);
        _2881 *= _4152;
        _2881 = _3015 * _2881;
        _2881 = _3001 / _2881;
        _194.x = _2881 + (-6.103515625e-05f);
        _194.x = max(_194.x, 0.0f);
        _194.x = min(_194.x, 1000.0f);
        _2521 = _194.xxx * _1641;
    }
    _194 = (_116 * _2152.xxx) + _2521;
    _194 = ((-_1635) * _3333.xxx) + _194;
    _194 = (_157.xxx * _194) + _2173;
    _4668 = 0.0f < _ToggleInvSpecular;
    if (_4668)
    {
        _74 = _InvSpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
        _1635 = _74.zzw + _74.xyy;
        _1635 = (_InvSpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _1635;
        _3333 = _1635.yyy * unity_ObjectToWorld[1].xyz;
        _3333 = (unity_ObjectToWorld[0].xyz * _1635.xxx) + _3333;
        _3333 = (unity_ObjectToWorld[2].xyz * _1635.zzz) + _3333;
        _4213 = dot(_3333, _3333);
        _4213 = max(_4213, 1.1754943508222875079687365372222e-38f);
        _4213 = rsqrt(_4213);
        _225 = (_3333 * _4213.xxx) + _239;
        _3333.x = dot(_218.xyz, _225);
        _3333.x = (-_3333.x) + 1.0f;
        _3333.x = clamp(_3333.x, 0.0f, 1.0f);
        _225.x = log2(_3333.x);
        _225.x *= _InvSpecExp;
        _225.x = exp2(_225.x);
        _225.x = (_225.x * _2793.y) + (-_InvSpecThreshold);
        _225.x *= _InvSpecSharpness;
        _225.x = clamp(_225.x, 0.0f, 1.0f);
        _225.x *= _InvSpecStrength;
        _225 = _225.xxx * _InvSpecColor;
    }
    else
    {
        _225.x = 0.0f;
        _225.y = 0.0f;
        _225.z = 0.0f;
    }
    _1623 *= float3(float3(_EnvLightStrength, _EnvLightStrength, _EnvLightStrength));
    _194 = (_194 * _653.xyz) + _1623;
    _194 = (_225 * _653.xyz) + _194;
    float3 _4825 = _2511.xyz + _194;
    _4821 = float4(_4825.x, _4825.y, _4825.z, _4821.w);
    _152 = _Surface == 1.0f;
    float _4832;
    if (_152)
    {
        _4832 = _103.x;
    }
    else
    {
        _4832 = 1.0f;
    }
    _4821.w = _4832;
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
    stage_output._4821 = _4821;
    float fog=saturate((distance(stage_input.vs_TEXCOORD1,_WorldSpaceCameraPos)-_RecoveredFogRange.x)/max(.01,_RecoveredFogRange.y-_RecoveredFogRange.x))*_FogEnable;stage_output._4821.rgb=lerp(stage_output._4821.rgb,_RecoveredFogColor.rgb,fog);return stage_output;
}
