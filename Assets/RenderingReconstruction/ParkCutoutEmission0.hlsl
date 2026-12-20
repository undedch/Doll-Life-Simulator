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
static const int _445 = SPIRV_CROSS_CONSTANT_ID_1;
static const uint _446 = (uint(_445) + 0u);
static const uint _448 = (_446 & 2147483648u);
static const int _449 = int(_448 + 0u);
static const int _451 = (-_445);

struct _717
{
    uint _m0[3];
};

struct _895
{
    uint _m0[1];
};

struct _1182
{
    uint _m0[1];
};

struct _1342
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
    float4 _118_m4;
    float4 _118_m5;
    float4 _118_m6;
    float4 _BaseColor;
    float _Saturation;
    float4 _118_m9;
    float4 _EmissionColor;
    float _EmissionStrength;
    float _Cutoff;
    float _Smoothness;
    float _118_m14;
    float _118_m15;
    float _118_m16;
    float _118_m17;
    float _118_m18;
    float _118_m19;
    float _118_m20;
    float _118_m21;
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
    float _118_m44;
    float _DitherAlpha;
    float _118_m46;
    float _118_m47;
    float _DirectionalFresnel;
    float _FresnelThreshold;
    float _FresnelSmooth;
    float _FresnelIntensity;
    float _ReflProbeIntensity;
    float _MetalReflProbeIntensity;
    float _CustomShadow;
    float _CustomShadowBlendWeight;
    float3 _CustomShadowColor;
    float _118_m57;
    float4 _118_m58;
    float4 _118_m59;
    float4 _118_m60;
    float4 _118_m61;



    float4 _MainLightWorldToShadow[20];
    float4 _CascadeShadowSplitSpheres0;
    float4 _CascadeShadowSplitSpheres1;
    float4 _CascadeShadowSplitSpheres2;
    float4 _CascadeShadowSplitSpheres3;
    float4 _CascadeShadowSplitSphereRadii;
    float4 _283_m6;
    float4 _283_m7;
    float4 _MainLightShadowParams;
    float4 _283_m9;
    float4 _283_m10;
    float4 _283_m11;
    float4 _283_m12;
    float4 _283_m13;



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


    float4 _1075_m2;
    float4 _1075_m3;

    float4 _1075_m5;
    float4 _1075_m6[2];
    float4 _1075_m7;

    float4 _1075_m9;
    float4 _1075_m10;
    float4 _1075_m11;
    float4 _1075_m12;
    float4 _1075_m13;
    float4 _1075_m14;
    float4 _1075_m15;
    float4 _1075_m16;
    float4 _1075_m17;
    float4 _1075_m18;
    float4 _1075_m19;







    float4 _1075_m27;
    float4 _1075_m28;
    float4 _1075_m29[4];
    float4 _1075_m30[4];
    float4 _1075_m31;
    float4 _1075_m32;
    float4 _1075_m33;


ByteAddressBuffer _AntiLeakData;
ByteAddressBuffer _SkyPrecomputedDirections;

    float4 _AdditionalLightsPosition[32];
    float4 _AdditionalLightsColor[32];
    float4 _AdditionalLightsAttenuation[32];
    float4 _AdditionalLightsSpotDir[32];
    float4 _3018_m4[32];
    float _3018_m5[32];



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
static float4 _4786;

struct SPIRV_Cross_Input
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD2 : TEXCOORD2;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 _4786 : SV_Target0;
};

