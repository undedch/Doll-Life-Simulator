Texture2D<float4> _NightBumpMap;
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
static const int _527 = SPIRV_CROSS_CONSTANT_ID_1;
static const uint _528 = (uint(_527) + 0u);
static const uint _530 = (_528 & 2147483648u);
static const int _531 = int(_530 + 0u);
static const int _533 = (-_527);

struct _800
{
    uint _m0[3];
};

struct _977
{
    uint _m0[1];
};

struct _1264
{
    uint _m0[1];
};

struct _1425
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
    float4 _117_m10;
    float _117_m11;
    float _117_m12;
    float _Smoothness;
    float _117_m14;
    float _BumpScale;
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
    float4 _378_m6;
    float4 _378_m7;
    float4 _MainLightShadowParams;
    float4 _378_m9;
    float4 _378_m10;
    float4 _378_m11;
    float4 _378_m12;
    float4 _378_m13;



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


    float4 _1157_m2;


    float4 _1157_m5;
    float4 _1157_m6[2];
    float4 _1157_m7;

    float4 _1157_m9;
    float4 _1157_m10;
    float4 _1157_m11;
    float4 _1157_m12;
    float4 _1157_m13;
    float4 _1157_m14;
    float4 _1157_m15;
    float4 _1157_m16;
    float4 _1157_m17;
    float4 _1157_m18;
    float4 _1157_m19;







    float4 _1157_m27;
    float4 _1157_m28;
    float4 _1157_m29[4];
    float4 _1157_m30[4];
    float4 _1157_m31;
    float4 _1157_m32;
    float4 _1157_m33;


ByteAddressBuffer _AntiLeakData;
ByteAddressBuffer _SkyPrecomputedDirections;

    float4 _AdditionalLightsPosition[32];
    float4 _AdditionalLightsColor[32];
    float4 _AdditionalLightsAttenuation[32];
    float4 _AdditionalLightsSpotDir[32];
    float4 _3040_m4[32];
    float _3040_m5[32];



    float4 urp_ZBins[1024];



    float4 urp_Tiles[1024];


Texture2D<float4> _BaseMap;
SamplerState sampler_BaseMap;
Texture2D<float4> _MaskMap;
SamplerState sampler_MaskMap;
Texture2D<float4> _BumpMap;
SamplerState sampler_BumpMap;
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
static float4 vs_TEXCOORD3;
static float4 _4752;

struct SPIRV_Cross_Input
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD2 : TEXCOORD2;
    float4 vs_TEXCOORD3 : TEXCOORD3;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 _4752 : SV_Target0;
};

