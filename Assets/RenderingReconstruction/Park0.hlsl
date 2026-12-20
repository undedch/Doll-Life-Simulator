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
static const int _416 = SPIRV_CROSS_CONSTANT_ID_1;
static const uint _417 = (uint(_416) + 0u);
static const uint _419 = (_417 & 2147483648u);
static const int _420 = int(_419 + 0u);
static const int _422 = (-_416);

struct _690
{
    uint _m0[3];
};

struct _867
{
    uint _m0[1];
};

struct _1154
{
    uint _m0[1];
};

struct _1314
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
    float4 _107_m4;
    float4 _107_m5;
    float4 _107_m6;
    float4 _BaseColor;
    float _Saturation;
    float4 _107_m9;
    float4 _107_m10;
    float _107_m11;
    float _107_m12;
    float _Smoothness;
    float _Metallic;
    float _107_m15;
    float _107_m16;
    float _107_m17;
    float _107_m18;
    float _107_m19;
    float _107_m20;
    float _107_m21;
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
    float _107_m44;
    float _107_m45;
    float _107_m46;
    float _107_m47;
    float _DirectionalFresnel;
    float _FresnelThreshold;
    float _FresnelSmooth;
    float _FresnelIntensity;
    float _ReflProbeIntensity;
    float _MetalReflProbeIntensity;
    float _CustomShadow;
    float _CustomShadowBlendWeight;
    float3 _CustomShadowColor;
    float _107_m57;
    float4 _107_m58;
    float4 _107_m59;
    float4 _107_m60;
    float4 _107_m61;



    float4 _MainLightWorldToShadow[20];
    float4 _CascadeShadowSplitSpheres0;
    float4 _CascadeShadowSplitSpheres1;
    float4 _CascadeShadowSplitSpheres2;
    float4 _CascadeShadowSplitSpheres3;
    float4 _CascadeShadowSplitSphereRadii;
    float4 _250_m6;
    float4 _250_m7;
    float4 _MainLightShadowParams;
    float4 _250_m9;
    float4 _250_m10;
    float4 _250_m11;
    float4 _250_m12;
    float4 _250_m13;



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


    float4 _1047_m2;
    float4 _1047_m3;

    float4 _1047_m5;
    float4 _1047_m6[2];
    float4 _1047_m7;

    float4 _1047_m9;
    float4 _1047_m10;
    float4 _1047_m11;
    float4 _1047_m12;
    float4 _1047_m13;
    float4 _1047_m14;
    float4 _1047_m15;
    float4 _1047_m16;
    float4 _1047_m17;
    float4 _1047_m18;
    float4 _1047_m19;







    float4 _1047_m27;
    float4 _1047_m28;
    float4 _1047_m29[4];
    float4 _1047_m30[4];
    float4 _1047_m31;
    float4 _1047_m32;
    float4 _1047_m33;


ByteAddressBuffer _AntiLeakData;
ByteAddressBuffer _SkyPrecomputedDirections;

    float4 _AdditionalLightsPosition[32];
    float4 _AdditionalLightsColor[32];
    float4 _AdditionalLightsAttenuation[32];
    float4 _AdditionalLightsSpotDir[32];
    float4 _2954_m4[32];
    float _2954_m5[32];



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
static float4 _4756;

struct SPIRV_Cross_Input
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD2 : TEXCOORD2;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 _4756 : SV_Target0;
};