static float4 _74;
static float4 _103;
static float4 _113;
static float3 _126;
static float _134;
static float _140;
static float3 _161;
static float3 _172;
static bool _180;
static float4 _185;
static float _197;
static float3 _212;
static float3 _227;
static float4 _252;
static float3 _259;
static float3 _273;
static float4 _291;
static float3 _300;
static float3 _308;
static bool4 _338;
static float4 _344;
static float3 _361;
static uint _398;
static int _403;
static float3 _407;
static int _444;
static int _450;
static int _457;
static bool _465;
static float3 _524;
static bool _589;
static float3 _632;
static bool3 _642;
static float4 _681;
static uint3 _692;
static uint _732;
static uint4 _747;
static uint4 _755;
static uint4 _804;
static int3 _818;
static int _868;
static uint _920;
static float _929;
static bool _1037;
static uint _1044;
static int _1047;
static int4 _1095;
static uint3 _1110;
static float4 _1226;
static float4 _1267;
static bool2 _1282;
static float4 _1293;
static bool _1335;
static float3 _1340;
static uint4 _1377;
static uint3 _1399;
static float3 _1405;
static int4 _1408;
static float4 _1413;
static uint4 _1448;
static uint4 _1455;
static uint4 _1490;
static float4 _1494;
static int3 _1499;
static float4 _1505;
static float _1550;
static int3 _1561;
static float3 _1616;
static float3 _1628;
static float3 _1634;
static float4 _1640;
static bool2 _1652;
static float4 _1737;
static float4 _1748;
static float4 _1760;
static float4 _1908;
static int _2015;
static float _2041;
static float _2144;
static float3 _2165;
static float _2192;
static uint4 _2212;
static float4 _2220;
static bool2 _2377;
static uint4 _2407;
static float4 _2498;
static float3 _2508;
static bool3 _2590;
static float _2598;
static bool _2602;
static float3 _2777;
static float _2854;
static bool _2873;
static int _2883;
static float3 _2929;
static float _2945;
static float _2962;
static float _2976;
static uint _2990;
static float _3049;
static float _3058;
static uint3 _3248;
static float _3289;
static float _3293;
static uint _3310;
static uint _3313;
static int _3319;
static int _3331;
static uint _3337;
static int3 _3340;
static int2 _3357;
static int3 _3374;
static int _3432;
static uint _3433;
static int _3443;
static uint _3445;
static uint4 _3473;
static int4 _3486;
static int2 _3516;
static int4 _3533;
static int2 _3536;
static int _3557;
static int3 _3594;
static int _3627;
static int _3659;
static float3 _3909;
static float _3945;
static float _4004;
static float _4027;
static float _4034;
static float _4066;
static float _4087;
static float4 _4245;
static bool _4296;
static bool _4353;
static float4 _4363;
static float _4409;
static bool _4620;
static bool _4817;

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
    _113 = _74.wxyz * _BaseColor.wxyz;
    _126.x = _Saturation * (-0.00999999977648258209228515625f);
    _134 = (_Saturation * 0.00999999977648258209228515625f) + 1.0f;
    _140 = dot(_113.yzw, float3(0.21267290413379669189453125f, 0.715152204036712646484375f, 0.072175003588199615478515625f));
    _126.x *= _140;
    _126 = (_113.yzw * _134.xxx) + _126.xxx;
    _161 = lerp(_EmissionMap.SampleBias(sampler_EmissionMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightEmissionMap.SampleBias(sampler_EmissionMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _172 = _161 * _EmissionColor.xyz;
    _180 = unity_OrthoParams.w == 0.0f;
    float3 _194 = (-vs_TEXCOORD1) + _WorldSpaceCameraPos;
    _185 = float4(_194.x, _194.y, _194.z, _185.w);
    _197 = dot(_185.xyz, _185.xyz);
    _197 = rsqrt(_197);
    float3 _209 = _197.xxx * _185.xyz;
    _185 = float4(_209.x, _209.y, _209.z, _185.w);
    _212.x = unity_MatrixV[0].z;
    _212.y = unity_MatrixV[1].z;
    _212.z = unity_MatrixV[2].z;
    float3 _230;
    if (_180)
    {
        _230 = _185.xyz;
    }
    else
    {
        _230 = _212;
    }
    _227 = _230;
    _185.x = dot(vs_TEXCOORD2, vs_TEXCOORD2);
    _185.x = max(_185.x, 1.1754943508222875079687365372222e-38f);
    _185.x = rsqrt(_185.x);
    float3 _256 = _185.xxx * vs_TEXCOORD2;
    _252 = float4(_256.x, _256.y, _256.z, _252.w);
    _259.x = dot(_227, _227);
    _259.x = max(_259.x, 6.103515625e-05f);
    _259.x = rsqrt(_259.x);
    _273 = _227 * _259.xxx;
    float3 _288 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres0.xyz);
    _185 = float4(_288.x, _288.y, _288.z, _185.w);
    float3 _297 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres1.xyz);
    _291 = float4(_297.x, _297.y, _297.z, _291.w);
    _300 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres2.xyz);
    _308 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres3.xyz);
    _185.x = dot(_185.xyz, _185.xyz);
    _185.y = dot(_291.xyz, _291.xyz);
    _185.z = dot(_300, _300);
    _185.w = dot(_308, _308);
    _338 = bool4(_185.x < _CascadeShadowSplitSphereRadii.x, _185.y < _CascadeShadowSplitSphereRadii.y, _185.z < _CascadeShadowSplitSphereRadii.z, _185.w < _CascadeShadowSplitSphereRadii.w);
    _344.x = float(_338.x);
    _344.y = float(_338.y);
    _344.z = float(_338.z);
    _344.w = float(_338.w);
    _361.x = _338.x ? (-1.0f) : (-0.0f);
    _361.y = _338.y ? (-1.0f) : (-0.0f);
    _361.z = _338.z ? (-1.0f) : (-0.0f);
    _361 = _344.yzw + _361;
    float3 _382 = max(_361, 0.0f.xxx);
    _344 = float4(_344.x, _382.x, _382.y, _382.z);
    _361.x = dot(_344, float4(4.0f, 3.0f, 2.0f, 1.0f));
    _361.x = (-_361.x) + 4.0f;
    _398 = uint(_361.x);
    _403 = int(_398) << 2;
    _407 = vs_TEXCOORD1.yyy * _MainLightWorldToShadow[_403 + 1].xyz;
    _407 = (_MainLightWorldToShadow[_403].xyz * vs_TEXCOORD1.xxx) + _407;
    _407 = (_MainLightWorldToShadow[_403 + 2].xyz * vs_TEXCOORD1.zzz) + _407;
    float3 _441 = _407 + _MainLightWorldToShadow[_403 + 3].xyz;
    _185 = float4(_441.x, _441.y, _441.z, _185.w);
    _444 = _449;
    _450 = max(_445, _451);
    _450 = int(uint(_450) & 1u);
    _457 = 0 - _450;
    _444 = (_444 != 0) ? _457 : _450;
    _465 = 0 < _444;
    float2 _470;
    if (_465)
    {
        _470 = _ScaledScreenParams.yx;
    }
    else
    {
        _470 = _ScaledScreenParams.xy;
    }
    _300 = float3(_470.x, _470.y, _300.z);
    float2 _489 = 1.0f.xx / float2(_300.xy);
    _300 = float3(_489.x, _489.y, _300.z);
    float2 _496 = _300.xy * _57.xy;
    _300 = float3(_496.x, _496.y, _300.z);
    _197 = (_300.y * _ScaleBiasRt.x) + _ScaleBiasRt.y;
    _300.z = (-_197) + 1.0f;
    if (_EnableProbeVolumes != 0u)
    {
        _197 = trunc(_FrameIndex_Weights.x);
        float2 _533 = (_197.xx * float2(2.0829999446868896484375f, 4.867000102996826171875f)) + _57.xy;
        _524 = float3(_533.x, _524.y, _533.y);
        _197 = dot(_524.xz, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f));
        _197 = frac(_197);
        _197 *= 52.98291778564453125f;
        _197 = frac(_197);
        float2 _554 = _197.xx * float2(100.0f, 1000.0f);
        _524 = float3(_554.x, _524.y, _554.y);
        float2 _559 = frac(_524.xz);
        _524 = float3(_559.x, _524.y, _559.y);
        float2 _566 = _524.xz + (-0.5f).xx;
        _524 = float3(_566.x, _524.y, _566.y);
        _308 = _524.zzz * unity_MatrixInvV[0].xyz;
        _308 = (unity_MatrixInvV[1].xyz * _524.xxx) + _308;
        _308 = (_227 * _259.xxx) + _308;
        _589 = 0.0f < _MinEntryPos_Noise.w;
        _197 *= _MinEntryPos_Noise.w;
        _308 = (_197.xxx * _308) + vs_TEXCOORD1;
        float3 _604;
        if (_589)
        {
            _604 = _308;
        }
        else
        {
            _604 = vs_TEXCOORD1;
        }
        _308 = _604;
        _308 += (-_Offset_LayerCount.xyz);
        _308 = (_252.xyz * _Biases_NormalizationClamp.xxx) + _308;
        _308 = (_273 * _Biases_NormalizationClamp.yyy) + _308;
        _632 = _308 * _MaxLoadedCellInEntries_RcpIndirectionEntryDim.www;
        _632 = floor(_632);
        _642 = bool4(_632.xyzx.x >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.x, _632.xyzx.y >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.y, _632.xyzx.z >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.z, _632.xyzx.w >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.w).xyz;
        _465 = _642.y && _642.x;
        _465 = _642.z && _465;
        _642 = bool4(_MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.x >= _632.xyzx.x, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.y >= _632.xyzx.y, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.z >= _632.xyzx.z, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.w >= _632.xyzx.w).xyz;
        _589 = _642.y && _642.x;
        _589 = _642.z && _589;
        _465 = _465 && _589;
        if (_465)
        {
            float3 _687 = _632 + (-_MinEntryPos_Noise.xyz);
            _681 = float4(_687.x, _687.y, _687.z, _681.w);
            _692 = uint3(_681.xyz);
            _444 = (int(_692.y) * int(_EntryCount_X_XY_LeakReduction.x)) + int(_692.x);
            _444 = (int(_692.z) * int(_EntryCount_X_XY_LeakReduction.y)) + _444;
            _692 = uint3(_APVResCellIndices.Load(_444 * 12 + 0), _APVResCellIndices.Load(_444 * 12 + 4), _APVResCellIndices.Load(_444 * 12 + 8));
            _732 = _692.x >> 29u;
            _197 = float(_732);
            _197 *= 1.58496248722076416015625f;
            _197 = exp2(_197);
            _197 = round(_197);
            uint3 _752 = _692 & uint3(536870911u, 1023u, 1023u);
            _747 = uint4(_752.x, _752.y, _752.z, _747.w);
            uint _756 = _692.y;
            int _759 = 10;
            int _760 = 10;
            uint _762 = _692.z;
            int _765 = 10;
            int _766 = 10;
            uint _769 = _692.z;
            int _772 = 20;
            int _773 = 10;
            uint _775 = _692.y;
            int _778 = 20;
            int _779 = 10;
            _755 = uint4(_14(_756, _759, _760), _14(_762, _765, _766), _14(_769, _772, _773), _14(_775, _778, _779));
            _589 = int(_692.x) != (-1);
            _632 = ((-_632) * _MinLoadedCellInEntries_IndirectionEntryDim.www) + _308;
            _197 *= _PoolDim_MinBrickSize.w;
            _632 /= _197.xxx;
            _632 = floor(_632);
            uint3 _806 = uint3(_632);
            _804 = uint4(_806.x, _806.y, _806.z, _804.w);
            uint3 _813 = min(_804.xyz, uint3(26u, 26u, 26u));
            _804 = uint4(_813.x, _813.y, _813.z, _804.w);
            _818.x = 0 - int(_747.y);
            int2 _830 = int2(0, 0) - int2(_755.xw);
            _818 = int3(_818.x, _830.x, _830.y);
            uint3 _837 = _804.xyz + uint3(_818);
            _804 = uint4(_837.x, _837.y, _837.z, _804.w);
            _755.x = _747.z;
            _642 = bool4(_804.xyzx.x < _755.xyzx.x, _804.xyzx.y < _755.xyzx.y, _804.xyzx.z < _755.xyzx.z, _804.xyzx.w < _755.xyzx.w).xyz;
            _465 = _642.y && _642.x;
            _465 = _642.z && _465;
            if (_465)
            {
                _444 = int(_755.y) * int(_747.z);
                _868 = (int(_804.x) * int(_755.y)) + int(_804.y);
                _444 = (int(_804.z) * _444) + _868;
                _444 = (int(_747.x) * 243) + _444;
                _732 = _APVResIndex.Load(_444 * 4 + 0);
            }
            else
            {
                _732 = 4294967295u;
            }
            _732 = _589 ? _732 : 4294967295u;
        }
        else
        {
            _732 = 4294967295u;
        }
        _450 = int((int(_732) != (-1)) ? 4294967295u : 0u);
        _868 = ~_450;
        if (_450 != 0)
        {
            _920 = _732 >> 28u;
            _732 &= 268435455u;
            _197 = float(_732);
            _929 = _197 * _RcpPoolDim_XY.w;
            _632.z = floor(_929);
            _929 = _PoolDim_MinBrickSize.y * _PoolDim_MinBrickSize.x;
            _197 = ((-_632.z) * _929) + _197;
            _929 = _197 * _RcpPoolDim_XY.x;
            _632.y = floor(_929);
            _197 = ((-_632.y) * _PoolDim_MinBrickSize.x) + _197;
            _632.x = floor(_197);
            _197 = float(_920);
            _197 *= 1.58496248722076416015625f;
            _197 = exp2(_197);
            _197 *= _PoolDim_MinBrickSize.w;
            _308 /= _197.xxx;
            _308 = frac(_308);
            _632 += 0.5f.xxx;
            _308 = (_308 * 3.0f.xxx) + _632;
            _308 *= _RcpPoolDim_XY.xyz;
            _465 = int(_EntryCount_X_XY_LeakReduction.z) == 2;
            if (_465)
            {
                _632 = (_308 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                float3 _1013 = frac(_632.yzx);
                _681 = float4(_1013.x, _1013.y, _1013.z, _681.w);
                uint3 _1018 = uint3(int3(_632));
                _755 = uint4(_1018.x, _1018.y, _1018.z, _755.w);
                _755.w = 0u;
                _197 = _APVResValidity.Load(int4(int3(_755.xyz), int(_755.w))).x;
                _920 = uint(_Offset_LayerCount.w);
                _1037 = int(_920) == 1;
                _929 = _197 * 255.0f;
                _1044 = uint(_929);
                _1047 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                _1047 = int(uint(_1047) | _ProbeVolumeLayerMask.z);
                _1047 = int(uint(_1047) | _ProbeVolumeLayerMask.w);
                _1047 = int(uint(_1047) & asuint(unity_RenderingLayer.x));
                float _1084;
                if (_1047 != 0)
                {
                    _1084 = unity_RenderingLayer.x;
                }
                else
                {
                    _1084 = asfloat(-1);
                }
                _632.x = _1084;
                _1095 = int4(asuint(_632.xxxx) & _ProbeVolumeLayerMask);
                _632.x = (_1095.x != 0) ? _197 : 0.0f;
                _1110 = asuint(_197.xxx) >> uint3(8u, 16u, 24u);
                _197 = asfloat(_1110.x | asuint(_632.x));
                float _1129;
                if (_1095.y != 0)
                {
                    _1129 = _197;
                }
                else
                {
                    _1129 = _632.x;
                }
                _197 = _1129;
                _632.x = asfloat(_1110.y | asuint(_197));
                float _1147;
                if (_1095.z != 0)
                {
                    _1147 = _632.x;
                }
                else
                {
                    _1147 = _197;
                }
                _197 = _1147;
                _632.x = asfloat(_1110.z | asuint(_197));
                float _1165;
                if (_1095.w != 0)
                {
                    _1165 = _632.x;
                }
                else
                {
                    _1165 = _197;
                }
                _197 = _1165;
                _732 = asuint(_197) & 255u;
                _732 = _1037 ? _1044 : _732;
                _920 = _AntiLeakData.Load(_732 * 4 + 0);
                _755 = _920.xxxx & uint4(4u, 2u, 32u, 16u);
                _291 = float4(_755);
                _291 = min(_291, 1.0f.xxxx);
                float2 _1208 = (_291.yw * _681.zx) + (-_681.zx);
                _632 = float3(_1208.x, _1208.y, _632.z);
                float2 _1215 = _291.xz + _632.xy;
                _632 = float3(_1215.x, _1215.y, _632.z);
                uint2 _1223 = _920.xx & uint2(256u, 128u);
                _747 = uint4(_1223.x, _1223.y, _747.z, _747.w);
                float2 _1229 = float2(_747.xy);
                _1226 = float4(_1229.x, _1229.y, _1226.z, _1226.w);
                float2 _1234 = min(_1226.xy, 1.0f.xx);
                _1226 = float4(_1234.x, _1234.y, _1226.z, _1226.w);
                _929 = (_1226.y * _681.y) + (-_681.y);
                _632.z = _929 + _1226.x;
                _632 = (_632 * _RcpPoolDim_XY.xyz) + _308;
                _291 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _632, 0.0f).wxyz;
                _1267 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _632, 0.0f);
                _1226 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _632, 0.0f);
                _1282 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                if (_1282.x)
                {
                    _1293 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _632, 0.0f);
                }
                else
                {
                    _1293.x = 0.0f;
                    _1293.y = 0.0f;
                    _1293.z = 0.0f;
                    _1293.w = 0.0f;
                }
                if (_1282.y)
                {
                    _632 = (_632 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _1317 = uint3(int3(_632));
                    _804 = uint4(_1317.x, _1317.y, _1317.z, _804.w);
                    _804.w = 0u;
                    _929 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_804.xyz), int(_804.w))).x;
                    _929 *= 255.0f;
                    _1044 = uint(_929);
                    _1335 = int(_1044) == 255;
                    _1340 = float3(asfloat(_SkyPrecomputedDirections.Load(_1044 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_1044 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_1044 * 12 + 8)));
                    float3 _1361;
                    if (_1335)
                    {
                        _1361 = 0.0f.xxx;
                    }
                    else
                    {
                        _1361 = _1340;
                    }
                    _632 = _1361;
                }
                else
                {
                    _632.x = 0.0f;
                    _632.y = 0.0f;
                    _632.z = 0.0f;
                }
                _465 = int(_732) != 255;
                if (_465)
                {
                    uint _1379 = _920;
                    int _1380 = 1;
                    int _1381 = 2;
                    uint _1384 = _920;
                    int _1385 = 4;
                    int _1386 = 2;
                    uint _1389 = _920;
                    int _1390 = 7;
                    int _1391 = 2;
                    uint _1394 = _920;
                    int _1395 = 10;
                    int _1396 = 2;
                    _1377 = uint4(_14(_1379, _1380, _1381), _14(_1384, _1385, _1386), _14(_1389, _1390, _1391), _14(_1394, _1395, _1396));
                    _1399 = _920.xxx & uint3(1u, 8u, 64u);
                    _1405 = float3(_1399);
                    _1408 = int4(_1377) + int4(-1, -1, -1, -1);
                    _1413 = float4(_1408);
                    _197 = (_1413.x * _681.z) + _1405.x;
                    float2 _1426 = min(_1405.yz, 1.0f.xx);
                    _1405 = float3(_1426.x, _1426.y, _1405.z);
                    float2 _1436 = (_1413.yz * _681.xy) + _1405.xy;
                    _1405 = float3(_1436.x, _1436.y, _1405.z);
                    _197 *= _1405.x;
                    _1413.x = _1405.y * _197;
                    _1448 = _920.xxxx >> uint4(9u, 9u, 18u, 18u);
                    uint _1458 = _920;
                    int _1459 = 13;
                    int _1460 = 2;
                    uint _1464 = _920;
                    int _1465 = 16;
                    int _1466 = 2;
                    uint _1469 = _920;
                    int _1470 = 9;
                    int _1471 = 1;
                    uint _1475 = _920;
                    int _1476 = 19;
                    int _1477 = 2;
                    _1455 = uint4(_14(_1458, _1459, _1460), _14(_1464, _1465, _1466), _14(_1469, _1470, _1471), _14(_1475, _1476, _1477));
                    _929 = float(_1455.z);
                    _929 = (_1413.w * _681.z) + _929;
                    _1490 = _1448 & uint4(8u, 64u, 8u, 64u);
                    _1494 = float4(_1490);
                    _1494 = min(_1494, 1.0f.xxxx);
                    _1499 = int3(_1455.xyw) + int3(-1, -1, -1);
                    float3 _1507 = float3(_1499);
                    _1505 = float4(_1507.x, _1507.y, _1507.z, _1505.w);
                    float2 _1517 = (_1505.xy * _681.xy) + _1494.xy;
                    _1405 = float3(_1517.x, _1405.y, _1517.y);
                    _929 *= _1405.x;
                    _1413.y = _1405.z * _929;
                    uint _1531 = _920;
                    int _1532 = 22;
                    int _1533 = 2;
                    uint _1537 = _920;
                    int _1538 = 25;
                    int _1539 = 2;
                    uint _1543 = _920;
                    int _1544 = 18;
                    int _1545 = 1;
                    uint3 _1547 = uint3(_14(_1531, _1532, _1533), _14(_1537, _1538, _1539), _14(_1543, _1544, _1545));
                    _1455 = uint4(_1547.x, _1547.y, _1455.z, _1547.z);
                    _1550 = float(_1455.w);
                    _1550 = (_1505.z * _681.z) + _1550;
                    int2 _1566 = int2(_1455.xy) + int2(-1, -1);
                    _1561 = int3(_1566.x, _1561.y, _1566.y);
                    float2 _1571 = float2(_1561.xz);
                    _1405 = float3(_1571.x, _1405.y, _1571.y);
                    float2 _1581 = (_1405.xz * _681.xy) + _1494.zw;
                    _1405 = float3(_1581.x, _1405.y, _1581.y);
                    _1550 *= _1405.x;
                    _1413.z = _1405.z * _1550;
                    _197 = (_197 * _1405.y) + _1413.y;
                    _197 = (_1550 * _1405.z) + _197;
                    _197 = max(_197, 9.9999997473787516355514526367188e-05f);
                    _197 = 1.0f / _197;
                    _1405 = _197.xxx * _1413.xyz;
                    _1616 = _291.yzw * _1405.xxx;
                    _291.y = _1267.w;
                    _291.z = _1226.w;
                    _1628 = _1405.xxx * _291.xyz;
                    _1634 = _1267.xyz * _1405.xxx;
                    float3 _1645 = _1226.xyz * _1405.xxx;
                    _1640 = float4(_1645.x, _1645.y, _1645.z, _1640.w);
                    _1293 = _1405.xxxx * _1293;
                    _1652 = bool4(_1405.yzyy.x != 0.0f.xxxx.x, _1405.yzyy.y != 0.0f.xxxx.y, _1405.yzyy.z != 0.0f.xxxx.z, _1405.yzyy.w != 0.0f.xxxx.w).xy;
                    if (_1652.x)
                    {
                        _1455 = _1448.yyyy & uint4(4u, 2u, 32u, 16u);
                        _1505 = float4(_1455);
                        _1505 = min(_1505, 1.0f.xxxx);
                        float2 _1676 = (_1505.yw * _681.zx) + (-_681.zx);
                        _1413 = float4(_1676.x, _1413.y, _1676.y, _1413.w);
                        float2 _1683 = _1413.xz + _1505.xz;
                        _1505 = float4(_1683.x, _1683.y, _1505.z, _1505.w);
                        uint2 _1688 = _1448.yy & uint2(256u, 128u);
                        _1377 = uint4(_1688.x, _1377.y, _1688.y, _1377.w);
                        float2 _1693 = float2(_1377.xz);
                        _1413 = float4(_1693.x, _1413.y, _1693.y, _1413.w);
                        float2 _1698 = min(_1413.xz, 1.0f.xx);
                        _1413 = float4(_1698.x, _1413.y, _1698.y, _1413.w);
                        _197 = (_1413.z * _681.y) + (-_681.y);
                        _1505.z = _197 + _1413.x;
                        float3 _1722 = (_1505.xyz * _RcpPoolDim_XY.xyz) + _308;
                        _1413 = float4(_1722.x, _1413.y, _1722.y, _1722.z);
                        _1505 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1413.xzw, 0.0f);
                        _1494 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1413.xzw, 0.0f);
                        _1737 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1413.xzw, 0.0f);
                        if (_1282.x)
                        {
                            _1748 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1413.xzw, 0.0f);
                        }
                        else
                        {
                            _1748.x = 0.0f;
                            _1748.y = 0.0f;
                            _1748.z = 0.0f;
                            _1748.w = 0.0f;
                        }
                        _1760.x = _1505.w;
                        _1760.y = _1494.w;
                        _1760.z = _1737.w;
                        _1616 = (_1505.xyz * _1405.yyy) + _1616;
                        _1628 = (_1760.xyz * _1405.yyy) + _1628;
                        _1634 = (_1494.xyz * _1405.yyy) + _1634;
                        float3 _1798 = (_1737.xyz * _1405.yyy) + _1640.xyz;
                        _1640 = float4(_1798.x, _1798.y, _1798.z, _1640.w);
                        _1293 = (_1748 * _1405.yyyy) + _1293;
                    }
                    if (_1652.y)
                    {
                        _1377 = _1448.wwww & uint4(4u, 2u, 32u, 16u);
                        _1413 = float4(_1377);
                        _1413 = min(_1413, 1.0f.xxxx);
                        float2 _1826 = (_1413.yw * _681.zx) + (-_681.zx);
                        _681 = float4(_1826.x, _681.y, _1826.y, _681.w);
                        float2 _1833 = _681.xz + _1413.xz;
                        _1413 = float4(_1833.x, _1833.y, _1413.z, _1413.w);
                        uint2 _1838 = _1448.ww & uint2(256u, 128u);
                        _692 = uint3(_1838.x, _692.y, _1838.y);
                        float2 _1843 = float2(_692.xz);
                        _681 = float4(_1843.x, _681.y, _1843.y, _681.w);
                        float2 _1848 = min(_681.xz, 1.0f.xx);
                        _681 = float4(_1848.x, _681.y, _1848.y, _681.w);
                        _197 = (_681.z * _681.y) + (-_681.y);
                        _1413.z = _197 + _681.x;
                        float3 _1872 = (_1413.xyz * _RcpPoolDim_XY.xyz) + _308;
                        _681 = float4(_1872.x, _1872.y, _1872.z, _681.w);
                        _1413 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _681.xyz, 0.0f);
                        _1760 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _681.xyz, 0.0f);
                        _1505 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _681.xyz, 0.0f);
                        if (_1282.x)
                        {
                            _681 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _681.xyz, 0.0f);
                        }
                        else
                        {
                            _681.x = 0.0f;
                            _681.y = 0.0f;
                            _681.z = 0.0f;
                            _681.w = 0.0f;
                        }
                        _1908.x = _1413.w;
                        _1908.y = _1760.w;
                        _1908.z = _1505.w;
                        _1616 = (_1413.xyz * _1405.zzz) + _1616;
                        _1628 = (_1908.xyz * _1405.zzz) + _1628;
                        _1634 = (_1760.xyz * _1405.zzz) + _1634;
                        float3 _1946 = (_1505.xyz * _1405.zzz) + _1640.xyz;
                        _1640 = float4(_1946.x, _1946.y, _1946.z, _1640.w);
                        _1293 = (_681 * _1405.zzzz) + _1293;
                    }
                }
                else
                {
                    _1616 = _291.yzw;
                    _1628.x = _291.x;
                    _1628.y = _1267.w;
                    _1628.z = _1226.w;
                    _1634 = _1267.xyz;
                    _1640 = float4(_1226.xyz.x, _1226.xyz.y, _1226.xyz.z, _1640.w);
                }
            }
            else
            {
                _465 = int(_EntryCount_X_XY_LeakReduction.z) == 1;
                if (_465)
                {
                    float3 _1986 = (_308 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    _681 = float4(_1986.x, _1986.y, _1986.z, _681.w);
                    uint3 _1992 = uint3(int3(_681.xyz));
                    _755 = uint4(_1992.x, _1992.y, _1992.z, _755.w);
                    _755.w = 0u;
                    _197 = _APVResValidity.Load(int4(int3(_755.xyz), int(_755.w))).x;
                    _920 = uint(_Offset_LayerCount.w);
                    _1037 = int(_920) == 1;
                    _929 = _197 * 255.0f;
                    _1044 = uint(_929);
                    _2015 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                    _2015 = int(uint(_2015) | _ProbeVolumeLayerMask.z);
                    _2015 = int(uint(_2015) | _ProbeVolumeLayerMask.w);
                    _2015 = int(uint(_2015) & asuint(unity_RenderingLayer.x));
                    float _2044;
                    if (_2015 != 0)
                    {
                        _2044 = unity_RenderingLayer.x;
                    }
                    else
                    {
                        _2044 = asfloat(-1);
                    }
                    _2041 = _2044;
                    _1095 = int4(asuint(_2041.xxxx) & _ProbeVolumeLayerMask);
                    _2041 = (_1095.x != 0) ? _197 : 0.0f;
                    uint3 _2067 = asuint(_197.xxx) >> uint3(8u, 16u, 24u);
                    _747 = uint4(_2067.x, _2067.y, _2067.z, _747.w);
                    _197 = asfloat(asuint(_2041) | _747.x);
                    _197 = (_1095.y != 0) ? _197 : _2041;
                    _2041 = asfloat(_747.y | asuint(_197));
                    _197 = (_1095.z != 0) ? _2041 : _197;
                    _2041 = asfloat(_747.z | asuint(_197));
                    _197 = (_1095.w != 0) ? _2041 : _197;
                    _732 = asuint(_197) & 255u;
                    _732 = _1037 ? _1044 : _732;
                    _1037 = int(_732) != 255;
                    if (_1037)
                    {
                        float3 _2121 = frac(_681.xyz);
                        _681 = float4(_2121.x, _2121.y, _2121.z, _681.w);
                        float3 _2128 = (-_681.xyz) + 1.0f.xxx;
                        _1226 = float4(_2128.x, _2128.y, _2128.z, _1226.w);
                        _1550 = _1226.y * _1226.x;
                        _929 = _1226.z * _1550;
                        _755 = _732.xxxx & uint4(1u, 2u, 4u, 8u);
                        _2144 = float(int(_755.x));
                        _1267 = _681.xxyy * _1226.yyxx;
                        _1908 = _1226.zzzz * _1267.yyww;
                        uint3 _2162 = min(_755.yzw, uint3(1u, 1u, 1u));
                        _747 = uint4(_2162.x, _2162.y, _747.z, _2162.z);
                        _2165 = float3(int3(_747.xyw));
                        _291 = _1908 * _2165.xxyy;
                        _929 = (_929 * _2144) + _291.y;
                        _929 = (_1908.w * _2165.y) + _929;
                        _2041 = _681.y * _681.x;
                        _2192 = _1226.z * _2041;
                        _1226.x = _2165.z * _2192;
                        _929 = (_2192 * _2165.z) + _929;
                        _1550 = _681.z * _1550;
                        _2212 = _732.xxxx & uint4(16u, 32u, 64u, 128u);
                        _2212 = min(_2212, uint4(1u, 1u, 1u, 1u));
                        _2220 = float4(int4(_2212));
                        _197 = _1550 * _2220.x;
                        _1550 = (_1550 * _2220.x) + _929;
                        _1267 = _681.zzzz * _1267;
                        _1413 = _2220.yyzz * _1267;
                        _1550 = (_1267.y * _2220.y) + _1550;
                        _1550 = (_1267.w * _2220.z) + _1550;
                        _929 = _681.z * _2041;
                        _2041 = _2220.w * _929;
                        _1550 = (_929 * _2220.w) + _1550;
                        _1550 = max(_1550, 9.9999997473787516355514526367188e-05f);
                        _1550 = 1.0f / _1550;
                        _291 *= _1550.xxxx;
                        float3 _2285 = (_291.xyy * float3(1.0f, 0.0f, 0.0f)) + (-_681.xyz);
                        _681 = float4(_2285.x, _2285.y, _2285.z, _681.w);
                        float3 _2294 = (_291.zwz * float3(0.0f, 1.0f, 0.0f)) + _681.xyz;
                        _681 = float4(_2294.x, _2294.y, _2294.z, _681.w);
                        _929 = _1550 * _1226.x;
                        float3 _2307 = (_929.xxx * float3(1.0f, 1.0f, 0.0f)) + _681.xyz;
                        _681 = float4(_2307.x, _2307.y, _2307.z, _681.w);
                        _197 *= _1550;
                        float3 _2319 = (_197.xxx * float3(0.0f, 0.0f, 1.0f)) + _681.xyz;
                        _681 = float4(_2319.x, _2319.y, _2319.z, _681.w);
                        _291 = _1550.xxxx * _1413;
                        float3 _2332 = (_291.xyx * float3(1.0f, 0.0f, 1.0f)) + _681.xyz;
                        _681 = float4(_2332.x, _2332.y, _2332.z, _681.w);
                        float3 _2341 = (_291.zww * float3(0.0f, 1.0f, 1.0f)) + _681.xyz;
                        _681 = float4(_2341.x, _2341.y, _2341.z, _681.w);
                        float3 _2351 = (_2041.xxx * _1550.xxx) + _681.xyz;
                        _681 = float4(_2351.x, _2351.y, _2351.z, _681.w);
                        _308 = (_681.xyz * _RcpPoolDim_XY.xyz) + _308;
                    }
                }
                _291 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _308, 0.0f);
                _1267 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _308, 0.0f);
                _681 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _308, 0.0f);
                _2377 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                if (_2377.x)
                {
                    _1293 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _308, 0.0f);
                }
                else
                {
                    _1293.x = 0.0f;
                    _1293.y = 0.0f;
                    _1293.z = 0.0f;
                    _1293.w = 0.0f;
                }
                if (_2377.y)
                {
                    _308 = (_308 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _2410 = uint3(int3(_308));
                    _2407 = uint4(_2410.x, _2410.y, _2410.z, _2407.w);
                    _2407.w = 0u;
                    _197 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_2407.xyz), int(_2407.w))).x;
                    _197 *= 255.0f;
                    _732 = uint(_197);
                    _1037 = int(_732) == 255;
                    _308 = float3(asfloat(_SkyPrecomputedDirections.Load(_732 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_732 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_732 * 12 + 8)));
                    float3 _2444;
                    if (_1037)
                    {
                        _2444 = 0.0f.xxx;
                    }
                    else
                    {
                        _2444 = _308;
                    }
                    _632 = _2444;
                }
                else
                {
                    _632.x = 0.0f;
                    _632.y = 0.0f;
                    _632.z = 0.0f;
                }
                _1616 = _291.xyz;
                _1628.x = _291.w;
                _1628.y = _1267.w;
                _1628.z = _681.w;
                _1634 = _1267.xyz;
                _1640 = float4(_681.xyz.x, _681.xyz.y, _681.xyz.z, _1640.w);
            }
        }
        else
        {
            _1616.x = 0.0f;
            _1616.y = 0.0f;
            _1616.z = 0.0f;
            _1628.x = 0.0f;
            _1628.y = 0.0f;
            _1628.z = 0.0f;
            _1634.x = 0.0f;
            _1634.y = 0.0f;
            _1634.z = 0.0f;
            _1640.x = 0.0f;
            _1640.y = 0.0f;
            _1640.z = 0.0f;
            _1293.x = 0.0f;
            _1293.y = 0.0f;
            _1293.z = 0.0f;
            _1293.w = 0.0f;
            _632.x = 0.0f;
            _632.y = 0.0f;
            _632.z = 0.0f;
        }
        _465 = _868 != (-1);
        if (_465)
        {
            _2165 = _1628 + (-0.5f).xxx;
            float3 _2501 = _1616 * 4.0f.xxx;
            _2498 = float4(_2501.x, _2501.y, _2501.z, _2498.w);
            _2165 *= _2498.xxx;
            _2508 = _1634 + (-0.5f).xxx;
            float3 _2514 = _2498.yyy * _2508;
            _2498 = float4(_2514.x, _2514.y, _2498.z, _2514.z);
            _2508 = _1640.xyz + (-0.5f).xxx;
            _2508 = _2498.zzz * _2508;
            float3 _2526;
            if (_450 != 0)
            {
                _2526 = _2165;
            }
            else
            {
                _2526 = _1628;
            }
            _1628 = _2526;
            float3 _2535;
            if (_450 != 0)
            {
                _2535 = _2498.xyw;
            }
            else
            {
                _2535 = _1634;
            }
            _1634 = _2535;
            float3 _2545;
            if (_450 != 0)
            {
                _2545 = _2508;
            }
            else
            {
                _2545 = _1640.xyz;
            }
            _1640 = float4(_2545.x, _2545.y, _2545.z, _1640.w);
            _1628.x = dot(_1628, _252.xyz);
            _1628.y = dot(_1634, _252.xyz);
            _1628.z = dot(_1640.xyz, _252.xyz);
            _308 = _1616 + _1628;
            float3 _2578 = _252.xyz * 0.48860251903533935546875f.xxx;
            _291 = float4(_291.x, _2578.x, _2578.y, _2578.z);
            _291.x = 0.2820948064327239990234375f;
            _197 = dot(_291, _1293);
            _197 *= _FrameIndex_Weights.z;
            bool2 _2595 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zzww.x, 0.0f.xxxx.y < _FrameIndex_Weights.zzww.y, 0.0f.xxxx.z < _FrameIndex_Weights.zzww.z, 0.0f.xxxx.w < _FrameIndex_Weights.zzww.w).xz;
            _2590 = bool3(_2595.x, _2590.y, _2595.y);
            _2598 = dot(_632, _632);
            _2602 = _2598 < 0.20000000298023223876953125f;
            _2598 = rsqrt(_2598);
            _291 = _2598.xxxx * _632.xyzz;
            float4 _2614;
            if (_2602)
            {
                _2614 = _252.xyzz;
            }
            else
            {
                _2614 = _291;
            }
            _291 = _2614;
            float4 _2624;
            if (_2590.z)
            {
                _2624 = _291;
            }
            else
            {
                _2624 = _252.xyzz;
            }
            _291 = _2624;
            _1267 = float4(_291.xyw.x, _291.xyw.y, _291.xyw.z, _1267.w);
            _1267.w = 1.0f;
            _1616.x = dot(unity_SHAr, _1267);
            _1616.y = dot(unity_SHAg, _1267);
            _1616.z = dot(unity_SHAb, _1267);
            _344 = _291.ywzx * _291;
            _1628.x = dot(unity_SHBr, _344);
            _1628.y = dot(unity_SHBg, _344);
            _1628.z = dot(unity_SHBb, _344);
            _2144 = _1267.y * _1267.y;
            _2144 = (_1267.x * _1267.x) + (-_2144);
            _1628 = (unity_SHC.xyz * _2144.xxx) + _1628;
            _1616 += _1628;
            _632 = (_197.xxx * _1616) + _308;
            float3 _2707;
            if (_2590.x)
            {
                _2707 = _632;
            }
            else
            {
                _2707 = _308;
            }
            _308 = _2707;
            _308 *= _FrameIndex_Weights.yyy;
        }
        else
        {
            _252.w = 1.0f;
            _1616.x = dot(unity_SHAr, _252);
            _1616.y = dot(unity_SHAg, _252);
            _1616.z = dot(unity_SHAb, _252);
            _344 = _252.yzzx * _252.xyzz;
            _1628.x = dot(unity_SHBr, _344);
            _1628.y = dot(unity_SHBg, _344);
            _1628.z = dot(unity_SHBb, _344);
            _2144 = _252.y * _252.y;
            _2144 = (_252.x * _252.x) + (-_2144);
            _1628 = (unity_SHC.xyz * _2144.xxx) + _1628;
            _2777 = _1616 + _1628;
            _308 = _2777;
        }
        _1616 = _308;
    }
    else
    {
        _252.w = 1.0f;
        _1628.x = dot(unity_SHAr, _252);
        _1628.y = dot(unity_SHAg, _252);
        _1628.z = dot(unity_SHAb, _252);
        _344 = _252.yzzx * _252.xyzz;
        _1634.x = dot(unity_SHBr, _344);
        _1634.y = dot(unity_SHBg, _344);
        _1634.z = dot(unity_SHBb, _344);
        _2144 = _252.y * _252.y;
        _2144 = (_252.x * _252.x) + (-_2144);
        _1634 = (unity_SHC.xyz * _2144.xxx) + _1634;
        _1616 = _1628 + _1634;
    }
 _1616=RecoveredIrradiance(vs_TEXCOORD1,_252,_1616);

    _2777 = lerp(_ShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _2854 = (_74.w * _BaseColor.w) + (-_Cutoff);
    _197 = (-_DitherAlpha) + 1.0f;
    _2854 = min(_2854, _197);
    _2873 = _2854 < 0.0f;
    if ((int(_2873) * (-1)) != 0)
    {
        discard;
    }
    _2883 = int(_VirtualLightIndex);
    _632 = 1.0f.xxx + (-_VirtualLightColor[_2883]);
    _632 = (_ToggleIgnoreLightColor.xxx * _632) + _VirtualLightColor[_2883];
    _197 = dot(_252.xyz, _VirtualLightDir[_2883]);
    _2598 = dot(_252.xyz, _273);
    _2598 = clamp(_2598, 0.0f, 1.0f);
    _2144 = ((-_103.x) * 0.959999978542327880859375f) + 0.959999978542327880859375f;
    _1628.x = (_103.x * _Smoothness) + (-_2144);
    _2929 = _126 * _2144.xxx;
    _1634 = _126 + (-0.039999999105930328369140625f).xxx;
    _1634 = (_103.xxx * _1634) + 0.039999999105930328369140625f.xxx;
    _2945 = ((-_103.x) * _Smoothness) + 1.0f;
    _1640.x = _2945 * _2945;
    _1640.x = max(_1640.x, 0.0078125f);
    _2962 = _1640.x * _1640.x;
    _1628.x += 1.0f;
    _1628.x = clamp(_1628.x, 0.0f, 1.0f);
    _2976 = (_1640.x * 4.0f) + 2.0f;
    float2 _2987 = (_1640.xx * _1640.xx) + float2(-1.0f, 1.0f);
    _1640 = float4(_2987.x, _1640.y, _1640.z, _2987.y);
    _2990 = uint(_FPParams0.w);
    _920 = min(_2990, 32u);
    _2165.x = 0.0f;
    _2165.y = 0.0f;
    _2165.z = 0.0f;
    for (uint _2999 = 0u; _2999 < _920; _2999++)
    {
        float3 _3030 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[int(_2999)].www) + _AdditionalLightsPosition[int(_2999)].xyz;
        _681 = float4(_3030.x, _3030.y, _3030.z, _681.w);
        _2041 = dot(_681.xyz, _681.xyz);
        _2041 = max(_2041, 6.103515625e-05f);
        _2192 = rsqrt(_2041);
        float3 _3046 = _2192.xxx * _681.xyz;
        _1226 = float4(_3046.x, _3046.y, _3046.z, _1226.w);
        _3049 = 1.0f / _2041;
        _2041 *= _AdditionalLightsAttenuation[int(_2999)].x;
        _3058 = ((-_2041) * _2041) + 1.0f;
        _3058 = max(_3058, 0.0f);
        _3058 *= _3058;
        _2041 = _3049 * _3058;
        _3058 = dot(_AdditionalLightsSpotDir[int(_2999)].xyz, _1226.xyz);
        _3058 = (_3058 * _AdditionalLightsAttenuation[int(_2999)].z) + _AdditionalLightsAttenuation[int(_2999)].w;
        _3058 = clamp(_3058, 0.0f, 1.0f);
        _3058 *= _3058;
        _2041 *= _3058;
        _3058 = dot(_252.xyz, _1226.xyz);
        _3058 = clamp(_3058, 0.0f, 1.0f);
        _3058 = _2041 * _3058;
        float3 _3116 = _3058.xxx * _AdditionalLightsColor[int(_2999)].xyz;
        _2498 = float4(_3116.x, _3116.y, _3116.z, _2498.w);
        float3 _3125 = (_681.xyz * _2192.xxx) + _273;
        _681 = float4(_3125.x, _3125.y, _3125.z, _681.w);
        _2041 = dot(_681.xyz, _681.xyz);
        _2041 = max(_2041, 1.1754943508222875079687365372222e-38f);
        _2041 = rsqrt(_2041);
        float3 _3141 = _2041.xxx * _681.xyz;
        _681 = float4(_3141.x, _3141.y, _3141.z, _681.w);
        _2041 = dot(_252.xyz, _681.xyz);
        _2041 = clamp(_2041, 0.0f, 1.0f);
        _681.x = dot(_1226.xyz, _681.xyz);
        _681.x = clamp(_681.x, 0.0f, 1.0f);
        _2041 *= _2041;
        _2041 = (_2041 * _1640.x) + 1.000010013580322265625f;
        _3058 = _681.x * _681.x;
        _2041 *= _2041;
        _681.x = max(_3058, 0.100000001490116119384765625f);
        _2041 *= _681.x;
        _2041 = _2976 * _2041;
        _2041 = _2962 / _2041;
        _3058 = _2041 + (-6.103515625e-05f);
        _3058 = max(_3058, 0.0f);
        _3058 = min(_3058, 1000.0f);
        _3058 += (-_AdditionalLightThreshold);
        _3058 *= _AdditionalLightSharpness;
        _3058 = clamp(_3058, 0.0f, 1.0f);
        _2508 = _1634 * _3058.xxx;
        _2508 = (_2508 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _2929;
        _2165 = (_2508 * _2498.xyz) + _2165;
    }
    float2 _3245 = _300.xz * _FPParams1.xy;
    _300 = float3(_3245.x, _300.y, _3245.y);
    uint2 _3251 = uint2(_300.xz);
    _3248 = uint3(_3251.x, _3248.y, _3251.y);
    uint2 _3257 = uint2(_FPParams1.zw);
    _692 = uint3(_3257.x, _3257.y, _692.z);
    _457 = (int(_3248.z) * int(_692.x)) + int(_3248.x);
    _457 = int(_692.y) * _457;
    float3 _3280 = vs_TEXCOORD1 + (-_WorldSpaceCameraPos);
    _681 = float4(_3280.x, _681.y, _3280.y, _3280.z);
    _212.x = dot(-_212, _681.xzw);
    _3289 = log2(_212.x);
    float _3295;
    if (_180)
    {
        _3295 = _3289;
    }
    else
    {
        _3295 = _212.x;
    }
    _3293 = _3295;
    _3293 = (_3293 * _FPParams0.x) + _FPParams0.y;
    _3310 = uint(_3293);
    _3313 = uint(_FPParams2.x);
    _3313 += 4294967295u;
    _3319 = int(_692.y) + 2;
    _3310 = min(_3310, _3313);
    _3313 = uint(_3319) * _3310;
    _3331 = (int(_3310) * _3319) + 2;
    _3337 = _3313 >> 2u;
    int _3343 = int(_3313);
    int _3344 = 0;
    int _3345 = 1;
    int _3349 = int(_3313);
    int _3350 = 1;
    int _3351 = 1;
    int2 _3353 = int2(_20(_3343, _3344, _3345), _20(_3349, _3350, _3351));
    _3340 = int3(_3353.x, _3340.y, _3353.y);
    _3357 = int2(uint2(_3340.xx) & asuint(urp_ZBins[int(_3337)].wy));
    int2 _3377 = ~_3340.xz;
    _3374 = int3(_3377.x, _3377.y, _3374.z);
    int2 _3390 = int2(uint2(_3374.xx) & asuint(urp_ZBins[int(_3337)].zx));
    _3340 = int3(_3390.x, _3390.y, _3340.z);
    int2 _3399 = int2(uint2(_3340.xy) | uint2(_3357));
    _3340 = int3(_3399.x, _3399.y, _3340.z);
    _3340.x = int(uint(_3340.z) & uint(_3340.x));
    _3319 = int(uint(_3374.y) & uint(_3340.y));
    _3313 = uint(_3319) | uint(_3340.x);
    _2498 = float4(_2165.x, _2165.y, _2165.z, _2498.w);
    _1095.x = _457;
    _1095.y = _3331;
    _3432 = 0;
    _3433 = _3313;
    while (true)
    {
        _3337 = _3433 >> 16u;
        _3443 = _3432;
        _3445 = _3433;
        while (true)
        {
            _1037 = _3443 == 0;
            _1044 = _3445 & 65535u;
            _2602 = _3337 >= _1044;
            _1037 = _1037 && _2602;
            if (!_1037)
            {
                break;
            }
            uint _3468 = _3445;
            int _3470 = 5;
            int _3471 = 11;
            _920 = _14(_3468, _3470, _3471);
            _3473 = uint4(_1095.xxyy) + _920.xxxx;
            uint2 _3483 = _3473.yw >> uint2(2u, 2u);
            _747 = uint4(_3483.x, _3483.y, _747.z, _747.w);
            int _3490 = int(_3473.x);
            int _3491 = 0;
            int _3492 = 1;
            int _3497 = int(_3473.y);
            int _3498 = 1;
            int _3499 = 1;
            int _3504 = int(_3473.z);
            int _3505 = 0;
            int _3506 = 1;
            int _3511 = int(_3473.w);
            int _3512 = 1;
            int _3513 = 1;
            _3486 = int4(_20(_3490, _3491, _3492), _20(_3497, _3498, _3499), _20(_3504, _3505, _3506), _20(_3511, _3512, _3513));
            _3516 = int2(uint2(_3486.xx) & asuint(urp_Tiles[int(_747.x)].wy));
            _3533 = ~_3486;
            _3536 = int2(uint2(_3533.xx) & asuint(urp_Tiles[int(_747.x)].zx));
            int2 _3554 = int2(uint2(_3516) | uint2(_3536));
            _3374 = int3(_3554.x, _3374.y, _3554.y);
            _3557 = int(uint(_3486.y) & uint(_3374.x));
            _2015 = int(uint(_3533.y) & uint(_3374.z));
            _3557 = int(uint(_3557) | uint(_2015));
            int2 _3591 = int2(uint2(_3486.zz) & asuint(urp_ZBins[int(_747.y)].wy));
            _3374 = int3(_3591.x, _3374.y, _3591.y);
            int2 _3606 = int2(uint2(_3533.zz) & asuint(urp_ZBins[int(_747.y)].zx));
            _3594 = int3(_3606.x, _3594.y, _3606.y);
            int2 _3616 = int2(uint2(_3594.xz) | uint2(_3374.xz));
            _3374 = int3(_3616.x, _3616.y, _3374.z);
            _2015 = int(uint(_3486.w) & uint(_3374.x));
            _3627 = int(uint(_3533.w) & uint(_3374.y));
            _2015 = int(uint(_2015) | uint(_3627));
            _3557 = int(uint(_3557) & uint(_2015));
            _2015 = (-1) << (int(_3445) & 31);
            _3557 = int(uint(_3557) & uint(_2015));
            _3659 = int(_920) << 5;
            _920 = _3337 + (-uint(_3659));
            _920 = min(_920, 31u);
            _920 = (-_920) + 31u;
            _920 = 4294967295u >> (_920 & 31u);
            _3443 = int(_920 & uint(_3557));
            _3659 = int(_3445) + 32;
            _3445 = uint(_3659) & 4294967264u;
        }
        _3433 = _3445;
        if (_3443 == 0)
        {
            break;
        }
        _3319 = 0 - _3443;
        _3337 = uint(_3319) & uint(_3443);
        _3289 = float(_3337);
        _3337 = asuint(_3289) >> 23u;
        _3319 = int(_3337) + (-127);
        _3659 = 1 << (_3319 & 31);
        _3432 = int(uint(_3443) ^ uint(_3659));
        _3659 = int(_3433) + (-32);
        _3659 = int(uint(_3659) & 65504u);
        _3319 += _3659;
        _3319 = int(_2990) + _3319;
        float3 _3748 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[_3319].www) + _AdditionalLightsPosition[_3319].xyz;
        _1226 = float4(_3748.x, _3748.y, _3748.z, _1226.w);
        _1550 = dot(_1226.xyz, _1226.xyz);
        _1550 = max(_1550, 6.103515625e-05f);
        _929 = rsqrt(_1550);
        float3 _3764 = _929.xxx * _1226.xyz;
        _1293 = float4(_3764.x, _3764.y, _3764.z, _1293.w);
        _2041 = 1.0f / _1550;
        _1550 *= _AdditionalLightsAttenuation[_3319].x;
        _3058 = ((-_1550) * _1550) + 1.0f;
        _3058 = max(_3058, 0.0f);
        _3058 *= _3058;
        _1550 = _2041 * _3058;
        _3058 = dot(_AdditionalLightsSpotDir[_3319].xyz, _1293.xyz);
        _3058 = (_3058 * _AdditionalLightsAttenuation[_3319].z) + _AdditionalLightsAttenuation[_3319].w;
        _3058 = clamp(_3058, 0.0f, 1.0f);
        _3058 *= _3058;
        _1550 *= _3058;
        _3058 = dot(_252.xyz, _1293.xyz);
        _3058 = clamp(_3058, 0.0f, 1.0f);
        _3058 = _1550 * _3058;
        _2508 = _3058.xxx * _AdditionalLightsColor[_3319].xyz;
        float3 _3834 = (_1226.xyz * _929.xxx) + _273;
        _1226 = float4(_3834.x, _3834.y, _3834.z, _1226.w);
        _3289 = dot(_1226.xyz, _1226.xyz);
        _3289 = max(_3289, 1.1754943508222875079687365372222e-38f);
        _3289 = rsqrt(_3289);
        float3 _3850 = _3289.xxx * _1226.xyz;
        _1226 = float4(_3850.x, _3850.y, _3850.z, _1226.w);
        _3289 = dot(_252.xyz, _1226.xyz);
        _3289 = clamp(_3289, 0.0f, 1.0f);
        _1550 = dot(_1293.xyz, _1226.xyz);
        _1550 = clamp(_1550, 0.0f, 1.0f);
        _3289 *= _3289;
        _3289 = (_3289 * _1640.x) + 1.000010013580322265625f;
        _3058 = _1550 * _1550;
        _3289 *= _3289;
        _1550 = max(_3058, 0.100000001490116119384765625f);
        _3289 *= _1550;
        _3289 = _2976 * _3289;
        _3289 = _2962 / _3289;
        _3058 = _3289 + (-6.103515625e-05f);
        _3058 = max(_3058, 0.0f);
        _3058 = min(_3058, 1000.0f);
        _3058 += (-_AdditionalLightThreshold);
        _3058 *= _AdditionalLightSharpness;
        _3058 = clamp(_3058, 0.0f, 1.0f);
        _3909 = _1634 * _3058.xxx;
        _3909 = (_3909 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _2929;
        float3 _3934 = (_3909 * _2508) + _2498.xyz;
        _2498 = float4(_3934.x, _3934.y, _3934.z, _2498.w);
    }
    float3 _3937 = float3(_185.xy, _185.z);
    _3945 = RecoveredShadow(_3937.xy,_3937.z);
    _2165.x = (-_MainLightShadowParams.x) + 1.0f;
    _2165.x = (_3945 * _MainLightShadowParams.x) + _2165.x;
    _180 = 0.0f >= _185.z;
    _338.x = _185.z >= 1.0f;
    _180 = _180 || _338.x;
    float _3982;
    if (_180)
    {
        _3982 = 1.0f;
    }
    else
    {
        _3982 = _2165.x;
    }
    _2165.x = _3982;
    _3293 = dot(_681.xzw, _681.xzw);
    _3293 = (_3293 * _MainLightShadowParams.z) + _MainLightShadowParams.w;
    _3293 = clamp(_3293, 0.0f, 1.0f);
    _4004 = (-_2165.x) + 1.0f;
    _2165.x = (_3293 * _4004) + _2165.x;
    _3293 = (_2598 * 0.769999980926513671875f) + _197;
    _4004 = (_103.y * 1.545454502105712890625f) + (-0.515151500701904296875f);
    _4027 = _4004 * _4004;
    _3058 = _4004 * _4027;
    _4034 = min(abs(_4004), 1.0f);
    _4004 = ((-_4027) * _4004) + _4004;
    _4004 = (_4034 * _4004) + _3058;
    _4027 = _3293 + (-_ShadeThreshold);
    _4027 = min(_4027, 1.0f);
    _4004 = (-_4004) + _4027;
    _4004 *= _ShadeSharpness;
    _4004 = clamp(_4004, 0.0f, 1.0f);
    _4066 = _2165.x + (-1.0f);
    _4066 = (_103.w * _4066) + 1.0f;
    _4066 = (-_2165.x) + _4066;
    _4066 = (_ToggleReceiveShadowGMask * _4066) + _2165.x;
    _4087 = _4066 * _4004;
    _3293 = _197 * _2165.x;
    float3 _4098 = _3293.xxx * _632;
    _185 = float4(_4098.x, _4098.y, _4098.z, _185.w);
    _3293 = _197 + (-1.0f);
    _3293 = (_DirectionalFresnel * _3293) + 1.0f;
    _2165.x = dot(-_273, _252.xyz);
    _2165.x += _2165.x;
    _2165 = (_252.xyz * (-_2165.xxx)) + (-_273);
    _3058 = (-_FresnelSmooth) + _FresnelThreshold;
    _4034 = _FresnelSmooth + _FresnelThreshold;
    _2508.x = dot(_252.xyz, _273);
    _2508.x = clamp(_2508.x, 0.0f, 1.0f);
    _197 = (-_2508.x) + 1.0f;
    _2508.x = (-_3058) + _197;
    _3058 = (-_3058) + _4034;
    _3058 = _2508.x / _3058;
    _3058 = clamp(_3058, 0.0f, 1.0f);
    _212 = max(float3(_FresnelIntensity, _ReflProbeIntensity, _MetalReflProbeIntensity), 0.0f.xxx);
    _197 = _212.x * _3058;
    _3293 *= _197;
    _3058 = ((-_2945) * 0.699999988079071044921875f) + 1.7000000476837158203125f;
    _2945 *= _3058;
    _2945 *= 6.0f;
    _344 = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, _2165, _2945);
    _2945 = _344.w + (-1.0f);
    _2945 = (unity_SpecCube0_HDR.w * _2945) + 1.0f;
    _2945 = max(_2945, 0.0f);
    _2945 = log2(_2945);
    _2945 *= unity_SpecCube0_HDR.y;
    _2945 = exp2(_2945);
    _2945 *= unity_SpecCube0_HDR.x;
    _2165 = _344.xyz * _2945.xxx;
    _197 = (-_212.y) + _212.z;
    _4245.x = (_103.x * _197) + _212.y;
    _212 = _4245.xxx * _2165;
    _2945 = 1.0f / _1640.w;
    _212 *= _2945.xxx;
    _2165 = _185.xyz * _1634;
    _2508 = ((-_1634) * _185.xyz) + _1628.xxx;
    _2165 = (_3293.xxx * _2508) + _2165;
    float3 _4285 = _212 * _2165;
    _185 = float4(_4285.x, _4285.y, _4285.z, _185.w);
    float3 _4293 = (_1616 * _2929) + _185.xyz;
    _185 = float4(_4293.x, _4293.y, _4293.z, _185.w);
    _4296 = 0.0f < _CustomShadow;
    if (_4296)
    {
        _1616 = (-_185.xyz) + float3(_CustomShadowColor.x, _CustomShadowColor.y, _CustomShadowColor.z);
        _1616 = (_CustomShadowBlendWeight.xxx * _1616) + _185.xyz;
        _1628 = _185.xyz + (-_1616);
        _1616 = (_4066.xxx * _1628) + _1616;
    }
    else
    {
        _1616 = _185.xyz;
    }
    _1628 = _2777 * _ShadeColor;
    _4245.x = (_2144 * 0.75f) + 0.25f;
    _2165 = _4245.xxx * _1628;
    float4 _4357 = _ToggleSpecular.xxxx;
    _4353 = any(bool4(0.0f.xxxx.x != _4357.x, 0.0f.xxxx.y != _4357.y, 0.0f.xxxx.z != _4357.z, 0.0f.xxxx.w != _4357.w));
    if (_4353)
    {
        _4363 = _SpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
        _2508 = _4363.zzw + _4363.xyy;
        _2508 = (_SpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _2508;
        _212 = _2508.yyy * unity_ObjectToWorld[1].xyz;
        _212 = (unity_ObjectToWorld[0].xyz * _2508.xxx) + _212;
        _212 = (unity_ObjectToWorld[2].xyz * _2508.zzz) + _212;
        _2508 = _212 + _VirtualLightDir[_2883];
        _4409 = dot(_2508, _2508);
        _4409 = max(_4409, 6.103515625e-05f);
        _4409 = rsqrt(_4409);
        _3909 = _4409.xxx * _2508;
        _212 = (_2508 * _4409.xxx) + _273;
        _4066 = dot(_212, _212);
        _4066 = max(_4066, 1.1754943508222875079687365372222e-38f);
        _4066 = rsqrt(_4066);
        _212 = _4066.xxx * _212;
        _4066 = dot(_252.xyz, _212);
        _4066 = clamp(_4066, 0.0f, 1.0f);
        _4066 = log2(_4066);
        _4066 *= _SpecExp;
        _4066 = exp2(_4066);
        _3293 = dot(_3909, _212);
        _3293 = clamp(_3293, 0.0f, 1.0f);
        _4066 *= _4066;
        _4066 = (_4066 * _1640.x) + 1.000010013580322265625f;
        _4409 = _3293 * _3293;
        _4066 *= _4066;
        _3293 = max(_4409, 0.100000001490116119384765625f);
        _4066 *= _3293;
        _4066 = _2976 * _4066;
        _4066 = _2962 / _4066;
        _4409 = _4066 + (-6.103515625e-05f);
        _4409 = max(_4409, 0.0f);
        _4409 = min(_4409, 100.0f);
        _4409 += (-_SpecThreshold);
        _4409 *= _SpecSharpness;
        _2508 = _4409.xxx * _1634;
        _2508 *= float3(float3(_SpecStrength, _SpecStrength, _SpecStrength));
        _2508 *= float3(_SpecTintColor.x, _SpecTintColor.y, _SpecTintColor.z);
    }
    else
    {
        _212 = (_227 * _259.xxx) + _VirtualLightDir[_2883];
        _4066 = dot(_212, _212);
        _4066 = max(_4066, 1.1754943508222875079687365372222e-38f);
        _4066 = rsqrt(_4066);
        _212 = _4066.xxx * _212;
        _4066 = dot(_252.xyz, _212);
        _4066 = clamp(_4066, 0.0f, 1.0f);
        _2854 = dot(_VirtualLightDir[_2883], _212);
        _2854 = clamp(_2854, 0.0f, 1.0f);
        _4066 *= _4066;
        _4066 = (_4066 * _1640.x) + 1.000010013580322265625f;
        _227.x = _2854 * _2854;
        _2854 = _4066 * _4066;
        _4066 = max(_227.x, 0.100000001490116119384765625f);
        _2854 *= _4066;
        _2854 = _2976 * _2854;
        _2854 = _2962 / _2854;
        _227.x = _2854 + (-6.103515625e-05f);
        _227.x = max(_227.x, 0.0f);
        _227.x = min(_227.x, 1000.0f);
        _2508 = _227.xxx * _1634;
    }
    _227 = (_126 * _2144.xxx) + _2508;
    _227 = ((-_1628) * _4245.xxx) + _227;
    _227 = (_4087.xxx * _227) + _2165;
    _4620 = 0.0f < _ToggleInvSpecular;
    if (_4620)
    {
        _74 = _InvSpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
        _1628 = _74.zzw + _74.xyy;
        _1628 = (_InvSpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _1628;
        float3 _4649 = _1628.yyy * unity_ObjectToWorld[1].xyz;
        _4245 = float4(_4649.x, _4649.y, _4245.z, _4649.z);
        float3 _4660 = (unity_ObjectToWorld[0].xyz * _1628.xxx) + _4245.xyw;
        _4245 = float4(_4660.x, _4660.y, _4245.z, _4660.z);
        float3 _4671 = (unity_ObjectToWorld[2].xyz * _1628.zzz) + _4245.xyw;
        _4245 = float4(_4671.x, _4671.y, _4245.z, _4671.z);
        _3293 = dot(_4245.xyw, _4245.xyw);
        _3293 = max(_3293, 1.1754943508222875079687365372222e-38f);
        _3293 = rsqrt(_3293);
        _259 = (_4245.xyw * _3293.xxx) + _273;
        _4245.x = dot(_252.xyz, _259);
        _4245.x = (-_4245.x) + 1.0f;
        _4245.x = clamp(_4245.x, 0.0f, 1.0f);
        _259.x = log2(_4245.x);
        _259.x *= _InvSpecExp;
        _259.x = exp2(_259.x);
        _259.x = (_259.x * _103.z) + (-_InvSpecThreshold);
        _259.x *= _InvSpecSharpness;
        _259.x = clamp(_259.x, 0.0f, 1.0f);
        _259.x *= _InvSpecStrength;
        _259 = _259.xxx * _InvSpecColor;
    }
    else
    {
        _259.x = 0.0f;
        _259.y = 0.0f;
        _259.z = 0.0f;
    }
    _1616 *= float3(float3(_EnvLightStrength, _EnvLightStrength, _EnvLightStrength));
    _227 = (_227 * _632) + _1616;
    _227 = (_259 * _632) + _227;
    _227 = _2498.xyz + _227;
    float3 _4793 = (_172 * _EmissionStrength.xxx) + _227;
    _4786 = float4(_4793.x, _4793.y, _4793.z, _4786.w);
    _4296 = _Surface == 1.0f;
    float _4800;
    if (_4296)
    {
        _4800 = _113.x;
    }
    else
    {
        _4800 = 1.0f;
    }
    _4786.w = _4800;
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
    stage_output._4786 = _4786;
    float fog=saturate((distance(stage_input.vs_TEXCOORD1,_WorldSpaceCameraPos)-_RecoveredFogRange.x)/max(.01,_RecoveredFogRange.y-_RecoveredFogRange.x))*_FogEnable;stage_output._4786.rgb=lerp(stage_output._4786.rgb,_RecoveredFogColor.rgb,fog);return stage_output;
}