static float4 _74;
static float4 _103;
static float3 _125;
static float _133;
static float3 _139;
static float2 _163;
static float _184;
static float3 _197;
static bool _218;
static float4 _223;
static float _235;
static float3 _250;
static float4 _274;
static float4 _302;
static float _359;
static float3 _372;
static float3 _384;
static float3 _391;
static float3 _399;
static float4 _407;
static bool4 _426;
static float4 _448;
static float _475;
static uint _485;
static int _489;
static int _532;
static int _539;
static bool _547;
static float _581;
static float3 _607;
static bool _673;
static bool3 _725;
static float4 _764;
static uint3 _775;
static uint4 _829;
static uint4 _837;
static uint4 _886;
static int3 _900;
static int _950;
static uint _1002;
static float _1011;
static bool _1119;
static uint _1126;
static int _1129;
static int4 _1177;
static uint3 _1192;
static float3 _1308;
static float4 _1349;
static float4 _1356;
static bool2 _1365;
static float4 _1376;
static bool _1418;
static float3 _1423;
static uint4 _1460;
static uint3 _1482;
static float3 _1488;
static int4 _1491;
static float4 _1496;
static uint4 _1531;
static uint4 _1538;
static uint4 _1573;
static float4 _1577;
static int3 _1582;
static float4 _1588;
static float _1633;
static int3 _1644;
static float3 _1699;
static float3 _1711;
static float3 _1717;
static float3 _1723;
static bool2 _1733;
static float4 _1818;
static float4 _1829;
static float4 _1841;
static int _2086;
static float _2112;
static float3 _2233;
static float _2260;
static uint4 _2280;
static uint4 _2475;
static float4 _2564;
static float3 _2574;
static bool3 _2651;
static float _2659;
static bool _2663;
static float3 _2838;
static int _2915;
static float _2953;
static float _2977;
static float _2985;
static float _3000;
static float2 _3004;
static uint _3012;
static float _3069;
static uint3 _3265;
static float _3306;
static float _3310;
static uint _3327;
static uint _3330;
static int _3336;
static int _3348;
static uint _3354;
static int3 _3357;
static int2 _3374;
static int3 _3391;
static int _3449;
static uint _3450;
static int _3460;
static uint _3462;
static uint4 _3490;
static int4 _3503;
static int2 _3533;
static int4 _3550;
static int2 _3553;
static int _3574;
static int _3643;
static int _3675;
static float3 _3911;
static float _3947;
static bool _3972;
static float _4018;
static float _4024;
static float _4029;
static float _4073;
static float _4091;
static float _4141;
static float4 _4238;
static bool _4282;
static bool _4335;
static float4 _4345;
static float4 _4610;
static bool _4780;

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
    _163 = RecoveredNormalPacking(lerp(_BumpMap.SampleBias(sampler_BumpMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightBumpMap.SampleBias(sampler_BumpMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix)).yw;
    float2 _181 = (_163.yx * 2.0f.xx) + (-1.0f).xx;
    _139 = float3(_181.x, _181.y, _139.z);
    _184 = dot(_139.xy, _139.xy);
    _184 = min(_184, 1.0f);
    _184 = (-_184) + 1.0f;
    _184 = sqrt(_184);
    _197.z = max(_184, 1.000000016862383526387164645044e-16f);
    float2 _214 = _139.xy * float2(float2(_BumpScale, _BumpScale));
    _197 = float3(_214.x, _214.y, _197.z);
    _218 = unity_OrthoParams.w == 0.0f;
    float3 _232 = (-vs_TEXCOORD1) + _WorldSpaceCameraPos;
    _223 = float4(_232.x, _232.y, _232.z, _223.w);
    _235 = dot(_223.xyz, _223.xyz);
    _235 = rsqrt(_235);
    float3 _247 = _235.xxx * _223.xyz;
    _223 = float4(_247.x, _247.y, _247.z, _223.w);
    _250.x = unity_MatrixV[0].z;
    _250.y = unity_MatrixV[1].z;
    _250.z = unity_MatrixV[2].z;
    float3 _266;
    if (_218)
    {
        _266 = _223.xyz;
    }
    else
    {
        _266 = _250;
    }
    _139 = _266;
    float3 _281 = vs_TEXCOORD2.zxy * vs_TEXCOORD3.yzx;
    _274 = float4(_281.x, _281.y, _281.z, _274.w);
    float3 _292 = (vs_TEXCOORD2.yzx * vs_TEXCOORD3.zxy) + (-_274.xyz);
    _274 = float4(_292.x, _292.y, _292.z, _274.w);
    float3 _299 = _274.xzy * vs_TEXCOORD3.www;
    _274 = float4(_299.x, _299.y, _299.z, _274.w);
    _302.x = vs_TEXCOORD3.x;
    _302.y = _274.x;
    _302.z = vs_TEXCOORD2.x;
    _223.x = dot(_197, _302.xyz);
    _302.x = vs_TEXCOORD3.y;
    _302.y = _274.z;
    _302.z = vs_TEXCOORD2.y;
    _223.y = dot(_197, _302.xyz);
    _274.x = vs_TEXCOORD3.z;
    _274.z = vs_TEXCOORD2.z;
    _223.z = dot(_197, _274.xyz);
    _235 = dot(_223.xyz, _223.xyz);
    _235 = max(_235, 1.1754943508222875079687365372222e-38f);
    _235 = rsqrt(_235);
    float3 _356 = _235.xxx * _223.xyz;
    _223 = float4(_356.x, _356.y, _356.z, _223.w);
    _359 = dot(_139, _139);
    _359 = max(_359, 6.103515625e-05f);
    _359 = rsqrt(_359);
    _197 = _359.xxx * _139;
    _372 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres0.xyz);
    _384 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres1.xyz);
    _391 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres2.xyz);
    _399 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres3.xyz);
    _407.x = dot(_372, _372);
    _407.y = dot(_384, _384);
    _407.z = dot(_391, _391);
    _407.w = dot(_399, _399);
    _426 = bool4(_407.x < _CascadeShadowSplitSphereRadii.x, _407.y < _CascadeShadowSplitSphereRadii.y, _407.z < _CascadeShadowSplitSphereRadii.z, _407.w < _CascadeShadowSplitSphereRadii.w);
    _302.x = float(_426.x);
    _302.y = float(_426.y);
    _302.z = float(_426.z);
    _302.w = float(_426.w);
    _448.x = _426.x ? (-1.0f) : (-0.0f);
    _448.y = _426.y ? (-1.0f) : (-0.0f);
    _448.z = _426.z ? (-1.0f) : (-0.0f);
    float3 _466 = _302.yzw + _448.xyz;
    _448 = float4(_466.x, _466.y, _466.z, _448.w);
    float3 _472 = max(_448.xyz, 0.0f.xxx);
    _302 = float4(_302.x, _472.x, _472.y, _472.z);
    _475 = dot(_302, float4(4.0f, 3.0f, 2.0f, 1.0f));
    _475 = (-_475) + 4.0f;
    _485 = uint(_475);
    _489 = int(_485) << 2;
    _372 = vs_TEXCOORD1.yyy * _MainLightWorldToShadow[_489 + 1].xyz;
    _372 = (_MainLightWorldToShadow[_489].xyz * vs_TEXCOORD1.xxx) + _372;
    _372 = (_MainLightWorldToShadow[_489 + 2].xyz * vs_TEXCOORD1.zzz) + _372;
    _372 += _MainLightWorldToShadow[_489 + 3].xyz;
    _489 = _531;
    _532 = max(_527, _533);
    _532 = int(uint(_532) & 1u);
    _539 = 0 - _532;
    _489 = (_489 != 0) ? _539 : _532;
    _547 = 0 < _489;
    float2 _552;
    if (_547)
    {
        _552 = _ScaledScreenParams.yx;
    }
    else
    {
        _552 = _ScaledScreenParams.xy;
    }
    _384 = float3(_552.x, _552.y, _384.z);
    float2 _571 = 1.0f.xx / float2(_384.xy);
    _384 = float3(_571.x, _571.y, _384.z);
    float2 _578 = _384.xy * _57.xy;
    _384 = float3(_578.x, _578.y, _384.z);
    _581 = (_384.y * _ScaleBiasRt.x) + _ScaleBiasRt.y;
    _384.z = (-_581) + 1.0f;
    if (_EnableProbeVolumes != 0u)
    {
        _581 = trunc(_FrameIndex_Weights.x);
        float2 _616 = (_581.xx * float2(2.0829999446868896484375f, 4.867000102996826171875f)) + _57.xy;
        _607 = float3(_616.x, _607.y, _616.y);
        _581 = dot(_607.xz, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f));
        _581 = frac(_581);
        _581 *= 52.98291778564453125f;
        _581 = frac(_581);
        float2 _637 = _581.xx * float2(100.0f, 1000.0f);
        _607 = float3(_637.x, _607.y, _637.y);
        float2 _642 = frac(_607.xz);
        _607 = float3(_642.x, _607.y, _642.y);
        float2 _649 = _607.xz + (-0.5f).xx;
        _607 = float3(_649.x, _607.y, _649.y);
        _391 = _607.zzz * unity_MatrixInvV[0].xyz;
        _391 = (unity_MatrixInvV[1].xyz * _607.xxx) + _391;
        _391 = (_139 * _359.xxx) + _391;
        _673 = 0.0f < _MinEntryPos_Noise.w;
        _581 *= _MinEntryPos_Noise.w;
        _391 = (_581.xxx * _391) + vs_TEXCOORD1;
        float3 _688;
        if (_673)
        {
            _688 = _391;
        }
        else
        {
            _688 = vs_TEXCOORD1;
        }
        _391 = _688;
        _391 += (-_Offset_LayerCount.xyz);
        _391 = (_223.xyz * _Biases_NormalizationClamp.xxx) + _391;
        _391 = (_197 * _Biases_NormalizationClamp.yyy) + _391;
        _399 = _391 * _MaxLoadedCellInEntries_RcpIndirectionEntryDim.www;
        _399 = floor(_399);
        _725 = bool4(_399.xyzx.x >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.x, _399.xyzx.y >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.y, _399.xyzx.z >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.z, _399.xyzx.w >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.w).xyz;
        _547 = _725.y && _725.x;
        _547 = _725.z && _547;
        _725 = bool4(_MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.x >= _399.xyzx.x, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.y >= _399.xyzx.y, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.z >= _399.xyzx.z, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.w >= _399.xyzx.w).xyz;
        _673 = _725.y && _725.x;
        _673 = _725.z && _673;
        _547 = _547 && _673;
        if (_547)
        {
            float3 _770 = _399 + (-_MinEntryPos_Noise.xyz);
            _764 = float4(_770.x, _770.y, _770.z, _764.w);
            _775 = uint3(_764.xyz);
            _489 = (int(_775.y) * int(_EntryCount_X_XY_LeakReduction.x)) + int(_775.x);
            _489 = (int(_775.z) * int(_EntryCount_X_XY_LeakReduction.y)) + _489;
            _775 = uint3(_APVResCellIndices.Load(_489 * 12 + 0), _APVResCellIndices.Load(_489 * 12 + 4), _APVResCellIndices.Load(_489 * 12 + 8));
            _485 = _775.x >> 29u;
            _581 = float(_485);
            _581 *= 1.58496248722076416015625f;
            _581 = exp2(_581);
            _581 = round(_581);
            uint3 _834 = _775 & uint3(536870911u, 1023u, 1023u);
            _829 = uint4(_834.x, _834.y, _834.z, _829.w);
            uint _838 = _775.y;
            int _841 = 10;
            int _842 = 10;
            uint _844 = _775.z;
            int _847 = 10;
            int _848 = 10;
            uint _851 = _775.z;
            int _854 = 20;
            int _855 = 10;
            uint _857 = _775.y;
            int _860 = 20;
            int _861 = 10;
            _837 = uint4(_14(_838, _841, _842), _14(_844, _847, _848), _14(_851, _854, _855), _14(_857, _860, _861));
            _673 = int(_775.x) != (-1);
            _399 = ((-_399) * _MinLoadedCellInEntries_IndirectionEntryDim.www) + _391;
            _581 *= _PoolDim_MinBrickSize.w;
            _399 /= _581.xxx;
            _399 = floor(_399);
            uint3 _888 = uint3(_399);
            _886 = uint4(_888.x, _888.y, _888.z, _886.w);
            uint3 _895 = min(_886.xyz, uint3(26u, 26u, 26u));
            _886 = uint4(_895.x, _895.y, _895.z, _886.w);
            _900.x = 0 - int(_829.y);
            int2 _912 = int2(0, 0) - int2(_837.xw);
            _900 = int3(_900.x, _912.x, _912.y);
            uint3 _919 = _886.xyz + uint3(_900);
            _886 = uint4(_919.x, _919.y, _919.z, _886.w);
            _837.x = _829.z;
            _725 = bool4(_886.xyzx.x < _837.xyzx.x, _886.xyzx.y < _837.xyzx.y, _886.xyzx.z < _837.xyzx.z, _886.xyzx.w < _837.xyzx.w).xyz;
            _547 = _725.y && _725.x;
            _547 = _725.z && _547;
            if (_547)
            {
                _489 = int(_837.y) * int(_829.z);
                _950 = (int(_886.x) * int(_837.y)) + int(_886.y);
                _489 = (int(_886.z) * _489) + _950;
                _489 = (int(_829.x) * 243) + _489;
                _485 = _APVResIndex.Load(_489 * 4 + 0);
            }
            else
            {
                _485 = 4294967295u;
            }
            _485 = _673 ? _485 : 4294967295u;
        }
        else
        {
            _485 = 4294967295u;
        }
        _532 = int((int(_485) != (-1)) ? 4294967295u : 0u);
        _950 = ~_532;
        if (_532 != 0)
        {
            _1002 = _485 >> 28u;
            _485 &= 268435455u;
            _581 = float(_485);
            _1011 = _581 * _RcpPoolDim_XY.w;
            _399.z = floor(_1011);
            _1011 = _PoolDim_MinBrickSize.y * _PoolDim_MinBrickSize.x;
            _581 = ((-_399.z) * _1011) + _581;
            _1011 = _581 * _RcpPoolDim_XY.x;
            _399.y = floor(_1011);
            _581 = ((-_399.y) * _PoolDim_MinBrickSize.x) + _581;
            _399.x = floor(_581);
            _581 = float(_1002);
            _581 *= 1.58496248722076416015625f;
            _581 = exp2(_581);
            _581 *= _PoolDim_MinBrickSize.w;
            _391 /= _581.xxx;
            _391 = frac(_391);
            _399 += 0.5f.xxx;
            _391 = (_391 * 3.0f.xxx) + _399;
            _391 *= _RcpPoolDim_XY.xyz;
            _547 = int(_EntryCount_X_XY_LeakReduction.z) == 2;
            if (_547)
            {
                _399 = (_391 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                float3 _1095 = frac(_399.yzx);
                _764 = float4(_1095.x, _1095.y, _1095.z, _764.w);
                uint3 _1100 = uint3(int3(_399));
                _837 = uint4(_1100.x, _1100.y, _1100.z, _837.w);
                _837.w = 0u;
                _581 = _APVResValidity.Load(int4(int3(_837.xyz), int(_837.w))).x;
                _1002 = uint(_Offset_LayerCount.w);
                _1119 = int(_1002) == 1;
                _1011 = _581 * 255.0f;
                _1126 = uint(_1011);
                _1129 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                _1129 = int(uint(_1129) | _ProbeVolumeLayerMask.z);
                _1129 = int(uint(_1129) | _ProbeVolumeLayerMask.w);
                _1129 = int(uint(_1129) & asuint(unity_RenderingLayer.x));
                float _1166;
                if (_1129 != 0)
                {
                    _1166 = unity_RenderingLayer.x;
                }
                else
                {
                    _1166 = asfloat(-1);
                }
                _399.x = _1166;
                _1177 = int4(asuint(_399.xxxx) & _ProbeVolumeLayerMask);
                _399.x = (_1177.x != 0) ? _581 : 0.0f;
                _1192 = asuint(_581.xxx) >> uint3(8u, 16u, 24u);
                _581 = asfloat(_1192.x | asuint(_399.x));
                float _1211;
                if (_1177.y != 0)
                {
                    _1211 = _581;
                }
                else
                {
                    _1211 = _399.x;
                }
                _581 = _1211;
                _399.x = asfloat(_1192.y | asuint(_581));
                float _1229;
                if (_1177.z != 0)
                {
                    _1229 = _399.x;
                }
                else
                {
                    _1229 = _581;
                }
                _581 = _1229;
                _399.x = asfloat(_1192.z | asuint(_581));
                float _1247;
                if (_1177.w != 0)
                {
                    _1247 = _399.x;
                }
                else
                {
                    _1247 = _581;
                }
                _581 = _1247;
                _485 = asuint(_581) & 255u;
                _485 = _1119 ? _1126 : _485;
                _1002 = _AntiLeakData.Load(_485 * 4 + 0);
                _837 = _1002.xxxx & uint4(4u, 2u, 32u, 16u);
                _407 = float4(_837);
                _407 = min(_407, 1.0f.xxxx);
                float2 _1290 = (_407.yw * _764.zx) + (-_764.zx);
                _399 = float3(_1290.x, _1290.y, _399.z);
                float2 _1297 = _407.xz + _399.xy;
                _399 = float3(_1297.x, _1297.y, _399.z);
                uint2 _1305 = _1002.xx & uint2(256u, 128u);
                _829 = uint4(_1305.x, _1305.y, _829.z, _829.w);
                float2 _1311 = float2(_829.xy);
                _1308 = float3(_1311.x, _1311.y, _1308.z);
                float2 _1316 = min(_1308.xy, 1.0f.xx);
                _1308 = float3(_1316.x, _1316.y, _1308.z);
                _1011 = (_1308.y * _764.y) + (-_764.y);
                _399.z = _1011 + _1308.x;
                _399 = (_399 * _RcpPoolDim_XY.xyz) + _391;
                _407 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _399, 0.0f).wxyz;
                _1349 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _399, 0.0f);
                _1356 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _399, 0.0f);
                _1365 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                if (_1365.x)
                {
                    _1376 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _399, 0.0f);
                }
                else
                {
                    _1376.x = 0.0f;
                    _1376.y = 0.0f;
                    _1376.z = 0.0f;
                    _1376.w = 0.0f;
                }
                if (_1365.y)
                {
                    _399 = (_399 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _1400 = uint3(int3(_399));
                    _886 = uint4(_1400.x, _1400.y, _1400.z, _886.w);
                    _886.w = 0u;
                    _1011 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_886.xyz), int(_886.w))).x;
                    _1011 *= 255.0f;
                    _1126 = uint(_1011);
                    _1418 = int(_1126) == 255;
                    _1423 = float3(asfloat(_SkyPrecomputedDirections.Load(_1126 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_1126 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_1126 * 12 + 8)));
                    float3 _1444;
                    if (_1418)
                    {
                        _1444 = 0.0f.xxx;
                    }
                    else
                    {
                        _1444 = _1423;
                    }
                    _399 = _1444;
                }
                else
                {
                    _399.x = 0.0f;
                    _399.y = 0.0f;
                    _399.z = 0.0f;
                }
                _547 = int(_485) != 255;
                if (_547)
                {
                    uint _1462 = _1002;
                    int _1463 = 1;
                    int _1464 = 2;
                    uint _1467 = _1002;
                    int _1468 = 4;
                    int _1469 = 2;
                    uint _1472 = _1002;
                    int _1473 = 7;
                    int _1474 = 2;
                    uint _1477 = _1002;
                    int _1478 = 10;
                    int _1479 = 2;
                    _1460 = uint4(_14(_1462, _1463, _1464), _14(_1467, _1468, _1469), _14(_1472, _1473, _1474), _14(_1477, _1478, _1479));
                    _1482 = _1002.xxx & uint3(1u, 8u, 64u);
                    _1488 = float3(_1482);
                    _1491 = int4(_1460) + int4(-1, -1, -1, -1);
                    _1496 = float4(_1491);
                    _581 = (_1496.x * _764.z) + _1488.x;
                    float2 _1509 = min(_1488.yz, 1.0f.xx);
                    _1488 = float3(_1509.x, _1509.y, _1488.z);
                    float2 _1519 = (_1496.yz * _764.xy) + _1488.xy;
                    _1488 = float3(_1519.x, _1519.y, _1488.z);
                    _581 *= _1488.x;
                    _1496.x = _1488.y * _581;
                    _1531 = _1002.xxxx >> uint4(9u, 9u, 18u, 18u);
                    uint _1541 = _1002;
                    int _1542 = 13;
                    int _1543 = 2;
                    uint _1547 = _1002;
                    int _1548 = 16;
                    int _1549 = 2;
                    uint _1552 = _1002;
                    int _1553 = 9;
                    int _1554 = 1;
                    uint _1558 = _1002;
                    int _1559 = 19;
                    int _1560 = 2;
                    _1538 = uint4(_14(_1541, _1542, _1543), _14(_1547, _1548, _1549), _14(_1552, _1553, _1554), _14(_1558, _1559, _1560));
                    _1011 = float(_1538.z);
                    _1011 = (_1496.w * _764.z) + _1011;
                    _1573 = _1531 & uint4(8u, 64u, 8u, 64u);
                    _1577 = float4(_1573);
                    _1577 = min(_1577, 1.0f.xxxx);
                    _1582 = int3(_1538.xyw) + int3(-1, -1, -1);
                    float3 _1590 = float3(_1582);
                    _1588 = float4(_1590.x, _1590.y, _1590.z, _1588.w);
                    float2 _1600 = (_1588.xy * _764.xy) + _1577.xy;
                    _1488 = float3(_1600.x, _1488.y, _1600.y);
                    _1011 *= _1488.x;
                    _1496.y = _1488.z * _1011;
                    uint _1614 = _1002;
                    int _1615 = 22;
                    int _1616 = 2;
                    uint _1620 = _1002;
                    int _1621 = 25;
                    int _1622 = 2;
                    uint _1626 = _1002;
                    int _1627 = 18;
                    int _1628 = 1;
                    uint3 _1630 = uint3(_14(_1614, _1615, _1616), _14(_1620, _1621, _1622), _14(_1626, _1627, _1628));
                    _1538 = uint4(_1630.x, _1630.y, _1538.z, _1630.z);
                    _1633 = float(_1538.w);
                    _1633 = (_1588.z * _764.z) + _1633;
                    int2 _1649 = int2(_1538.xy) + int2(-1, -1);
                    _1644 = int3(_1649.x, _1644.y, _1649.y);
                    float2 _1654 = float2(_1644.xz);
                    _1488 = float3(_1654.x, _1488.y, _1654.y);
                    float2 _1664 = (_1488.xz * _764.xy) + _1577.zw;
                    _1488 = float3(_1664.x, _1488.y, _1664.y);
                    _1633 *= _1488.x;
                    _1496.z = _1488.z * _1633;
                    _581 = (_581 * _1488.y) + _1496.y;
                    _581 = (_1633 * _1488.z) + _581;
                    _581 = max(_581, 9.9999997473787516355514526367188e-05f);
                    _581 = 1.0f / _581;
                    _1488 = _581.xxx * _1496.xyz;
                    _1699 = _407.yzw * _1488.xxx;
                    _407.y = _1349.w;
                    _407.z = _1356.w;
                    _1711 = _1488.xxx * _407.xyz;
                    _1717 = _1349.xyz * _1488.xxx;
                    _1723 = _1356.xyz * _1488.xxx;
                    _1376 = _1488.xxxx * _1376;
                    _1733 = bool4(_1488.yzyy.x != 0.0f.xxxx.x, _1488.yzyy.y != 0.0f.xxxx.y, _1488.yzyy.z != 0.0f.xxxx.z, _1488.yzyy.w != 0.0f.xxxx.w).xy;
                    if (_1733.x)
                    {
                        _1538 = _1531.yyyy & uint4(4u, 2u, 32u, 16u);
                        _1588 = float4(_1538);
                        _1588 = min(_1588, 1.0f.xxxx);
                        float2 _1757 = (_1588.yw * _764.zx) + (-_764.zx);
                        _1496 = float4(_1757.x, _1496.y, _1757.y, _1496.w);
                        float2 _1764 = _1496.xz + _1588.xz;
                        _1588 = float4(_1764.x, _1764.y, _1588.z, _1588.w);
                        uint2 _1769 = _1531.yy & uint2(256u, 128u);
                        _1460 = uint4(_1769.x, _1460.y, _1769.y, _1460.w);
                        float2 _1774 = float2(_1460.xz);
                        _1496 = float4(_1774.x, _1496.y, _1774.y, _1496.w);
                        float2 _1779 = min(_1496.xz, 1.0f.xx);
                        _1496 = float4(_1779.x, _1496.y, _1779.y, _1496.w);
                        _581 = (_1496.z * _764.y) + (-_764.y);
                        _1588.z = _581 + _1496.x;
                        float3 _1803 = (_1588.xyz * _RcpPoolDim_XY.xyz) + _391;
                        _1496 = float4(_1803.x, _1496.y, _1803.y, _1803.z);
                        _1588 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1496.xzw, 0.0f);
                        _1577 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1496.xzw, 0.0f);
                        _1818 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1496.xzw, 0.0f);
                        if (_1365.x)
                        {
                            _1829 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1496.xzw, 0.0f);
                        }
                        else
                        {
                            _1829.x = 0.0f;
                            _1829.y = 0.0f;
                            _1829.z = 0.0f;
                            _1829.w = 0.0f;
                        }
                        _1841.x = _1588.w;
                        _1841.y = _1577.w;
                        _1841.z = _1818.w;
                        _1699 = (_1588.xyz * _1488.yyy) + _1699;
                        _1711 = (_1841.xyz * _1488.yyy) + _1711;
                        _1717 = (_1577.xyz * _1488.yyy) + _1717;
                        _1723 = (_1818.xyz * _1488.yyy) + _1723;
                        _1376 = (_1829 * _1488.yyyy) + _1376;
                    }
                    if (_1733.y)
                    {
                        _1460 = _1531.wwww & uint4(4u, 2u, 32u, 16u);
                        _1496 = float4(_1460);
                        _1496 = min(_1496, 1.0f.xxxx);
                        float2 _1904 = (_1496.yw * _764.zx) + (-_764.zx);
                        _764 = float4(_1904.x, _764.y, _1904.y, _764.w);
                        float2 _1911 = _764.xz + _1496.xz;
                        _1496 = float4(_1911.x, _1911.y, _1496.z, _1496.w);
                        uint2 _1916 = _1531.ww & uint2(256u, 128u);
                        _775 = uint3(_1916.x, _775.y, _1916.y);
                        float2 _1921 = float2(_775.xz);
                        _764 = float4(_1921.x, _764.y, _1921.y, _764.w);
                        float2 _1926 = min(_764.xz, 1.0f.xx);
                        _764 = float4(_1926.x, _764.y, _1926.y, _764.w);
                        _581 = (_764.z * _764.y) + (-_764.y);
                        _1496.z = _581 + _764.x;
                        float3 _1950 = (_1496.xyz * _RcpPoolDim_XY.xyz) + _391;
                        _764 = float4(_1950.x, _1950.y, _1950.z, _764.w);
                        _1496 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _764.xyz, 0.0f);
                        _1841 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _764.xyz, 0.0f);
                        _1588 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _764.xyz, 0.0f);
                        if (_1365.x)
                        {
                            _764 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _764.xyz, 0.0f);
                        }
                        else
                        {
                            _764.x = 0.0f;
                            _764.y = 0.0f;
                            _764.z = 0.0f;
                            _764.w = 0.0f;
                        }
                        _1308.x = _1496.w;
                        _1308.y = _1841.w;
                        _1308.z = _1588.w;
                        _1699 = (_1496.xyz * _1488.zzz) + _1699;
                        _1711 = (_1308 * _1488.zzz) + _1711;
                        _1717 = (_1841.xyz * _1488.zzz) + _1717;
                        _1723 = (_1588.xyz * _1488.zzz) + _1723;
                        _1376 = (_764 * _1488.zzzz) + _1376;
                    }
                }
                else
                {
                    _1699 = _407.yzw;
                    _1711.x = _407.x;
                    _1711.y = _1349.w;
                    _1711.z = _1356.w;
                    _1717 = _1349.xyz;
                    _1723 = _1356.xyz;
                }
            }
            else
            {
                _547 = int(_EntryCount_X_XY_LeakReduction.z) == 1;
                if (_547)
                {
                    float3 _2057 = (_391 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    _764 = float4(_2057.x, _2057.y, _2057.z, _764.w);
                    uint3 _2063 = uint3(int3(_764.xyz));
                    _837 = uint4(_2063.x, _2063.y, _2063.z, _837.w);
                    _837.w = 0u;
                    _581 = _APVResValidity.Load(int4(int3(_837.xyz), int(_837.w))).x;
                    _1002 = uint(_Offset_LayerCount.w);
                    _1119 = int(_1002) == 1;
                    _1011 = _581 * 255.0f;
                    _1126 = uint(_1011);
                    _2086 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                    _2086 = int(uint(_2086) | _ProbeVolumeLayerMask.z);
                    _2086 = int(uint(_2086) | _ProbeVolumeLayerMask.w);
                    _2086 = int(uint(_2086) & asuint(unity_RenderingLayer.x));
                    float _2115;
                    if (_2086 != 0)
                    {
                        _2115 = unity_RenderingLayer.x;
                    }
                    else
                    {
                        _2115 = asfloat(-1);
                    }
                    _2112 = _2115;
                    _1177 = int4(asuint(_2112.xxxx) & _ProbeVolumeLayerMask);
                    _2112 = (_1177.x != 0) ? _581 : 0.0f;
                    uint3 _2138 = asuint(_581.xxx) >> uint3(8u, 16u, 24u);
                    _829 = uint4(_2138.x, _2138.y, _2138.z, _829.w);
                    _581 = asfloat(asuint(_2112) | _829.x);
                    _581 = (_1177.y != 0) ? _581 : _2112;
                    _2112 = asfloat(_829.y | asuint(_581));
                    _581 = (_1177.z != 0) ? _2112 : _581;
                    _2112 = asfloat(_829.z | asuint(_581));
                    _581 = (_1177.w != 0) ? _2112 : _581;
                    _485 = asuint(_581) & 255u;
                    _485 = _1119 ? _1126 : _485;
                    _1119 = int(_485) != 255;
                    if (_1119)
                    {
                        float3 _2192 = frac(_764.xyz);
                        _764 = float4(_2192.x, _2192.y, _2192.z, _764.w);
                        _1308 = (-_764.xyz) + 1.0f.xxx;
                        _1633 = _1308.y * _1308.x;
                        _1011 = _1308.z * _1633;
                        _837 = _485.xxxx & uint4(1u, 2u, 4u, 8u);
                        _475 = float(int(_837.x));
                        _1349 = _764.xxyy * _1308.yyxx;
                        _1356 = _1308.zzzz * _1349.yyww;
                        uint3 _2230 = min(_837.yzw, uint3(1u, 1u, 1u));
                        _829 = uint4(_2230.x, _2230.y, _829.z, _2230.z);
                        _2233 = float3(int3(_829.xyw));
                        _407 = _1356 * _2233.xxyy;
                        _1011 = (_1011 * _475) + _407.y;
                        _1011 = (_1356.w * _2233.y) + _1011;
                        _2112 = _764.y * _764.x;
                        _2260 = _1308.z * _2112;
                        _1308.x = _2233.z * _2260;
                        _1011 = (_2260 * _2233.z) + _1011;
                        _1633 = _764.z * _1633;
                        _2280 = _485.xxxx & uint4(16u, 32u, 64u, 128u);
                        _2280 = min(_2280, uint4(1u, 1u, 1u, 1u));
                        _448 = float4(int4(_2280));
                        _581 = _1633 * _448.x;
                        _1633 = (_1633 * _448.x) + _1011;
                        _1349 = _764.zzzz * _1349;
                        _1496 = _448.yyzz * _1349;
                        _1633 = (_1349.y * _448.y) + _1633;
                        _1633 = (_1349.w * _448.z) + _1633;
                        _1011 = _764.z * _2112;
                        _2112 = _448.w * _1011;
                        _1633 = (_1011 * _448.w) + _1633;
                        _1633 = max(_1633, 9.9999997473787516355514526367188e-05f);
                        _1633 = 1.0f / _1633;
                        _407 *= _1633.xxxx;
                        float3 _2352 = (_407.xyy * float3(1.0f, 0.0f, 0.0f)) + (-_764.xyz);
                        _764 = float4(_2352.x, _2352.y, _2352.z, _764.w);
                        float3 _2361 = (_407.zwz * float3(0.0f, 1.0f, 0.0f)) + _764.xyz;
                        _764 = float4(_2361.x, _2361.y, _2361.z, _764.w);
                        _1011 = _1633 * _1308.x;
                        float3 _2374 = (_1011.xxx * float3(1.0f, 1.0f, 0.0f)) + _764.xyz;
                        _764 = float4(_2374.x, _2374.y, _2374.z, _764.w);
                        _581 *= _1633;
                        float3 _2386 = (_581.xxx * float3(0.0f, 0.0f, 1.0f)) + _764.xyz;
                        _764 = float4(_2386.x, _2386.y, _2386.z, _764.w);
                        _407 = _1633.xxxx * _1496;
                        float3 _2399 = (_407.xyx * float3(1.0f, 0.0f, 1.0f)) + _764.xyz;
                        _764 = float4(_2399.x, _2399.y, _2399.z, _764.w);
                        float3 _2408 = (_407.zww * float3(0.0f, 1.0f, 1.0f)) + _764.xyz;
                        _764 = float4(_2408.x, _2408.y, _2408.z, _764.w);
                        float3 _2418 = (_2112.xxx * _1633.xxx) + _764.xyz;
                        _764 = float4(_2418.x, _2418.y, _2418.z, _764.w);
                        _391 = (_764.xyz * _RcpPoolDim_XY.xyz) + _391;
                    }
                }
                _407 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _391, 0.0f);
                _1349 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _391, 0.0f);
                _1356 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _391, 0.0f);
                bool2 _2448 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                _725 = bool3(_2448.x, _2448.y, _725.z);
                if (_725.x)
                {
                    _1376 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _391, 0.0f);
                }
                else
                {
                    _1376.x = 0.0f;
                    _1376.y = 0.0f;
                    _1376.z = 0.0f;
                    _1376.w = 0.0f;
                }
                if (_725.y)
                {
                    _391 = (_391 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _2478 = uint3(int3(_391));
                    _2475 = uint4(_2478.x, _2478.y, _2478.z, _2475.w);
                    _2475.w = 0u;
                    _581 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_2475.xyz), int(_2475.w))).x;
                    _581 *= 255.0f;
                    _485 = uint(_581);
                    _1119 = int(_485) == 255;
                    _391 = float3(asfloat(_SkyPrecomputedDirections.Load(_485 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_485 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_485 * 12 + 8)));
                    float3 _2512;
                    if (_1119)
                    {
                        _2512 = 0.0f.xxx;
                    }
                    else
                    {
                        _2512 = _391;
                    }
                    _399 = _2512;
                }
                else
                {
                    _399.x = 0.0f;
                    _399.y = 0.0f;
                    _399.z = 0.0f;
                }
                _1699 = _407.xyz;
                _1711.x = _407.w;
                _1711.y = _1349.w;
                _1711.z = _1356.w;
                _1717 = _1349.xyz;
                _1723 = _1356.xyz;
            }
        }
        else
        {
            _1699.x = 0.0f;
            _1699.y = 0.0f;
            _1699.z = 0.0f;
            _1711.x = 0.0f;
            _1711.y = 0.0f;
            _1711.z = 0.0f;
            _1717.x = 0.0f;
            _1717.y = 0.0f;
            _1717.z = 0.0f;
            _1723.x = 0.0f;
            _1723.y = 0.0f;
            _1723.z = 0.0f;
            _1376.x = 0.0f;
            _1376.y = 0.0f;
            _1376.z = 0.0f;
            _1376.w = 0.0f;
            _399.x = 0.0f;
            _399.y = 0.0f;
            _399.z = 0.0f;
        }
        _547 = _950 != (-1);
        if (_547)
        {
            _2233 = _1711 + (-0.5f).xxx;
            float3 _2567 = _1699 * 4.0f.xxx;
            _2564 = float4(_2567.x, _2567.y, _2567.z, _2564.w);
            _2233 *= _2564.xxx;
            _2574 = _1717 + (-0.5f).xxx;
            float3 _2580 = _2564.yyy * _2574;
            _2564 = float4(_2580.x, _2580.y, _2564.z, _2580.z);
            _2574 = _1723 + (-0.5f).xxx;
            _2574 = _2564.zzz * _2574;
            float3 _2591;
            if (_532 != 0)
            {
                _2591 = _2233;
            }
            else
            {
                _2591 = _1711;
            }
            _1711 = _2591;
            float3 _2600;
            if (_532 != 0)
            {
                _2600 = _2564.xyw;
            }
            else
            {
                _2600 = _1717;
            }
            _1717 = _2600;
            float3 _2610;
            if (_532 != 0)
            {
                _2610 = _2574;
            }
            else
            {
                _2610 = _1723;
            }
            _1723 = _2610;
            _1711.x = dot(_1711, _223.xyz);
            _1711.y = dot(_1717, _223.xyz);
            _1711.z = dot(_1723, _223.xyz);
            _391 = _1699 + _1711;
            float3 _2639 = _223.xyz * 0.48860251903533935546875f.xxx;
            _407 = float4(_407.x, _2639.x, _2639.y, _2639.z);
            _407.x = 0.2820948064327239990234375f;
            _581 = dot(_407, _1376);
            _581 *= _FrameIndex_Weights.z;
            bool2 _2656 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zzww.x, 0.0f.xxxx.y < _FrameIndex_Weights.zzww.y, 0.0f.xxxx.z < _FrameIndex_Weights.zzww.z, 0.0f.xxxx.w < _FrameIndex_Weights.zzww.w).xz;
            _2651 = bool3(_2656.x, _2651.y, _2656.y);
            _2659 = dot(_399, _399);
            _2663 = _2659 < 0.20000000298023223876953125f;
            _2659 = rsqrt(_2659);
            _407 = _2659.xxxx * _399.xyzz;
            float4 _2675;
            if (_2663)
            {
                _2675 = _223.xyzz;
            }
            else
            {
                _2675 = _407;
            }
            _407 = _2675;
            float4 _2685;
            if (_2651.z)
            {
                _2685 = _407;
            }
            else
            {
                _2685 = _223.xyzz;
            }
            _407 = _2685;
            _1349 = float4(_407.xyw.x, _407.xyw.y, _407.xyw.z, _1349.w);
            _1349.w = 1.0f;
            _1699.x = dot(unity_SHAr, _1349);
            _1699.y = dot(unity_SHAg, _1349);
            _1699.z = dot(unity_SHAb, _1349);
            _274 = _407.ywzx * _407;
            _1711.x = dot(unity_SHBr, _274);
            _1711.y = dot(unity_SHBg, _274);
            _1711.z = dot(unity_SHBb, _274);
            _475 = _1349.y * _1349.y;
            _475 = (_1349.x * _1349.x) + (-_475);
            _1711 = (unity_SHC.xyz * _475.xxx) + _1711;
            _1699 += _1711;
            _399 = (_581.xxx * _1699) + _391;
            float3 _2768;
            if (_2651.x)
            {
                _2768 = _399;
            }
            else
            {
                _2768 = _391;
            }
            _391 = _2768;
            _391 *= _FrameIndex_Weights.yyy;
        }
        else
        {
            _223.w = 1.0f;
            _1699.x = dot(unity_SHAr, _223);
            _1699.y = dot(unity_SHAg, _223);
            _1699.z = dot(unity_SHAb, _223);
            _274 = _223.yzzx * _223.xyzz;
            _1711.x = dot(unity_SHBr, _274);
            _1711.y = dot(unity_SHBg, _274);
            _1711.z = dot(unity_SHBb, _274);
            _475 = _223.y * _223.y;
            _475 = (_223.x * _223.x) + (-_475);
            _1711 = (unity_SHC.xyz * _475.xxx) + _1711;
            _2838 = _1699 + _1711;
            _391 = _2838;
        }
        _1699 = _391;
    }
    else
    {
        _223.w = 1.0f;
        _1711.x = dot(unity_SHAr, _223);
        _1711.y = dot(unity_SHAg, _223);
        _1711.z = dot(unity_SHAb, _223);
        _274 = _223.yzzx * _223.xyzz;
        _1717.x = dot(unity_SHBr, _274);
        _1717.y = dot(unity_SHBg, _274);
        _1717.z = dot(unity_SHBb, _274);
        _475 = _223.y * _223.y;
        _475 = (_223.x * _223.x) + (-_475);
        _1717 = (unity_SHC.xyz * _475.xxx) + _1717;
        _1699 = _1711 + _1717;
    }
 _1699=RecoveredIrradiance(vs_TEXCOORD1,_223,_1699);

    _2838 = lerp(_ShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _2915 = int(_VirtualLightIndex);
    _399 = 1.0f.xxx + (-_VirtualLightColor[_2915]);
    _399 = (_ToggleIgnoreLightColor.xxx * _399) + _VirtualLightColor[_2915];
    _581 = dot(_223.xyz, _VirtualLightDir[_2915]);
    _2659 = dot(_223.xyz, _197);
    _2659 = clamp(_2659, 0.0f, 1.0f);
    _475 = ((-_103.x) * 0.959999978542327880859375f) + 0.959999978542327880859375f;
    _2953 = (_103.x * _Smoothness) + (-_475);
    _1711 = _125 * _475.xxx;
    _1717 = _125 + (-0.039999999105930328369140625f).xxx;
    _1717 = (_103.xxx * _1717) + 0.039999999105930328369140625f.xxx;
    _2977 = ((-_103.x) * _Smoothness) + 1.0f;
    _2985 = _2977 * _2977;
    _2985 = max(_2985, 0.0078125f);
    _1723.x = _2985 * _2985;
    _2953 += 1.0f;
    _2953 = clamp(_2953, 0.0f, 1.0f);
    _3000 = (_2985 * 4.0f) + 2.0f;
    _3004 = (_2985.xx * _2985.xx) + float2(-1.0f, 1.0f);
    _3012 = uint(_FPParams0.w);
    _1002 = min(_3012, 32u);
    _2233.x = 0.0f;
    _2233.y = 0.0f;
    _2233.z = 0.0f;
    for (uint _3021 = 0u; _3021 < _1002; _3021++)
    {
        float3 _3052 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[int(_3021)].www) + _AdditionalLightsPosition[int(_3021)].xyz;
        _764 = float4(_3052.x, _3052.y, _3052.z, _764.w);
        _2112 = dot(_764.xyz, _764.xyz);
        _2112 = max(_2112, 6.103515625e-05f);
        _2260 = rsqrt(_2112);
        _1308 = _2260.xxx * _764.xyz;
        _3069 = 1.0f / _2112;
        _2112 *= _AdditionalLightsAttenuation[int(_3021)].x;
        _2985 = ((-_2112) * _2112) + 1.0f;
        _2985 = max(_2985, 0.0f);
        _2985 *= _2985;
        _2112 = _3069 * _2985;
        _2985 = dot(_AdditionalLightsSpotDir[int(_3021)].xyz, _1308);
        _2985 = (_2985 * _AdditionalLightsAttenuation[int(_3021)].z) + _AdditionalLightsAttenuation[int(_3021)].w;
        _2985 = clamp(_2985, 0.0f, 1.0f);
        _2985 *= _2985;
        _2112 *= _2985;
        _2985 = dot(_223.xyz, _1308);
        _2985 = clamp(_2985, 0.0f, 1.0f);
        _2985 = _2112 * _2985;
        float3 _3133 = _2985.xxx * _AdditionalLightsColor[int(_3021)].xyz;
        _2564 = float4(_3133.x, _3133.y, _3133.z, _2564.w);
        float3 _3142 = (_764.xyz * _2260.xxx) + _197;
        _764 = float4(_3142.x, _3142.y, _3142.z, _764.w);
        _2112 = dot(_764.xyz, _764.xyz);
        _2112 = max(_2112, 1.1754943508222875079687365372222e-38f);
        _2112 = rsqrt(_2112);
        float3 _3158 = _2112.xxx * _764.xyz;
        _764 = float4(_3158.x, _3158.y, _3158.z, _764.w);
        _2112 = dot(_223.xyz, _764.xyz);
        _2112 = clamp(_2112, 0.0f, 1.0f);
        _764.x = dot(_1308, _764.xyz);
        _764.x = clamp(_764.x, 0.0f, 1.0f);
        _2112 *= _2112;
        _2112 = (_2112 * _3004.x) + 1.000010013580322265625f;
        _2985 = _764.x * _764.x;
        _2112 *= _2112;
        _764.x = max(_2985, 0.100000001490116119384765625f);
        _2112 *= _764.x;
        _2112 = _3000 * _2112;
        _2112 = _1723.x / _2112;
        _2985 = _2112 + (-6.103515625e-05f);
        _2985 = max(_2985, 0.0f);
        _2985 = min(_2985, 1000.0f);
        _2985 += (-_AdditionalLightThreshold);
        _2985 *= _AdditionalLightSharpness;
        _2985 = clamp(_2985, 0.0f, 1.0f);
        _2574 = _2985.xxx * _1717;
        _2574 = (_2574 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _1711;
        _2233 = (_2574 * _2564.xyz) + _2233;
    }
    float2 _3262 = _384.xz * _FPParams1.xy;
    _384 = float3(_3262.x, _384.y, _3262.y);
    uint2 _3268 = uint2(_384.xz);
    _3265 = uint3(_3268.x, _3265.y, _3268.y);
    uint2 _3274 = uint2(_FPParams1.zw);
    _775 = uint3(_3274.x, _3274.y, _775.z);
    _539 = (int(_3265.z) * int(_775.x)) + int(_3265.x);
    _539 = int(_775.y) * _539;
    float3 _3297 = vs_TEXCOORD1 + (-_WorldSpaceCameraPos);
    _764 = float4(_3297.x, _764.y, _3297.y, _3297.z);
    _250.x = dot(-_250, _764.xzw);
    _3306 = log2(_250.x);
    float _3312;
    if (_218)
    {
        _3312 = _3306;
    }
    else
    {
        _3312 = _250.x;
    }
    _3310 = _3312;
    _3310 = (_3310 * _FPParams0.x) + _FPParams0.y;
    _3327 = uint(_3310);
    _3330 = uint(_FPParams2.x);
    _3330 += 4294967295u;
    _3336 = int(_775.y) + 2;
    _3327 = min(_3327, _3330);
    _3330 = uint(_3336) * _3327;
    _3348 = (int(_3327) * _3336) + 2;
    _3354 = _3330 >> 2u;
    int _3360 = int(_3330);
    int _3361 = 0;
    int _3362 = 1;
    int _3366 = int(_3330);
    int _3367 = 1;
    int _3368 = 1;
    int2 _3370 = int2(_20(_3360, _3361, _3362), _20(_3366, _3367, _3368));
    _3357 = int3(_3370.x, _3357.y, _3370.y);
    _3374 = int2(uint2(_3357.xx) & asuint(urp_ZBins[int(_3354)].wy));
    int2 _3394 = ~_3357.xz;
    _3391 = int3(_3394.x, _3394.y, _3391.z);
    int2 _3407 = int2(uint2(_3391.xx) & asuint(urp_ZBins[int(_3354)].zx));
    _3357 = int3(_3407.x, _3407.y, _3357.z);
    int2 _3416 = int2(uint2(_3357.xy) | uint2(_3374));
    _3357 = int3(_3416.x, _3416.y, _3357.z);
    _3357.x = int(uint(_3357.z) & uint(_3357.x));
    _3336 = int(uint(_3391.y) & uint(_3357.y));
    _3330 = uint(_3336) | uint(_3357.x);
    _2564 = float4(_2233.x, _2233.y, _2233.z, _2564.w);
    _1177.x = _539;
    _1177.y = _3348;
    _3449 = 0;
    _3450 = _3330;
    while (true)
    {
        _3354 = _3450 >> 16u;
        _3460 = _3449;
        _3462 = _3450;
        while (true)
        {
            _1119 = _3460 == 0;
            _1126 = _3462 & 65535u;
            _2663 = _3354 >= _1126;
            _1119 = _1119 && _2663;
            if (!_1119)
            {
                break;
            }
            uint _3485 = _3462;
            int _3487 = 5;
            int _3488 = 11;
            _1002 = _14(_3485, _3487, _3488);
            _3490 = uint4(_1177.xxyy) + _1002.xxxx;
            uint2 _3500 = _3490.yw >> uint2(2u, 2u);
            _829 = uint4(_3500.x, _3500.y, _829.z, _829.w);
            int _3507 = int(_3490.x);
            int _3508 = 0;
            int _3509 = 1;
            int _3514 = int(_3490.y);
            int _3515 = 1;
            int _3516 = 1;
            int _3521 = int(_3490.z);
            int _3522 = 0;
            int _3523 = 1;
            int _3528 = int(_3490.w);
            int _3529 = 1;
            int _3530 = 1;
            _3503 = int4(_20(_3507, _3508, _3509), _20(_3514, _3515, _3516), _20(_3521, _3522, _3523), _20(_3528, _3529, _3530));
            _3533 = int2(uint2(_3503.xx) & asuint(urp_Tiles[int(_829.x)].wy));
            _3550 = ~_3503;
            _3553 = int2(uint2(_3550.xx) & asuint(urp_Tiles[int(_829.x)].zx));
            int2 _3571 = int2(uint2(_3533) | uint2(_3553));
            _3391 = int3(_3571.x, _3391.y, _3571.y);
            _3574 = int(uint(_3503.y) & uint(_3391.x));
            _2086 = int(uint(_3550.y) & uint(_3391.z));
            _3574 = int(uint(_3574) | uint(_2086));
            int2 _3608 = int2(uint2(_3503.zz) & asuint(urp_ZBins[int(_829.y)].wy));
            _3391 = int3(_3608.x, _3391.y, _3608.y);
            int2 _3622 = int2(uint2(_3550.zz) & asuint(urp_ZBins[int(_829.y)].zx));
            _1644 = int3(_3622.x, _1644.y, _3622.y);
            int2 _3632 = int2(uint2(_1644.xz) | uint2(_3391.xz));
            _3391 = int3(_3632.x, _3632.y, _3391.z);
            _2086 = int(uint(_3503.w) & uint(_3391.x));
            _3643 = int(uint(_3550.w) & uint(_3391.y));
            _2086 = int(uint(_2086) | uint(_3643));
            _3574 = int(uint(_3574) & uint(_2086));
            _2086 = (-1) << (int(_3462) & 31);
            _3574 = int(uint(_3574) & uint(_2086));
            _3675 = int(_1002) << 5;
            _1002 = _3354 + (-uint(_3675));
            _1002 = min(_1002, 31u);
            _1002 = (-_1002) + 31u;
            _1002 = 4294967295u >> (_1002 & 31u);
            _3460 = int(_1002 & uint(_3574));
            _3675 = int(_3462) + 32;
            _3462 = uint(_3675) & 4294967264u;
        }
        _3450 = _3462;
        if (_3460 == 0)
        {
            break;
        }
        _3336 = 0 - _3460;
        _3354 = uint(_3336) & uint(_3460);
        _3306 = float(_3354);
        _3354 = asuint(_3306) >> 23u;
        _3336 = int(_3354) + (-127);
        _3675 = 1 << (_3336 & 31);
        _3449 = int(uint(_3460) ^ uint(_3675));
        _3675 = int(_3450) + (-32);
        _3675 = int(uint(_3675) & 65504u);
        _3336 += _3675;
        _3336 = int(_3012) + _3336;
        _1308 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[_3336].www) + _AdditionalLightsPosition[_3336].xyz;
        _1633 = dot(_1308, _1308);
        _1633 = max(_1633, 6.103515625e-05f);
        _1011 = rsqrt(_1633);
        float3 _3775 = _1011.xxx * _1308;
        _1376 = float4(_3775.x, _3775.y, _3775.z, _1376.w);
        _2112 = 1.0f / _1633;
        _1633 *= _AdditionalLightsAttenuation[_3336].x;
        _2985 = ((-_1633) * _1633) + 1.0f;
        _2985 = max(_2985, 0.0f);
        _2985 *= _2985;
        _1633 = _2112 * _2985;
        _2985 = dot(_AdditionalLightsSpotDir[_3336].xyz, _1376.xyz);
        _2985 = (_2985 * _AdditionalLightsAttenuation[_3336].z) + _AdditionalLightsAttenuation[_3336].w;
        _2985 = clamp(_2985, 0.0f, 1.0f);
        _2985 *= _2985;
        _1633 *= _2985;
        _2985 = dot(_223.xyz, _1376.xyz);
        _2985 = clamp(_2985, 0.0f, 1.0f);
        _2985 = _1633 * _2985;
        _2574 = _2985.xxx * _AdditionalLightsColor[_3336].xyz;
        _1308 = (_1308 * _1011.xxx) + _197;
        _3306 = dot(_1308, _1308);
        _3306 = max(_3306, 1.1754943508222875079687365372222e-38f);
        _3306 = rsqrt(_3306);
        _1308 = _3306.xxx * _1308;
        _3306 = dot(_223.xyz, _1308);
        _3306 = clamp(_3306, 0.0f, 1.0f);
        _1633 = dot(_1376.xyz, _1308);
        _1633 = clamp(_1633, 0.0f, 1.0f);
        _3306 *= _3306;
        _3306 = (_3306 * _3004.x) + 1.000010013580322265625f;
        _2985 = _1633 * _1633;
        _3306 *= _3306;
        _1633 = max(_2985, 0.100000001490116119384765625f);
        _3306 *= _1633;
        _3306 = _3000 * _3306;
        _3306 = _1723.x / _3306;
        _2985 = _3306 + (-6.103515625e-05f);
        _2985 = max(_2985, 0.0f);
        _2985 = min(_2985, 1000.0f);
        _2985 += (-_AdditionalLightThreshold);
        _2985 *= _AdditionalLightSharpness;
        _2985 = clamp(_2985, 0.0f, 1.0f);
        _3911 = _2985.xxx * _1717;
        _3911 = (_3911 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _1711;
        float3 _3936 = (_3911 * _2574) + _2564.xyz;
        _2564 = float4(_3936.x, _3936.y, _3936.z, _2564.w);
    }
    float3 _3939 = float3(_372.xy, _372.z);
    _3947 = RecoveredShadow(_3939.xy,_3939.z);
    _2985 = (-_MainLightShadowParams.x) + 1.0f;
    _2985 = (_3947 * _MainLightShadowParams.x) + _2985;
    _218 = 0.0f >= _372.z;
    _3972 = _372.z >= 1.0f;
    _218 = _218 || _3972;
    _2985 = _218 ? 1.0f : _2985;
    _3310 = dot(_764.xzw, _764.xzw);
    _3310 = (_3310 * _MainLightShadowParams.z) + _MainLightShadowParams.w;
    _3310 = clamp(_3310, 0.0f, 1.0f);
    _2233.x = (-_2985) + 1.0f;
    _2985 = (_3310 * _2233.x) + _2985;
    _3310 = (_2659 * 0.769999980926513671875f) + _581;
    _2233.x = (_103.y * 1.545454502105712890625f) + (-0.515151500701904296875f);
    _4018 = _2233.x * _2233.x;
    _4024 = _2233.x * _4018;
    _4029 = min(abs(_2233.x), 1.0f);
    _2233.x = ((-_4018) * _2233.x) + _2233.x;
    _2233.x = (_4029 * _2233.x) + _4024;
    _4018 = _3310 + (-_ShadeThreshold);
    _4018 = min(_4018, 1.0f);
    _2233.x = (-_2233.x) + _4018;
    _2233.x *= _ShadeSharpness;
    _2233.x = clamp(_2233.x, 0.0f, 1.0f);
    _4073 = _2985 + (-1.0f);
    _4073 = (_103.w * _4073) + 1.0f;
    _4073 = (-_2985) + _4073;
    _4073 = (_ToggleReceiveShadowGMask * _4073) + _2985;
    _4091 = _4073 * _2233.x;
    _3310 = _581 * _2985;
    _250 = _3310.xxx * _399;
    _3310 = _581 + (-1.0f);
    _3310 = (_DirectionalFresnel * _3310) + 1.0f;
    _2985 = dot(-_197, _223.xyz);
    _2985 += _2985;
    _2233 = (_223.xyz * (-_2985.xxx)) + (-_197);
    _2985 = (-_FresnelSmooth) + _FresnelThreshold;
    _4029 = _FresnelSmooth + _FresnelThreshold;
    _4141 = dot(_223.xyz, _197);
    _4141 = clamp(_4141, 0.0f, 1.0f);
    _581 = (-_4141) + 1.0f;
    _4141 = (-_2985) + _581;
    _2985 = (-_2985) + _4029;
    _2985 = _4141 / _2985;
    _2985 = clamp(_2985, 0.0f, 1.0f);
    _372 = max(float3(_FresnelIntensity, _ReflProbeIntensity, _MetalReflProbeIntensity), 0.0f.xxx);
    _581 = _372.x * _2985;
    _3310 *= _581;
    _2985 = ((-_2977) * 0.699999988079071044921875f) + 1.7000000476837158203125f;
    _2977 *= _2985;
    _2977 *= 6.0f;
    _274 = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, _2233, _2977);
    _2977 = _274.w + (-1.0f);
    _2977 = (unity_SpecCube0_HDR.w * _2977) + 1.0f;
    _2977 = max(_2977, 0.0f);
    _2977 = log2(_2977);
    _2977 *= unity_SpecCube0_HDR.y;
    _2977 = exp2(_2977);
    _2977 *= unity_SpecCube0_HDR.x;
    _2233 = _274.xyz * _2977.xxx;
    _581 = (-_372.y) + _372.z;
    _4238.x = (_103.x * _581) + _372.y;
    _372 = _4238.xxx * _2233;
    _2977 = 1.0f / _3004.y;
    _372 *= _2977.xxx;
    _2233 = _250 * _1717;
    _2574 = ((-_1717) * _250) + _2953.xxx;
    _2233 = (_3310.xxx * _2574) + _2233;
    _250 = _372 * _2233;
    _250 = (_1699 * _1711) + _250;
    _4282 = 0.0f < _CustomShadow;
    if (_4282)
    {
        _1699 = (-_250) + float3(_CustomShadowColor.x, _CustomShadowColor.y, _CustomShadowColor.z);
        _1699 = (_CustomShadowBlendWeight.xxx * _1699) + _250;
        _1711 = _250 + (-_1699);
        _1699 = (_4073.xxx * _1711) + _1699;
    }
    else
    {
        _1699 = _250;
    }
    _1711 = _2838 * _ShadeColor;
    _4238.x = (_475 * 0.75f) + 0.25f;
    _2233 = _4238.xxx * _1711;
    float4 _4339 = _ToggleSpecular.xxxx;
    _4335 = any(bool4(0.0f.xxxx.x != _4339.x, 0.0f.xxxx.y != _4339.y, 0.0f.xxxx.z != _4339.z, 0.0f.xxxx.w != _4339.w));
    if (_4335)
    {
        _4345 = _SpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
        _2574 = _4345.zzw + _4345.xyy;
        _2574 = (_SpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _2574;
        _384 = _2574.yyy * unity_ObjectToWorld[1].xyz;
        _384 = (unity_ObjectToWorld[0].xyz * _2574.xxx) + _384;
        _384 = (unity_ObjectToWorld[2].xyz * _2574.zzz) + _384;
        _2574 = _384 + _VirtualLightDir[_2915];
        _2953 = dot(_2574, _2574);
        _2953 = max(_2953, 6.103515625e-05f);
        _2953 = rsqrt(_2953);
        _3911 = _2953.xxx * _2574;
        _384 = (_2574 * _2953.xxx) + _197;
        _4073 = dot(_384, _384);
        _4073 = max(_4073, 1.1754943508222875079687365372222e-38f);
        _4073 = rsqrt(_4073);
        _384 = _4073.xxx * _384;
        _4073 = dot(_223.xyz, _384);
        _4073 = clamp(_4073, 0.0f, 1.0f);
        _4073 = log2(_4073);
        _4073 *= _SpecExp;
        _4073 = exp2(_4073);
        _3310 = dot(_3911, _384);
        _3310 = clamp(_3310, 0.0f, 1.0f);
        _4073 *= _4073;
        _4073 = (_4073 * _3004.x) + 1.000010013580322265625f;
        _2953 = _3310 * _3310;
        _4073 *= _4073;
        _3310 = max(_2953, 0.100000001490116119384765625f);
        _4073 *= _3310;
        _4073 = _3000 * _4073;
        _4073 = _1723.x / _4073;
        _2953 = _4073 + (-6.103515625e-05f);
        _2953 = max(_2953, 0.0f);
        _2953 = min(_2953, 100.0f);
        _2953 += (-_SpecThreshold);
        _2953 *= _SpecSharpness;
        _2574 = _2953.xxx * _1717;
        _2574 *= float3(float3(_SpecStrength, _SpecStrength, _SpecStrength));
        _2574 *= float3(_SpecTintColor.x, _SpecTintColor.y, _SpecTintColor.z);
    }
    else
    {
        _384 = (_139 * _359.xxx) + _VirtualLightDir[_2915];
        _4073 = dot(_384, _384);
        _4073 = max(_4073, 1.1754943508222875079687365372222e-38f);
        _4073 = rsqrt(_4073);
        _384 = _4073.xxx * _384;
        _4073 = dot(_223.xyz, _384);
        _4073 = clamp(_4073, 0.0f, 1.0f);
        _3310 = dot(_VirtualLightDir[_2915], _384);
        _3310 = clamp(_3310, 0.0f, 1.0f);
        _4073 *= _4073;
        _4073 = (_4073 * _3004.x) + 1.000010013580322265625f;
        _139.x = _3310 * _3310;
        _4073 *= _4073;
        _3310 = max(_139.x, 0.100000001490116119384765625f);
        _4073 *= _3310;
        _4073 = _3000 * _4073;
        _4073 = _1723.x / _4073;
        _139.x = _4073 + (-6.103515625e-05f);
        _139.x = max(_139.x, 0.0f);
        _139.x = min(_139.x, 1000.0f);
        _2574 = _139.xxx * _1717;
    }
    _139 = (_125 * _475.xxx) + _2574;
    _139 = ((-_1711) * _4238.xxx) + _139;
    _139 = (_4091.xxx * _139) + _2233;
    _4282 = 0.0f < _ToggleInvSpecular;
    if (_4282)
    {
        _4610 = _InvSpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
        _1711 = _4610.zzw + _4610.xyy;
        _1711 = (_InvSpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _1711;
        float3 _4632 = _1711.yyy * unity_ObjectToWorld[1].xyz;
        _4238 = float4(_4632.x, _4632.y, _4238.z, _4632.z);
        float3 _4643 = (unity_ObjectToWorld[0].xyz * _1711.xxx) + _4238.xyw;
        _4238 = float4(_4643.x, _4643.y, _4238.z, _4643.z);
        float3 _4654 = (unity_ObjectToWorld[2].xyz * _1711.zzz) + _4238.xyw;
        _4238 = float4(_4654.x, _4654.y, _4238.z, _4654.z);
        _235 = dot(_4238.xyw, _4238.xyw);
        _235 = max(_235, 1.1754943508222875079687365372222e-38f);
        _235 = rsqrt(_235);
        _197 = (_4238.xyw * _235.xxx) + _197;
        _4238.x = dot(_223.xyz, _197);
        _4238.x = (-_4238.x) + 1.0f;
        _4238.x = clamp(_4238.x, 0.0f, 1.0f);
        _359 = log2(_4238.x);
        _359 *= _InvSpecExp;
        _359 = exp2(_359);
        _359 = (_359 * _103.z) + (-_InvSpecThreshold);
        _359 *= _InvSpecSharpness;
        _359 = clamp(_359, 0.0f, 1.0f);
        _359 *= _InvSpecStrength;
        _197 = _359.xxx * _InvSpecColor;
    }
    else
    {
        _197.x = 0.0f;
        _197.y = 0.0f;
        _197.z = 0.0f;
    }
    _1699 *= float3(float3(_EnvLightStrength, _EnvLightStrength, _EnvLightStrength));
    _139 = (_139 * _399) + _1699;
    _139 = (_197 * _399) + _139;
    float3 _4756 = _2564.xyz + _139;
    _4752 = float4(_4756.x, _4756.y, _4756.z, _4752.w);
    _4282 = _Surface == 1.0f;
    float _4763;
    if (_4282)
    {
        _4763 = _74.x;
    }
    else
    {
        _4763 = 1.0f;
    }
    _4752.w = _4763;
}

SPIRV_Cross_Output frag(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    vs_TEXCOORD0 = stage_input.vs_TEXCOORD0;
    vs_TEXCOORD1 = stage_input.vs_TEXCOORD1;
    vs_TEXCOORD2 = stage_input.vs_TEXCOORD2;
    vs_TEXCOORD3 = stage_input.vs_TEXCOORD3;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._4752 = _4752;
    float fog=saturate((distance(stage_input.vs_TEXCOORD1,_WorldSpaceCameraPos)-_RecoveredFogRange.x)/max(.01,_RecoveredFogRange.y-_RecoveredFogRange.x))*_FogEnable;stage_output._4752.rgb=lerp(stage_output._4752.rgb,_RecoveredFogColor.rgb,fog);return stage_output;
}