static float4 _74;
static float3 _115;
static float _123;
static float3 _129;
static bool _153;
static float4 _158;
static float _170;
static float3 _185;
static float _230;
static float3 _239;
static float4 _244;
static float4 _258;
static float3 _267;
static float3 _275;
static bool4 _305;
static float4 _311;
static float3 _328;
static float _352;
static uint _363;
static int _367;
static int _421;
static int _428;
static bool _436;
static float _470;
static float3 _496;
static bool _562;
static float3 _605;
static bool3 _615;
static float4 _654;
static uint3 _665;
static uint4 _719;
static uint4 _727;
static uint4 _776;
static int3 _790;
static int _840;
static uint _892;
static float _901;
static bool _1009;
static uint _1016;
static int _1019;
static int4 _1067;
static uint3 _1082;
static float4 _1198;
static float4 _1239;
static bool2 _1254;
static float4 _1265;
static bool _1307;
static float3 _1312;
static uint4 _1349;
static uint3 _1371;
static float3 _1377;
static int4 _1380;
static float4 _1385;
static uint4 _1420;
static uint4 _1427;
static uint4 _1462;
static float4 _1466;
static int3 _1471;
static float4 _1477;
static float _1522;
static int3 _1533;
static float3 _1588;
static float3 _1600;
static float3 _1606;
static float3 _1612;
static bool2 _1622;
static float4 _1707;
static float4 _1718;
static float4 _1730;
static float4 _1875;
static int _1977;
static float _2003;
static float3 _2126;
static float _2153;
static uint4 _2173;
static float4 _2181;
static bool2 _2338;
static uint4 _2368;
static float4 _2457;
static float3 _2467;
static bool3 _2544;
static float _2552;
static bool _2556;
static float3 _2731;
static float3 _2808;
static int _2819;
static float _2863;
static float _2893;
static float _2898;
static float _2913;
static float2 _2918;
static uint _2926;
static float _2985;
static uint3 _3177;
static float3 _3218;
static float _3223;
static uint _3241;
static uint _3244;
static int _3250;
static int _3262;
static uint _3268;
static int3 _3271;
static int2 _3288;
static int3 _3305;
static int _3363;
static uint _3364;
static int _3374;
static uint _3376;
static uint4 _3404;
static uint2 _3412;
static int4 _3417;
static int2 _3447;
static int4 _3464;
static int _3490;
static int3 _3527;
static int _3560;
static int _3592;
static float3 _3868;
static float _3904;
static bool _3929;
static float _3975;
static float _3981;
static float _3986;
static float _4104;
static float _4111;
static bool _4301;
static float4 _4311;
static bool _4615;
static float4 _4623;
static bool _4763;
static bool _4785;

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
    _74 = _74.wxyz * _BaseColor.wxyz;
    _115.x = _Saturation * (-0.00999999977648258209228515625f);
    _123 = (_Saturation * 0.00999999977648258209228515625f) + 1.0f;
    _129.x = dot(_74.yzw, float3(0.21267290413379669189453125f, 0.715152204036712646484375f, 0.072175003588199615478515625f));
    _115.x *= _129.x;
    _115 = (_74.yzw * _123.xxx) + _115.xxx;
    _153 = unity_OrthoParams.w == 0.0f;
    float3 _167 = (-vs_TEXCOORD1) + _WorldSpaceCameraPos;
    _158 = float4(_167.x, _167.y, _167.z, _158.w);
    _170 = dot(_158.xyz, _158.xyz);
    _170 = rsqrt(_170);
    float3 _182 = _170.xxx * _158.xyz;
    _158 = float4(_182.x, _182.y, _182.z, _158.w);
    _185.x = unity_MatrixV[0].z;
    _185.y = unity_MatrixV[1].z;
    _185.z = unity_MatrixV[2].z;
    float3 _202;
    if (_153)
    {
        _202 = _158.xyz;
    }
    else
    {
        _202 = _185;
    }
    _129 = _202;
    _158.x = dot(vs_TEXCOORD2, vs_TEXCOORD2);
    _158.x = max(_158.x, 1.1754943508222875079687365372222e-38f);
    _158.x = rsqrt(_158.x);
    float3 _227 = _158.xxx * vs_TEXCOORD2;
    _158 = float4(_227.x, _227.y, _227.z, _158.w);
    _230 = dot(_129, _129);
    _230 = max(_230, 6.103515625e-05f);
    _230 = rsqrt(_230);
    _239 = _230.xxx * _129;
    float3 _255 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres0.xyz);
    _244 = float4(_255.x, _255.y, _255.z, _244.w);
    float3 _264 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres1.xyz);
    _258 = float4(_264.x, _264.y, _264.z, _258.w);
    _267 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres2.xyz);
    _275 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres3.xyz);
    _244.x = dot(_244.xyz, _244.xyz);
    _244.y = dot(_258.xyz, _258.xyz);
    _244.z = dot(_267, _267);
    _244.w = dot(_275, _275);
    _305 = bool4(_244.x < _CascadeShadowSplitSphereRadii.x, _244.y < _CascadeShadowSplitSphereRadii.y, _244.z < _CascadeShadowSplitSphereRadii.z, _244.w < _CascadeShadowSplitSphereRadii.w);
    _311.x = float(_305.x);
    _311.y = float(_305.y);
    _311.z = float(_305.z);
    _311.w = float(_305.w);
    _328.x = _305.x ? (-1.0f) : (-0.0f);
    _328.y = _305.y ? (-1.0f) : (-0.0f);
    _328.z = _305.z ? (-1.0f) : (-0.0f);
    _328 = _311.yzw + _328;
    float3 _349 = max(_328, 0.0f.xxx);
    _311 = float4(_311.x, _349.x, _349.y, _349.z);
    _352 = dot(_311, float4(4.0f, 3.0f, 2.0f, 1.0f));
    _352 = (-_352) + 4.0f;
    _363 = uint(_352);
    _367 = int(_363) << 2;
    float3 _378 = vs_TEXCOORD1.yyy * _MainLightWorldToShadow[_367 + 1].xyz;
    _244 = float4(_378.x, _378.y, _378.z, _244.w);
    float3 _390 = (_MainLightWorldToShadow[_367].xyz * vs_TEXCOORD1.xxx) + _244.xyz;
    _244 = float4(_390.x, _390.y, _390.z, _244.w);
    float3 _403 = (_MainLightWorldToShadow[_367 + 2].xyz * vs_TEXCOORD1.zzz) + _244.xyz;
    _244 = float4(_403.x, _403.y, _403.z, _244.w);
    float3 _413 = _244.xyz + _MainLightWorldToShadow[_367 + 3].xyz;
    _244 = float4(_413.x, _413.y, _413.z, _244.w);
    _367 = _420;
    _421 = max(_416, _422);
    _421 = int(uint(_421) & 1u);
    _428 = 0 - _421;
    _367 = (_367 != 0) ? _428 : _421;
    _436 = 0 < _367;
    float2 _441;
    if (_436)
    {
        _441 = _ScaledScreenParams.yx;
    }
    else
    {
        _441 = _ScaledScreenParams.xy;
    }
    _267 = float3(_441.x, _441.y, _267.z);
    float2 _460 = 1.0f.xx / float2(_267.xy);
    _267 = float3(_460.x, _460.y, _267.z);
    float2 _467 = _267.xy * _57.xy;
    _267 = float3(_467.x, _467.y, _267.z);
    _470 = (_267.y * _ScaleBiasRt.x) + _ScaleBiasRt.y;
    _267.z = (-_470) + 1.0f;
    if (_EnableProbeVolumes != 0u)
    {
        _470 = trunc(_FrameIndex_Weights.x);
        float2 _505 = (_470.xx * float2(2.0829999446868896484375f, 4.867000102996826171875f)) + _57.xy;
        _496 = float3(_505.x, _496.y, _505.y);
        _470 = dot(_496.xz, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f));
        _470 = frac(_470);
        _470 *= 52.98291778564453125f;
        _470 = frac(_470);
        float2 _526 = _470.xx * float2(100.0f, 1000.0f);
        _496 = float3(_526.x, _496.y, _526.y);
        float2 _531 = frac(_496.xz);
        _496 = float3(_531.x, _496.y, _531.y);
        float2 _538 = _496.xz + (-0.5f).xx;
        _496 = float3(_538.x, _496.y, _538.y);
        _275 = _496.zzz * unity_MatrixInvV[0].xyz;
        _275 = (unity_MatrixInvV[1].xyz * _496.xxx) + _275;
        _275 = (_129 * _230.xxx) + _275;
        _562 = 0.0f < _MinEntryPos_Noise.w;
        _470 *= _MinEntryPos_Noise.w;
        _275 = (_470.xxx * _275) + vs_TEXCOORD1;
        float3 _577;
        if (_562)
        {
            _577 = _275;
        }
        else
        {
            _577 = vs_TEXCOORD1;
        }
        _275 = _577;
        _275 += (-_Offset_LayerCount.xyz);
        _275 = (_158.xyz * _Biases_NormalizationClamp.xxx) + _275;
        _275 = (_239 * _Biases_NormalizationClamp.yyy) + _275;
        _605 = _275 * _MaxLoadedCellInEntries_RcpIndirectionEntryDim.www;
        _605 = floor(_605);
        _615 = bool4(_605.xyzx.x >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.x, _605.xyzx.y >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.y, _605.xyzx.z >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.z, _605.xyzx.w >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.w).xyz;
        _436 = _615.y && _615.x;
        _436 = _615.z && _436;
        _615 = bool4(_MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.x >= _605.xyzx.x, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.y >= _605.xyzx.y, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.z >= _605.xyzx.z, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.w >= _605.xyzx.w).xyz;
        _562 = _615.y && _615.x;
        _562 = _615.z && _562;
        _436 = _436 && _562;
        if (_436)
        {
            float3 _660 = _605 + (-_MinEntryPos_Noise.xyz);
            _654 = float4(_660.x, _660.y, _660.z, _654.w);
            _665 = uint3(_654.xyz);
            _367 = (int(_665.y) * int(_EntryCount_X_XY_LeakReduction.x)) + int(_665.x);
            _367 = (int(_665.z) * int(_EntryCount_X_XY_LeakReduction.y)) + _367;
            _665 = uint3(_APVResCellIndices.Load(_367 * 12 + 0), _APVResCellIndices.Load(_367 * 12 + 4), _APVResCellIndices.Load(_367 * 12 + 8));
            _363 = _665.x >> 29u;
            _470 = float(_363);
            _470 *= 1.58496248722076416015625f;
            _470 = exp2(_470);
            _470 = round(_470);
            uint3 _724 = _665 & uint3(536870911u, 1023u, 1023u);
            _719 = uint4(_724.x, _724.y, _724.z, _719.w);
            uint _728 = _665.y;
            int _731 = 10;
            int _732 = 10;
            uint _734 = _665.z;
            int _737 = 10;
            int _738 = 10;
            uint _741 = _665.z;
            int _744 = 20;
            int _745 = 10;
            uint _747 = _665.y;
            int _750 = 20;
            int _751 = 10;
            _727 = uint4(_14(_728, _731, _732), _14(_734, _737, _738), _14(_741, _744, _745), _14(_747, _750, _751));
            _562 = int(_665.x) != (-1);
            _605 = ((-_605) * _MinLoadedCellInEntries_IndirectionEntryDim.www) + _275;
            _470 *= _PoolDim_MinBrickSize.w;
            _605 /= _470.xxx;
            _605 = floor(_605);
            uint3 _778 = uint3(_605);
            _776 = uint4(_778.x, _778.y, _778.z, _776.w);
            uint3 _785 = min(_776.xyz, uint3(26u, 26u, 26u));
            _776 = uint4(_785.x, _785.y, _785.z, _776.w);
            _790.x = 0 - int(_719.y);
            int2 _802 = int2(0, 0) - int2(_727.xw);
            _790 = int3(_790.x, _802.x, _802.y);
            uint3 _809 = _776.xyz + uint3(_790);
            _776 = uint4(_809.x, _809.y, _809.z, _776.w);
            _727.x = _719.z;
            _615 = bool4(_776.xyzx.x < _727.xyzx.x, _776.xyzx.y < _727.xyzx.y, _776.xyzx.z < _727.xyzx.z, _776.xyzx.w < _727.xyzx.w).xyz;
            _436 = _615.y && _615.x;
            _436 = _615.z && _436;
            if (_436)
            {
                _367 = int(_727.y) * int(_719.z);
                _840 = (int(_776.x) * int(_727.y)) + int(_776.y);
                _367 = (int(_776.z) * _367) + _840;
                _367 = (int(_719.x) * 243) + _367;
                _363 = _APVResIndex.Load(_367 * 4 + 0);
            }
            else
            {
                _363 = 4294967295u;
            }
            _363 = _562 ? _363 : 4294967295u;
        }
        else
        {
            _363 = 4294967295u;
        }
        _421 = int((int(_363) != (-1)) ? 4294967295u : 0u);
        _840 = ~_421;
        if (_421 != 0)
        {
            _892 = _363 >> 28u;
            _363 &= 268435455u;
            _470 = float(_363);
            _901 = _470 * _RcpPoolDim_XY.w;
            _605.z = floor(_901);
            _901 = _PoolDim_MinBrickSize.y * _PoolDim_MinBrickSize.x;
            _470 = ((-_605.z) * _901) + _470;
            _901 = _470 * _RcpPoolDim_XY.x;
            _605.y = floor(_901);
            _470 = ((-_605.y) * _PoolDim_MinBrickSize.x) + _470;
            _605.x = floor(_470);
            _470 = float(_892);
            _470 *= 1.58496248722076416015625f;
            _470 = exp2(_470);
            _470 *= _PoolDim_MinBrickSize.w;
            _275 /= _470.xxx;
            _275 = frac(_275);
            _605 += 0.5f.xxx;
            _275 = (_275 * 3.0f.xxx) + _605;
            _275 *= _RcpPoolDim_XY.xyz;
            _436 = int(_EntryCount_X_XY_LeakReduction.z) == 2;
            if (_436)
            {
                _605 = (_275 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                float3 _985 = frac(_605.yzx);
                _654 = float4(_985.x, _985.y, _985.z, _654.w);
                uint3 _990 = uint3(int3(_605));
                _727 = uint4(_990.x, _990.y, _990.z, _727.w);
                _727.w = 0u;
                _470 = _APVResValidity.Load(int4(int3(_727.xyz), int(_727.w))).x;
                _892 = uint(_Offset_LayerCount.w);
                _1009 = int(_892) == 1;
                _901 = _470 * 255.0f;
                _1016 = uint(_901);
                _1019 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                _1019 = int(uint(_1019) | _ProbeVolumeLayerMask.z);
                _1019 = int(uint(_1019) | _ProbeVolumeLayerMask.w);
                _1019 = int(uint(_1019) & asuint(unity_RenderingLayer.x));
                float _1056;
                if (_1019 != 0)
                {
                    _1056 = unity_RenderingLayer.x;
                }
                else
                {
                    _1056 = asfloat(-1);
                }
                _605.x = _1056;
                _1067 = int4(asuint(_605.xxxx) & _ProbeVolumeLayerMask);
                _605.x = (_1067.x != 0) ? _470 : 0.0f;
                _1082 = asuint(_470.xxx) >> uint3(8u, 16u, 24u);
                _470 = asfloat(_1082.x | asuint(_605.x));
                float _1101;
                if (_1067.y != 0)
                {
                    _1101 = _470;
                }
                else
                {
                    _1101 = _605.x;
                }
                _470 = _1101;
                _605.x = asfloat(_1082.y | asuint(_470));
                float _1119;
                if (_1067.z != 0)
                {
                    _1119 = _605.x;
                }
                else
                {
                    _1119 = _470;
                }
                _470 = _1119;
                _605.x = asfloat(_1082.z | asuint(_470));
                float _1137;
                if (_1067.w != 0)
                {
                    _1137 = _605.x;
                }
                else
                {
                    _1137 = _470;
                }
                _470 = _1137;
                _363 = asuint(_470) & 255u;
                _363 = _1009 ? _1016 : _363;
                _892 = _AntiLeakData.Load(_363 * 4 + 0);
                _727 = _892.xxxx & uint4(4u, 2u, 32u, 16u);
                _258 = float4(_727);
                _258 = min(_258, 1.0f.xxxx);
                float2 _1180 = (_258.yw * _654.zx) + (-_654.zx);
                _605 = float3(_1180.x, _1180.y, _605.z);
                float2 _1187 = _258.xz + _605.xy;
                _605 = float3(_1187.x, _1187.y, _605.z);
                uint2 _1195 = _892.xx & uint2(256u, 128u);
                _719 = uint4(_1195.x, _1195.y, _719.z, _719.w);
                float2 _1201 = float2(_719.xy);
                _1198 = float4(_1201.x, _1201.y, _1198.z, _1198.w);
                float2 _1206 = min(_1198.xy, 1.0f.xx);
                _1198 = float4(_1206.x, _1206.y, _1198.z, _1198.w);
                _901 = (_1198.y * _654.y) + (-_654.y);
                _605.z = _901 + _1198.x;
                _605 = (_605 * _RcpPoolDim_XY.xyz) + _275;
                _258 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _605, 0.0f).wxyz;
                _1239 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _605, 0.0f);
                _1198 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _605, 0.0f);
                _1254 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                if (_1254.x)
                {
                    _1265 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _605, 0.0f);
                }
                else
                {
                    _1265.x = 0.0f;
                    _1265.y = 0.0f;
                    _1265.z = 0.0f;
                    _1265.w = 0.0f;
                }
                if (_1254.y)
                {
                    _605 = (_605 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _1289 = uint3(int3(_605));
                    _776 = uint4(_1289.x, _1289.y, _1289.z, _776.w);
                    _776.w = 0u;
                    _901 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_776.xyz), int(_776.w))).x;
                    _901 *= 255.0f;
                    _1016 = uint(_901);
                    _1307 = int(_1016) == 255;
                    _1312 = float3(asfloat(_SkyPrecomputedDirections.Load(_1016 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_1016 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_1016 * 12 + 8)));
                    float3 _1333;
                    if (_1307)
                    {
                        _1333 = 0.0f.xxx;
                    }
                    else
                    {
                        _1333 = _1312;
                    }
                    _605 = _1333;
                }
                else
                {
                    _605.x = 0.0f;
                    _605.y = 0.0f;
                    _605.z = 0.0f;
                }
                _436 = int(_363) != 255;
                if (_436)
                {
                    uint _1351 = _892;
                    int _1352 = 1;
                    int _1353 = 2;
                    uint _1356 = _892;
                    int _1357 = 4;
                    int _1358 = 2;
                    uint _1361 = _892;
                    int _1362 = 7;
                    int _1363 = 2;
                    uint _1366 = _892;
                    int _1367 = 10;
                    int _1368 = 2;
                    _1349 = uint4(_14(_1351, _1352, _1353), _14(_1356, _1357, _1358), _14(_1361, _1362, _1363), _14(_1366, _1367, _1368));
                    _1371 = _892.xxx & uint3(1u, 8u, 64u);
                    _1377 = float3(_1371);
                    _1380 = int4(_1349) + int4(-1, -1, -1, -1);
                    _1385 = float4(_1380);
                    _470 = (_1385.x * _654.z) + _1377.x;
                    float2 _1398 = min(_1377.yz, 1.0f.xx);
                    _1377 = float3(_1398.x, _1398.y, _1377.z);
                    float2 _1408 = (_1385.yz * _654.xy) + _1377.xy;
                    _1377 = float3(_1408.x, _1408.y, _1377.z);
                    _470 *= _1377.x;
                    _1385.x = _1377.y * _470;
                    _1420 = _892.xxxx >> uint4(9u, 9u, 18u, 18u);
                    uint _1430 = _892;
                    int _1431 = 13;
                    int _1432 = 2;
                    uint _1436 = _892;
                    int _1437 = 16;
                    int _1438 = 2;
                    uint _1441 = _892;
                    int _1442 = 9;
                    int _1443 = 1;
                    uint _1447 = _892;
                    int _1448 = 19;
                    int _1449 = 2;
                    _1427 = uint4(_14(_1430, _1431, _1432), _14(_1436, _1437, _1438), _14(_1441, _1442, _1443), _14(_1447, _1448, _1449));
                    _901 = float(_1427.z);
                    _901 = (_1385.w * _654.z) + _901;
                    _1462 = _1420 & uint4(8u, 64u, 8u, 64u);
                    _1466 = float4(_1462);
                    _1466 = min(_1466, 1.0f.xxxx);
                    _1471 = int3(_1427.xyw) + int3(-1, -1, -1);
                    float3 _1479 = float3(_1471);
                    _1477 = float4(_1479.x, _1479.y, _1479.z, _1477.w);
                    float2 _1489 = (_1477.xy * _654.xy) + _1466.xy;
                    _1377 = float3(_1489.x, _1377.y, _1489.y);
                    _901 *= _1377.x;
                    _1385.y = _1377.z * _901;
                    uint _1503 = _892;
                    int _1504 = 22;
                    int _1505 = 2;
                    uint _1509 = _892;
                    int _1510 = 25;
                    int _1511 = 2;
                    uint _1515 = _892;
                    int _1516 = 18;
                    int _1517 = 1;
                    uint3 _1519 = uint3(_14(_1503, _1504, _1505), _14(_1509, _1510, _1511), _14(_1515, _1516, _1517));
                    _1427 = uint4(_1519.x, _1519.y, _1427.z, _1519.z);
                    _1522 = float(_1427.w);
                    _1522 = (_1477.z * _654.z) + _1522;
                    int2 _1538 = int2(_1427.xy) + int2(-1, -1);
                    _1533 = int3(_1538.x, _1533.y, _1538.y);
                    float2 _1543 = float2(_1533.xz);
                    _1377 = float3(_1543.x, _1377.y, _1543.y);
                    float2 _1553 = (_1377.xz * _654.xy) + _1466.zw;
                    _1377 = float3(_1553.x, _1377.y, _1553.y);
                    _1522 *= _1377.x;
                    _1385.z = _1377.z * _1522;
                    _470 = (_470 * _1377.y) + _1385.y;
                    _470 = (_1522 * _1377.z) + _470;
                    _470 = max(_470, 9.9999997473787516355514526367188e-05f);
                    _470 = 1.0f / _470;
                    _1377 = _470.xxx * _1385.xyz;
                    _1588 = _258.yzw * _1377.xxx;
                    _258.y = _1239.w;
                    _258.z = _1198.w;
                    _1600 = _1377.xxx * _258.xyz;
                    _1606 = _1239.xyz * _1377.xxx;
                    _1612 = _1198.xyz * _1377.xxx;
                    _1265 = _1377.xxxx * _1265;
                    _1622 = bool4(_1377.yzyy.x != 0.0f.xxxx.x, _1377.yzyy.y != 0.0f.xxxx.y, _1377.yzyy.z != 0.0f.xxxx.z, _1377.yzyy.w != 0.0f.xxxx.w).xy;
                    if (_1622.x)
                    {
                        _1427 = _1420.yyyy & uint4(4u, 2u, 32u, 16u);
                        _1477 = float4(_1427);
                        _1477 = min(_1477, 1.0f.xxxx);
                        float2 _1646 = (_1477.yw * _654.zx) + (-_654.zx);
                        _1385 = float4(_1646.x, _1385.y, _1646.y, _1385.w);
                        float2 _1653 = _1385.xz + _1477.xz;
                        _1477 = float4(_1653.x, _1653.y, _1477.z, _1477.w);
                        uint2 _1658 = _1420.yy & uint2(256u, 128u);
                        _1349 = uint4(_1658.x, _1349.y, _1658.y, _1349.w);
                        float2 _1663 = float2(_1349.xz);
                        _1385 = float4(_1663.x, _1385.y, _1663.y, _1385.w);
                        float2 _1668 = min(_1385.xz, 1.0f.xx);
                        _1385 = float4(_1668.x, _1385.y, _1668.y, _1385.w);
                        _470 = (_1385.z * _654.y) + (-_654.y);
                        _1477.z = _470 + _1385.x;
                        float3 _1692 = (_1477.xyz * _RcpPoolDim_XY.xyz) + _275;
                        _1385 = float4(_1692.x, _1385.y, _1692.y, _1692.z);
                        _1477 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1385.xzw, 0.0f);
                        _1466 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1385.xzw, 0.0f);
                        _1707 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1385.xzw, 0.0f);
                        if (_1254.x)
                        {
                            _1718 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1385.xzw, 0.0f);
                        }
                        else
                        {
                            _1718.x = 0.0f;
                            _1718.y = 0.0f;
                            _1718.z = 0.0f;
                            _1718.w = 0.0f;
                        }
                        _1730.x = _1477.w;
                        _1730.y = _1466.w;
                        _1730.z = _1707.w;
                        _1588 = (_1477.xyz * _1377.yyy) + _1588;
                        _1600 = (_1730.xyz * _1377.yyy) + _1600;
                        _1606 = (_1466.xyz * _1377.yyy) + _1606;
                        _1612 = (_1707.xyz * _1377.yyy) + _1612;
                        _1265 = (_1718 * _1377.yyyy) + _1265;
                    }
                    if (_1622.y)
                    {
                        _1349 = _1420.wwww & uint4(4u, 2u, 32u, 16u);
                        _1385 = float4(_1349);
                        _1385 = min(_1385, 1.0f.xxxx);
                        float2 _1793 = (_1385.yw * _654.zx) + (-_654.zx);
                        _654 = float4(_1793.x, _654.y, _1793.y, _654.w);
                        float2 _1800 = _654.xz + _1385.xz;
                        _1385 = float4(_1800.x, _1800.y, _1385.z, _1385.w);
                        uint2 _1805 = _1420.ww & uint2(256u, 128u);
                        _665 = uint3(_1805.x, _665.y, _1805.y);
                        float2 _1810 = float2(_665.xz);
                        _654 = float4(_1810.x, _654.y, _1810.y, _654.w);
                        float2 _1815 = min(_654.xz, 1.0f.xx);
                        _654 = float4(_1815.x, _654.y, _1815.y, _654.w);
                        _470 = (_654.z * _654.y) + (-_654.y);
                        _1385.z = _470 + _654.x;
                        float3 _1839 = (_1385.xyz * _RcpPoolDim_XY.xyz) + _275;
                        _654 = float4(_1839.x, _1839.y, _1839.z, _654.w);
                        _1385 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _654.xyz, 0.0f);
                        _1730 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _654.xyz, 0.0f);
                        _1477 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _654.xyz, 0.0f);
                        if (_1254.x)
                        {
                            _654 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _654.xyz, 0.0f);
                        }
                        else
                        {
                            _654.x = 0.0f;
                            _654.y = 0.0f;
                            _654.z = 0.0f;
                            _654.w = 0.0f;
                        }
                        _1875.x = _1385.w;
                        _1875.y = _1730.w;
                        _1875.z = _1477.w;
                        _1588 = (_1385.xyz * _1377.zzz) + _1588;
                        _1600 = (_1875.xyz * _1377.zzz) + _1600;
                        _1606 = (_1730.xyz * _1377.zzz) + _1606;
                        _1612 = (_1477.xyz * _1377.zzz) + _1612;
                        _1265 = (_654 * _1377.zzzz) + _1265;
                    }
                }
                else
                {
                    _1588 = _258.yzw;
                    _1600.x = _258.x;
                    _1600.y = _1239.w;
                    _1600.z = _1198.w;
                    _1606 = _1239.xyz;
                    _1612 = _1198.xyz;
                }
            }
            else
            {
                _436 = int(_EntryCount_X_XY_LeakReduction.z) == 1;
                if (_436)
                {
                    float3 _1948 = (_275 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    _654 = float4(_1948.x, _1948.y, _1948.z, _654.w);
                    uint3 _1954 = uint3(int3(_654.xyz));
                    _727 = uint4(_1954.x, _1954.y, _1954.z, _727.w);
                    _727.w = 0u;
                    _470 = _APVResValidity.Load(int4(int3(_727.xyz), int(_727.w))).x;
                    _892 = uint(_Offset_LayerCount.w);
                    _1009 = int(_892) == 1;
                    _901 = _470 * 255.0f;
                    _1016 = uint(_901);
                    _1977 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                    _1977 = int(uint(_1977) | _ProbeVolumeLayerMask.z);
                    _1977 = int(uint(_1977) | _ProbeVolumeLayerMask.w);
                    _1977 = int(uint(_1977) & asuint(unity_RenderingLayer.x));
                    float _2006;
                    if (_1977 != 0)
                    {
                        _2006 = unity_RenderingLayer.x;
                    }
                    else
                    {
                        _2006 = asfloat(-1);
                    }
                    _2003 = _2006;
                    _1067 = int4(asuint(_2003.xxxx) & _ProbeVolumeLayerMask);
                    _2003 = (_1067.x != 0) ? _470 : 0.0f;
                    uint3 _2029 = asuint(_470.xxx) >> uint3(8u, 16u, 24u);
                    _719 = uint4(_2029.x, _2029.y, _2029.z, _719.w);
                    _470 = asfloat(asuint(_2003) | _719.x);
                    _470 = (_1067.y != 0) ? _470 : _2003;
                    _2003 = asfloat(_719.y | asuint(_470));
                    _470 = (_1067.z != 0) ? _2003 : _470;
                    _2003 = asfloat(_719.z | asuint(_470));
                    _470 = (_1067.w != 0) ? _2003 : _470;
                    _363 = asuint(_470) & 255u;
                    _363 = _1009 ? _1016 : _363;
                    _1009 = int(_363) != 255;
                    if (_1009)
                    {
                        float3 _2083 = frac(_654.xyz);
                        _654 = float4(_2083.x, _2083.y, _2083.z, _654.w);
                        float3 _2090 = (-_654.xyz) + 1.0f.xxx;
                        _1198 = float4(_2090.x, _2090.y, _2090.z, _1198.w);
                        _1522 = _1198.y * _1198.x;
                        _901 = _1198.z * _1522;
                        _727 = _363.xxxx & uint4(1u, 2u, 4u, 8u);
                        _352 = float(int(_727.x));
                        _1239 = _654.xxyy * _1198.yyxx;
                        _1875 = _1198.zzzz * _1239.yyww;
                        uint3 _2123 = min(_727.yzw, uint3(1u, 1u, 1u));
                        _719 = uint4(_2123.x, _2123.y, _719.z, _2123.z);
                        _2126 = float3(int3(_719.xyw));
                        _258 = _1875 * _2126.xxyy;
                        _901 = (_901 * _352) + _258.y;
                        _901 = (_1875.w * _2126.y) + _901;
                        _2003 = _654.y * _654.x;
                        _2153 = _1198.z * _2003;
                        _1198.x = _2126.z * _2153;
                        _901 = (_2153 * _2126.z) + _901;
                        _1522 = _654.z * _1522;
                        _2173 = _363.xxxx & uint4(16u, 32u, 64u, 128u);
                        _2173 = min(_2173, uint4(1u, 1u, 1u, 1u));
                        _2181 = float4(int4(_2173));
                        _470 = _1522 * _2181.x;
                        _1522 = (_1522 * _2181.x) + _901;
                        _1239 = _654.zzzz * _1239;
                        _1385 = _2181.yyzz * _1239;
                        _1522 = (_1239.y * _2181.y) + _1522;
                        _1522 = (_1239.w * _2181.z) + _1522;
                        _901 = _654.z * _2003;
                        _2003 = _2181.w * _901;
                        _1522 = (_901 * _2181.w) + _1522;
                        _1522 = max(_1522, 9.9999997473787516355514526367188e-05f);
                        _1522 = 1.0f / _1522;
                        _258 *= _1522.xxxx;
                        float3 _2246 = (_258.xyy * float3(1.0f, 0.0f, 0.0f)) + (-_654.xyz);
                        _654 = float4(_2246.x, _2246.y, _2246.z, _654.w);
                        float3 _2255 = (_258.zwz * float3(0.0f, 1.0f, 0.0f)) + _654.xyz;
                        _654 = float4(_2255.x, _2255.y, _2255.z, _654.w);
                        _901 = _1522 * _1198.x;
                        float3 _2268 = (_901.xxx * float3(1.0f, 1.0f, 0.0f)) + _654.xyz;
                        _654 = float4(_2268.x, _2268.y, _2268.z, _654.w);
                        _470 *= _1522;
                        float3 _2280 = (_470.xxx * float3(0.0f, 0.0f, 1.0f)) + _654.xyz;
                        _654 = float4(_2280.x, _2280.y, _2280.z, _654.w);
                        _258 = _1522.xxxx * _1385;
                        float3 _2293 = (_258.xyx * float3(1.0f, 0.0f, 1.0f)) + _654.xyz;
                        _654 = float4(_2293.x, _2293.y, _2293.z, _654.w);
                        float3 _2302 = (_258.zww * float3(0.0f, 1.0f, 1.0f)) + _654.xyz;
                        _654 = float4(_2302.x, _2302.y, _2302.z, _654.w);
                        float3 _2312 = (_2003.xxx * _1522.xxx) + _654.xyz;
                        _654 = float4(_2312.x, _2312.y, _2312.z, _654.w);
                        _275 = (_654.xyz * _RcpPoolDim_XY.xyz) + _275;
                    }
                }
                _258 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _275, 0.0f);
                _1239 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _275, 0.0f);
                _654 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _275, 0.0f);
                _2338 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzz.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzz.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzz.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzz.w).xy;
                if (_2338.x)
                {
                    _1265 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _275, 0.0f);
                }
                else
                {
                    _1265.x = 0.0f;
                    _1265.y = 0.0f;
                    _1265.z = 0.0f;
                    _1265.w = 0.0f;
                }
                if (_2338.y)
                {
                    _275 = (_275 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _2371 = uint3(int3(_275));
                    _2368 = uint4(_2371.x, _2371.y, _2371.z, _2368.w);
                    _2368.w = 0u;
                    _470 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_2368.xyz), int(_2368.w))).x;
                    _470 *= 255.0f;
                    _363 = uint(_470);
                    _1009 = int(_363) == 255;
                    _275 = float3(asfloat(_SkyPrecomputedDirections.Load(_363 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_363 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_363 * 12 + 8)));
                    float3 _2405;
                    if (_1009)
                    {
                        _2405 = 0.0f.xxx;
                    }
                    else
                    {
                        _2405 = _275;
                    }
                    _605 = _2405;
                }
                else
                {
                    _605.x = 0.0f;
                    _605.y = 0.0f;
                    _605.z = 0.0f;
                }
                _1588 = _258.xyz;
                _1600.x = _258.w;
                _1600.y = _1239.w;
                _1600.z = _654.w;
                _1606 = _1239.xyz;
                _1612 = _654.xyz;
            }
        }
        else
        {
            _1588.x = 0.0f;
            _1588.y = 0.0f;
            _1588.z = 0.0f;
            _1600.x = 0.0f;
            _1600.y = 0.0f;
            _1600.z = 0.0f;
            _1606.x = 0.0f;
            _1606.y = 0.0f;
            _1606.z = 0.0f;
            _1612.x = 0.0f;
            _1612.y = 0.0f;
            _1612.z = 0.0f;
            _1265.x = 0.0f;
            _1265.y = 0.0f;
            _1265.z = 0.0f;
            _1265.w = 0.0f;
            _605.x = 0.0f;
            _605.y = 0.0f;
            _605.z = 0.0f;
        }
        _436 = _840 != (-1);
        if (_436)
        {
            _2126 = _1600 + (-0.5f).xxx;
            float3 _2460 = _1588 * 4.0f.xxx;
            _2457 = float4(_2460.x, _2460.y, _2460.z, _2457.w);
            _2126 *= _2457.xxx;
            _2467 = _1606 + (-0.5f).xxx;
            float3 _2473 = _2457.yyy * _2467;
            _2457 = float4(_2473.x, _2473.y, _2457.z, _2473.z);
            _2467 = _1612 + (-0.5f).xxx;
            _2467 = _2457.zzz * _2467;
            float3 _2484;
            if (_421 != 0)
            {
                _2484 = _2126;
            }
            else
            {
                _2484 = _1600;
            }
            _1600 = _2484;
            float3 _2493;
            if (_421 != 0)
            {
                _2493 = _2457.xyw;
            }
            else
            {
                _2493 = _1606;
            }
            _1606 = _2493;
            float3 _2503;
            if (_421 != 0)
            {
                _2503 = _2467;
            }
            else
            {
                _2503 = _1612;
            }
            _1612 = _2503;
            _1600.x = dot(_1600, _158.xyz);
            _1600.y = dot(_1606, _158.xyz);
            _1600.z = dot(_1612, _158.xyz);
            _275 = _1588 + _1600;
            float3 _2532 = _158.xyz * 0.48860251903533935546875f.xxx;
            _258 = float4(_258.x, _2532.x, _2532.y, _2532.z);
            _258.x = 0.2820948064327239990234375f;
            _470 = dot(_258, _1265);
            _470 *= _FrameIndex_Weights.z;
            bool2 _2549 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zzww.x, 0.0f.xxxx.y < _FrameIndex_Weights.zzww.y, 0.0f.xxxx.z < _FrameIndex_Weights.zzww.z, 0.0f.xxxx.w < _FrameIndex_Weights.zzww.w).xz;
            _2544 = bool3(_2549.x, _2544.y, _2549.y);
            _2552 = dot(_605, _605);
            _2556 = _2552 < 0.20000000298023223876953125f;
            _2552 = rsqrt(_2552);
            _258 = _2552.xxxx * _605.xyzz;
            float4 _2568;
            if (_2556)
            {
                _2568 = _158.xyzz;
            }
            else
            {
                _2568 = _258;
            }
            _258 = _2568;
            float4 _2578;
            if (_2544.z)
            {
                _2578 = _258;
            }
            else
            {
                _2578 = _158.xyzz;
            }
            _258 = _2578;
            _1239 = float4(_258.xyw.x, _258.xyw.y, _258.xyw.z, _1239.w);
            _1239.w = 1.0f;
            _1588.x = dot(unity_SHAr, _1239);
            _1588.y = dot(unity_SHAg, _1239);
            _1588.z = dot(unity_SHAb, _1239);
            _311 = _258.ywzx * _258;
            _1600.x = dot(unity_SHBr, _311);
            _1600.y = dot(unity_SHBg, _311);
            _1600.z = dot(unity_SHBb, _311);
            _352 = _1239.y * _1239.y;
            _352 = (_1239.x * _1239.x) + (-_352);
            _1600 = (unity_SHC.xyz * _352.xxx) + _1600;
            _1588 += _1600;
            _605 = (_470.xxx * _1588) + _275;
            float3 _2661;
            if (_2544.x)
            {
                _2661 = _605;
            }
            else
            {
                _2661 = _275;
            }
            _275 = _2661;
            _275 *= _FrameIndex_Weights.yyy;
        }
        else
        {
            _158.w = 1.0f;
            _1588.x = dot(unity_SHAr, _158);
            _1588.y = dot(unity_SHAg, _158);
            _1588.z = dot(unity_SHAb, _158);
            _311 = _158.yzzx * _158.xyzz;
            _1600.x = dot(unity_SHBr, _311);
            _1600.y = dot(unity_SHBg, _311);
            _1600.z = dot(unity_SHBb, _311);
            _352 = _158.y * _158.y;
            _352 = (_158.x * _158.x) + (-_352);
            _1600 = (unity_SHC.xyz * _352.xxx) + _1600;
            _2731 = _1588 + _1600;
            _275 = _2731;
        }
        _1588 = _275;
    }
    else
    {
        _158.w = 1.0f;
        _1600.x = dot(unity_SHAr, _158);
        _1600.y = dot(unity_SHAg, _158);
        _1600.z = dot(unity_SHAb, _158);
        _311 = _158.yzzx * _158.xyzz;
        _1606.x = dot(unity_SHBr, _311);
        _1606.y = dot(unity_SHBg, _311);
        _1606.z = dot(unity_SHBb, _311);
        _352 = _158.y * _158.y;
        _352 = (_158.x * _158.x) + (-_352);
        _1606 = (unity_SHC.xyz * _352.xxx) + _1606;
        _1588 = _1600 + _1606;
    }
 _1588=RecoveredIrradiance(vs_TEXCOORD1,_158,_1588);

    _2731 = lerp(_MaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightMaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).yzw;
    _2808 = lerp(_ShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _2819 = int(_VirtualLightIndex);
    float3 _2828 = 1.0f.xxx + (-_VirtualLightColor[_2819]);
    _654 = float4(_2828.x, _2828.y, _2828.z, _654.w);
    float3 _2840 = (_ToggleIgnoreLightColor.xxx * _654.xyz) + _VirtualLightColor[_2819];
    _654 = float4(_2840.x, _2840.y, _2840.z, _654.w);
    _470 = dot(_158.xyz, _VirtualLightDir[_2819]);
    _2552 = dot(_158.xyz, _239);
    _2552 = clamp(_2552, 0.0f, 1.0f);
    _352 = ((-_Metallic) * 0.959999978542327880859375f) + 0.959999978542327880859375f;
    _2863 = (-_352) + _Smoothness;
    _1600 = _115 * _352.xxx;
    _1606 = _115 + (-0.039999999105930328369140625f).xxx;
    _1606 = (float3(float3(_Metallic, _Metallic, _Metallic)) * _1606) + 0.039999999105930328369140625f.xxx;
    _2893 = (-_Smoothness) + 1.0f;
    _2898 = _2893 * _2893;
    _2898 = max(_2898, 0.0078125f);
    _1612.x = _2898 * _2898;
    _2863 += 1.0f;
    _2863 = clamp(_2863, 0.0f, 1.0f);
    _2913 = (_2898 * 4.0f) + 2.0f;
    _2918 = (_2898.xx * _2898.xx) + float2(-1.0f, 1.0f);
    _2926 = uint(_FPParams0.w);
    _892 = min(_2926, 32u);
    _2126.x = 0.0f;
    _2126.y = 0.0f;
    _2126.z = 0.0f;
    for (uint _2935 = 0u; _2935 < _892; _2935++)
    {
        float3 _2966 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[int(_2935)].www) + _AdditionalLightsPosition[int(_2935)].xyz;
        _1198 = float4(_2966.x, _2966.y, _2966.z, _1198.w);
        _2003 = dot(_1198.xyz, _1198.xyz);
        _2003 = max(_2003, 6.103515625e-05f);
        _2153 = rsqrt(_2003);
        float3 _2982 = _2153.xxx * _1198.xyz;
        _1265 = float4(_2982.x, _2982.y, _2982.z, _1265.w);
        _2985 = 1.0f / _2003;
        _2003 *= _AdditionalLightsAttenuation[int(_2935)].x;
        _2898 = ((-_2003) * _2003) + 1.0f;
        _2898 = max(_2898, 0.0f);
        _2898 *= _2898;
        _2003 = _2985 * _2898;
        _2898 = dot(_AdditionalLightsSpotDir[int(_2935)].xyz, _1265.xyz);
        _2898 = (_2898 * _AdditionalLightsAttenuation[int(_2935)].z) + _AdditionalLightsAttenuation[int(_2935)].w;
        _2898 = clamp(_2898, 0.0f, 1.0f);
        _2898 *= _2898;
        _2003 *= _2898;
        _2898 = dot(_158.xyz, _1265.xyz);
        _2898 = clamp(_2898, 0.0f, 1.0f);
        _2898 = _2003 * _2898;
        float3 _3051 = _2898.xxx * _AdditionalLightsColor[int(_2935)].xyz;
        _2457 = float4(_3051.x, _3051.y, _3051.z, _2457.w);
        float3 _3060 = (_1198.xyz * _2153.xxx) + _239;
        _1198 = float4(_3060.x, _3060.y, _3060.z, _1198.w);
        _2003 = dot(_1198.xyz, _1198.xyz);
        _2003 = max(_2003, 1.1754943508222875079687365372222e-38f);
        _2003 = rsqrt(_2003);
        float3 _3076 = _2003.xxx * _1198.xyz;
        _1198 = float4(_3076.x, _3076.y, _3076.z, _1198.w);
        _2003 = dot(_158.xyz, _1198.xyz);
        _2003 = clamp(_2003, 0.0f, 1.0f);
        _2153 = dot(_1265.xyz, _1198.xyz);
        _2153 = clamp(_2153, 0.0f, 1.0f);
        _2003 *= _2003;
        _2003 = (_2003 * _2918.x) + 1.000010013580322265625f;
        _2898 = _2153 * _2153;
        _2003 *= _2003;
        _2153 = max(_2898, 0.100000001490116119384765625f);
        _2003 *= _2153;
        _2003 = _2913 * _2003;
        _2003 = _1612.x / _2003;
        _2898 = _2003 + (-6.103515625e-05f);
        _2898 = max(_2898, 0.0f);
        _2898 = min(_2898, 1000.0f);
        _2898 += (-_AdditionalLightThreshold);
        _2898 *= _AdditionalLightSharpness;
        _2898 = clamp(_2898, 0.0f, 1.0f);
        _2467 = _2898.xxx * _1606;
        _2467 = (_2467 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _1600;
        _2126 = (_2467 * _2457.xyz) + _2126;
    }
    float2 _3174 = _267.xz * _FPParams1.xy;
    _267 = float3(_3174.x, _267.y, _3174.y);
    uint2 _3180 = uint2(_267.xz);
    _3177 = uint3(_3180.x, _3177.y, _3180.y);
    uint2 _3186 = uint2(_FPParams1.zw);
    _719 = uint4(_3186.x, _3186.y, _719.z, _719.w);
    _428 = (int(_3177.z) * int(_719.x)) + int(_3177.x);
    _428 = int(_719.y) * _428;
    float3 _3209 = vs_TEXCOORD1 + (-_WorldSpaceCameraPos);
    _1198 = float4(_3209.x, _1198.y, _3209.y, _3209.z);
    _185.x = dot(-_185, _1198.xzw);
    _3218.x = log2(_185.x);
    float _3225;
    if (_153)
    {
        _3225 = _3218.x;
    }
    else
    {
        _3225 = _185.x;
    }
    _3223 = _3225;
    _3223 = (_3223 * _FPParams0.x) + _FPParams0.y;
    _3241 = uint(_3223);
    _3244 = uint(_FPParams2.x);
    _3244 += 4294967295u;
    _3250 = int(_719.y) + 2;
    _3241 = min(_3241, _3244);
    _3244 = uint(_3250) * _3241;
    _3262 = (int(_3241) * _3250) + 2;
    _3268 = _3244 >> 2u;
    int _3274 = int(_3244);
    int _3275 = 0;
    int _3276 = 1;
    int _3280 = int(_3244);
    int _3281 = 1;
    int _3282 = 1;
    int2 _3284 = int2(_20(_3274, _3275, _3276), _20(_3280, _3281, _3282));
    _3271 = int3(_3284.x, _3271.y, _3284.y);
    _3288 = int2(uint2(_3271.xx) & asuint(urp_ZBins[int(_3268)].wy));
    int2 _3308 = ~_3271.xz;
    _3305 = int3(_3308.x, _3308.y, _3305.z);
    int2 _3321 = int2(uint2(_3305.xx) & asuint(urp_ZBins[int(_3268)].zx));
    _3271 = int3(_3321.x, _3321.y, _3271.z);
    int2 _3330 = int2(uint2(_3271.xy) | uint2(_3288));
    _3271 = int3(_3330.x, _3330.y, _3271.z);
    _3271.x = int(uint(_3271.z) & uint(_3271.x));
    _3250 = int(uint(_3305.y) & uint(_3271.y));
    _3244 = uint(_3250) | uint(_3271.x);
    _2457 = float4(_2126.x, _2126.y, _2126.z, _2457.w);
    _1067.x = _428;
    _1067.y = _3262;
    _3363 = 0;
    _3364 = _3244;
    while (true)
    {
        _3268 = _3364 >> 16u;
        _3374 = _3363;
        _3376 = _3364;
        while (true)
        {
            _1009 = _3374 == 0;
            _1016 = _3376 & 65535u;
            _2556 = _3268 >= _1016;
            _1009 = _1009 && _2556;
            if (!_1009)
            {
                break;
            }
            uint _3399 = _3376;
            int _3401 = 5;
            int _3402 = 11;
            _892 = _14(_3399, _3401, _3402);
            _3404 = uint4(_1067.xxyy) + _892.xxxx;
            _3412 = _3404.yw >> uint2(2u, 2u);
            int _3421 = int(_3404.x);
            int _3422 = 0;
            int _3423 = 1;
            int _3428 = int(_3404.y);
            int _3429 = 1;
            int _3430 = 1;
            int _3435 = int(_3404.z);
            int _3436 = 0;
            int _3437 = 1;
            int _3442 = int(_3404.w);
            int _3443 = 1;
            int _3444 = 1;
            _3417 = int4(_20(_3421, _3422, _3423), _20(_3428, _3429, _3430), _20(_3435, _3436, _3437), _20(_3442, _3443, _3444));
            _3447 = int2(uint2(_3417.xx) & asuint(urp_Tiles[int(_3412.x)].wy));
            _3464 = ~_3417;
            int2 _3478 = int2(uint2(_3464.xx) & asuint(urp_Tiles[int(_3412.x)].zx));
            _1380 = int4(_3478.x, _3478.y, _1380.z, _1380.w);
            int2 _3487 = int2(uint2(_3447) | uint2(_1380.xy));
            _3305 = int3(_3487.x, _3305.y, _3487.y);
            _3490 = int(uint(_3417.y) & uint(_3305.x));
            _1977 = int(uint(_3464.y) & uint(_3305.z));
            _3490 = int(uint(_3490) | uint(_1977));
            int2 _3524 = int2(uint2(_3417.zz) & asuint(urp_ZBins[int(_3412.y)].wy));
            _3305 = int3(_3524.x, _3305.y, _3524.y);
            int2 _3539 = int2(uint2(_3464.zz) & asuint(urp_ZBins[int(_3412.y)].zx));
            _3527 = int3(_3539.x, _3527.y, _3539.y);
            int2 _3549 = int2(uint2(_3527.xz) | uint2(_3305.xz));
            _3305 = int3(_3549.x, _3549.y, _3305.z);
            _1977 = int(uint(_3417.w) & uint(_3305.x));
            _3560 = int(uint(_3464.w) & uint(_3305.y));
            _1977 = int(uint(_1977) | uint(_3560));
            _3490 = int(uint(_3490) & uint(_1977));
            _1977 = (-1) << (int(_3376) & 31);
            _3490 = int(uint(_3490) & uint(_1977));
            _3592 = int(_892) << 5;
            _892 = _3268 + (-uint(_3592));
            _892 = min(_892, 31u);
            _892 = (-_892) + 31u;
            _892 = 4294967295u >> (_892 & 31u);
            _3374 = int(_892 & uint(_3490));
            _3592 = int(_3376) + 32;
            _3376 = uint(_3592) & 4294967264u;
        }
        _3364 = _3376;
        if (_3374 == 0)
        {
            break;
        }
        _3250 = 0 - _3374;
        _3268 = uint(_3250) & uint(_3374);
        _3218.x = float(_3268);
        _3268 = asuint(_3218.x) >> 23u;
        _3250 = int(_3268) + (-127);
        _3592 = 1 << (_3250 & 31);
        _3363 = int(uint(_3374) ^ uint(_3592));
        _3592 = int(_3364) + (-32);
        _3592 = int(uint(_3592) & 65504u);
        _3250 += _3592;
        _3250 = int(_2926) + _3250;
        float3 _3683 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[_3250].www) + _AdditionalLightsPosition[_3250].xyz;
        _1265 = float4(_3683.x, _3683.y, _3683.z, _1265.w);
        _1522 = dot(_1265.xyz, _1265.xyz);
        _1522 = max(_1522, 6.103515625e-05f);
        _901 = rsqrt(_1522);
        float3 _3699 = _901.xxx * _1265.xyz;
        _1385 = float4(_3699.x, _3699.y, _3699.z, _1385.w);
        _2003 = 1.0f / _1522;
        _1522 *= _AdditionalLightsAttenuation[_3250].x;
        _2898 = ((-_1522) * _1522) + 1.0f;
        _2898 = max(_2898, 0.0f);
        _2898 *= _2898;
        _1522 = _2003 * _2898;
        _2898 = dot(_AdditionalLightsSpotDir[_3250].xyz, _1385.xyz);
        _2898 = (_2898 * _AdditionalLightsAttenuation[_3250].z) + _AdditionalLightsAttenuation[_3250].w;
        _2898 = clamp(_2898, 0.0f, 1.0f);
        _2898 *= _2898;
        _1522 *= _2898;
        _2898 = dot(_158.xyz, _1385.xyz);
        _2898 = clamp(_2898, 0.0f, 1.0f);
        _2898 = _1522 * _2898;
        _2467 = _2898.xxx * _AdditionalLightsColor[_3250].xyz;
        float3 _3769 = (_1265.xyz * _901.xxx) + _239;
        _1265 = float4(_3769.x, _3769.y, _3769.z, _1265.w);
        _3218.x = dot(_1265.xyz, _1265.xyz);
        _3218.x = max(_3218.x, 1.1754943508222875079687365372222e-38f);
        _3218.x = rsqrt(_3218.x);
        float3 _3790 = _3218.xxx * _1265.xyz;
        _1265 = float4(_3790.x, _3790.y, _3790.z, _1265.w);
        _3218.x = dot(_158.xyz, _1265.xyz);
        _3218.x = clamp(_3218.x, 0.0f, 1.0f);
        _1522 = dot(_1385.xyz, _1265.xyz);
        _1522 = clamp(_1522, 0.0f, 1.0f);
        _3218.x *= _3218.x;
        _3218.x = (_3218.x * _2918.x) + 1.000010013580322265625f;
        _2898 = _1522 * _1522;
        _3218.x *= _3218.x;
        _1522 = max(_2898, 0.100000001490116119384765625f);
        _3218.x *= _1522;
        _3218.x = _2913 * _3218.x;
        _3218.x = _1612.x / _3218.x;
        _2898 = _3218.x + (-6.103515625e-05f);
        _2898 = max(_2898, 0.0f);
        _2898 = min(_2898, 1000.0f);
        _2898 += (-_AdditionalLightThreshold);
        _2898 *= _AdditionalLightSharpness;
        _2898 = clamp(_2898, 0.0f, 1.0f);
        _3868 = _2898.xxx * _1606;
        _3868 = (_3868 * float3(float3(_AdditionalLightStrength, _AdditionalLightStrength, _AdditionalLightStrength))) + _1600;
        float3 _3893 = (_3868 * _2467) + _2457.xyz;
        _2457 = float4(_3893.x, _3893.y, _3893.z, _2457.w);
    }
    float3 _3896 = float3(_244.xy, _244.z);
    _3904 = RecoveredShadow(_3896.xy,_3896.z);
    _2898 = (-_MainLightShadowParams.x) + 1.0f;
    _2898 = (_3904 * _MainLightShadowParams.x) + _2898;
    _153 = 0.0f >= _244.z;
    _3929 = _244.z >= 1.0f;
    _153 = _153 || _3929;
    _2898 = _153 ? 1.0f : _2898;
    _3223 = dot(_1198.xzw, _1198.xzw);
    _3223 = (_3223 * _MainLightShadowParams.z) + _MainLightShadowParams.w;
    _3223 = clamp(_3223, 0.0f, 1.0f);
    _2126.x = (-_2898) + 1.0f;
    _2898 = (_3223 * _2126.x) + _2898;
    _3223 = (_2552 * 0.769999980926513671875f) + _470;
    _2126.x = (_2731.x * 1.545454502105712890625f) + (-0.515151500701904296875f);
    _3975 = _2126.x * _2126.x;
    _3981 = _2126.x * _3975;
    _3986 = min(abs(_2126.x), 1.0f);
    _2126.x = ((-_3975) * _2126.x) + _2126.x;
    _2126.x = (_3986 * _2126.x) + _3981;
    _3975 = _3223 + (-_ShadeThreshold);
    _3975 = min(_3975, 1.0f);
    _2126.x = (-_2126.x) + _3975;
    _2126.x *= _ShadeSharpness;
    _2126.x = clamp(_2126.x, 0.0f, 1.0f);
    _3223 = _2898 + (-1.0f);
    _3223 = (_2731.z * _3223) + 1.0f;
    _3223 = (-_2898) + _3223;
    _3223 = (_ToggleReceiveShadowGMask * _3223) + _2898;
    _185.x = _3223 * _2126.x;
    _3218.x = _470 * _2898;
    float3 _4060 = _3218.xxx * _654.xyz;
    _244 = float4(_4060.x, _4060.y, _4060.z, _244.w);
    _3218.x = _470 + (-1.0f);
    _3218.x = (_DirectionalFresnel * _3218.x) + 1.0f;
    _2898 = dot(-_239, _158.xyz);
    _2898 += _2898;
    _2126 = (_158.xyz * (-_2898.xxx)) + (-_239);
    _2898 = (-_FresnelSmooth) + _FresnelThreshold;
    _3986 = _FresnelSmooth + _FresnelThreshold;
    _4104 = dot(_158.xyz, _239);
    _4104 = clamp(_4104, 0.0f, 1.0f);
    _4111 = (-_4104) + 1.0f;
    _4104 = (-_2898) + _4111;
    _2898 = (-_2898) + _3986;
    _2898 = _4104 / _2898;
    _2898 = clamp(_2898, 0.0f, 1.0f);
    _267 = max(float3(_FresnelIntensity, _ReflProbeIntensity, _MetalReflProbeIntensity), 0.0f.xxx);
    _4111 = _267.x * _2898;
    _3218.x *= _4111;
    _2898 = ((-_2893) * 0.699999988079071044921875f) + 1.7000000476837158203125f;
    _2893 *= _2898;
    _2893 *= 6.0f;
    _311 = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, _2126, _2893);
    _2893 = _311.w + (-1.0f);
    _2893 = (unity_SpecCube0_HDR.w * _2893) + 1.0f;
    _2893 = max(_2893, 0.0f);
    _2893 = log2(_2893);
    _2893 *= unity_SpecCube0_HDR.y;
    _2893 = exp2(_2893);
    _2893 *= unity_SpecCube0_HDR.x;
    _2126 = _311.xyz * _2893.xxx;
    _4111 = (-_267.y) + _267.z;
    _4111 = (_Metallic * _4111) + _267.y;
    _267 = _4111.xxx * _2126;
    _2893 = 1.0f / _2918.y;
    _267 *= _2893.xxx;
    _2126 = _244.xyz * _1606;
    _2467 = ((-_1606) * _244.xyz) + _2863.xxx;
    _2126 = (_3218.xxx * _2467) + _2126;
    _3218 = _267 * _2126;
    _3218 = (_1588 * _1600) + _3218;
    _305.x = 0.0f < _CustomShadow;
    if (_305.x)
    {
        _1588 = (-_3218) + float3(_CustomShadowColor.x, _CustomShadowColor.y, _CustomShadowColor.z);
        _1588 = (_CustomShadowBlendWeight.xxx * _1588) + _3218;
        _1600 = _3218 + (-_1588);
        _1588 = (_3223.xxx * _1600) + _1588;
    }
    else
    {
        _1588 = _3218;
    }
    _1600 = _2808 * _ShadeColor;
    _3223 = (_352 * 0.75f) + 0.25f;
    _2126 = _3223.xxx * _1600;
    float4 _4305 = _ToggleSpecular.xxxx;
    _4301 = any(bool4(0.0f.xxxx.x != _4305.x, 0.0f.xxxx.y != _4305.y, 0.0f.xxxx.z != _4305.z, 0.0f.xxxx.w != _4305.w));
    if (_4301)
    {
        _4311 = _SpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
        _2467 = _4311.zzw + _4311.xyy;
        _2467 = (_SpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _2467;
        _3218 = _2467.yyy * unity_ObjectToWorld[1].xyz;
        _3218 = (unity_ObjectToWorld[0].xyz * _2467.xxx) + _3218;
        _3218 = (unity_ObjectToWorld[2].xyz * _2467.zzz) + _3218;
        _2467 = _3218 + _VirtualLightDir[_2819];
        _2863 = dot(_2467, _2467);
        _2863 = max(_2863, 6.103515625e-05f);
        _2863 = rsqrt(_2863);
        _3868 = _2863.xxx * _2467;
        _3218 = (_2467 * _2863.xxx) + _239;
        _267.x = dot(_3218, _3218);
        _267.x = max(_267.x, 1.1754943508222875079687365372222e-38f);
        _267.x = rsqrt(_267.x);
        _3218 *= _267.xxx;
        _267.x = dot(_158.xyz, _3218);
        _267.x = clamp(_267.x, 0.0f, 1.0f);
        _267.x = log2(_267.x);
        _267.x *= _SpecExp;
        _267.x = exp2(_267.x);
        _3218.x = dot(_3868, _3218);
        _3218.x = clamp(_3218.x, 0.0f, 1.0f);
        _4111 = _267.x * _267.x;
        _4111 = (_4111 * _2918.x) + 1.000010013580322265625f;
        _2863 = _3218.x * _3218.x;
        _3218.x = _4111 * _4111;
        _4111 = max(_2863, 0.100000001490116119384765625f);
        _3218.x = _4111 * _3218.x;
        _3218.x = _2913 * _3218.x;
        _3218.x = _1612.x / _3218.x;
        _2863 = _3218.x + (-6.103515625e-05f);
        _2863 = max(_2863, 0.0f);
        _2863 = min(_2863, 100.0f);
        _2863 += (-_SpecThreshold);
        _2863 *= _SpecSharpness;
        _2467 = _2863.xxx * _1606;
        _2467 *= float3(float3(_SpecStrength, _SpecStrength, _SpecStrength));
        _2467 *= float3(_SpecTintColor.x, _SpecTintColor.y, _SpecTintColor.z);
    }
    else
    {
        _3218 = (_129 * _230.xxx) + _VirtualLightDir[_2819];
        _267.x = dot(_3218, _3218);
        _267.x = max(_267.x, 1.1754943508222875079687365372222e-38f);
        _267.x = rsqrt(_267.x);
        _3218 *= _267.xxx;
        _267.x = dot(_158.xyz, _3218);
        _267.x = clamp(_267.x, 0.0f, 1.0f);
        _170 = dot(_VirtualLightDir[_2819], _3218);
        _170 = clamp(_170, 0.0f, 1.0f);
        _3218.x = _267.x * _267.x;
        _3218.x = (_3218.x * _2918.x) + 1.000010013580322265625f;
        _129.x = _170 * _170;
        _170 = _3218.x * _3218.x;
        _3218.x = max(_129.x, 0.100000001490116119384765625f);
        _170 *= _3218.x;
        _170 = _2913 * _170;
        _170 = _1612.x / _170;
        _129.x = _170 + (-6.103515625e-05f);
        _129.x = max(_129.x, 0.0f);
        _129.x = min(_129.x, 1000.0f);
        _2467 = _129.xxx * _1606;
    }
    _129 = (_115 * _352.xxx) + _2467;
    _129 = ((-_1600) * _3223.xxx) + _129;
    _129 = (_185.xxx * _129) + _2126;
    _4615 = 0.0f < _ToggleInvSpecular;
    if (_4615)
    {
        _4623 = _InvSpecDirAdj.xxyy * float4(1.0f, 0.0f, 0.0f, 1.0f);
        _1600 = _4623.zzw + _4623.xyy;
        _1600 = (_InvSpecDirAdj.zzz * float3(0.0f, -1.0f, 0.0f)) + _1600;
        _185 = _1600.yyy * unity_ObjectToWorld[1].xyz;
        _185 = (unity_ObjectToWorld[0].xyz * _1600.xxx) + _185;
        _185 = (unity_ObjectToWorld[2].xyz * _1600.zzz) + _185;
        _170 = dot(_185, _185);
        _170 = max(_170, 1.1754943508222875079687365372222e-38f);
        _170 = rsqrt(_170);
        _239 = (_185 * _170.xxx) + _239;
        _158.x = dot(_158.xyz, _239);
        _158.x = (-_158.x) + 1.0f;
        _158.x = clamp(_158.x, 0.0f, 1.0f);
        _230 = log2(_158.x);
        _230 *= _InvSpecExp;
        _230 = exp2(_230);
        _230 = (_230 * _2731.y) + (-_InvSpecThreshold);
        _230 *= _InvSpecSharpness;
        _230 = clamp(_230, 0.0f, 1.0f);
        _230 *= _InvSpecStrength;
        _239 = _230.xxx * _InvSpecColor;
    }
    else
    {
        _239.x = 0.0f;
        _239.y = 0.0f;
        _239.z = 0.0f;
    }
    _1588 *= float3(float3(_EnvLightStrength, _EnvLightStrength, _EnvLightStrength));
    _129 = (_129 * _654.xyz) + _1588;
    _129 = (_239 * _654.xyz) + _129;
    float3 _4760 = _2457.xyz + _129;
    _4756 = float4(_4760.x, _4760.y, _4760.z, _4756.w);
    _4763 = _Surface == 1.0f;
    float _4768;
    if (_4763)
    {
        _4768 = _74.x;
    }
    else
    {
        _4768 = 1.0f;
    }
    _4756.w = _4768;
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
    stage_output._4756 = _4756;
    float fog=saturate((distance(stage_input.vs_TEXCOORD1,_WorldSpaceCameraPos)-_RecoveredFogRange.x)/max(.01,_RecoveredFogRange.y-_RecoveredFogRange.x))*_FogEnable;stage_output._4756.rgb=lerp(stage_output._4756.rgb,_RecoveredFogColor.rgb,fog);return stage_output;
}
