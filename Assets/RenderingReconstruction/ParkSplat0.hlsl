Texture2D<float4> _NightSplatMap3;
Texture2D<float4> _NightSplatMap2;
Texture2D<float4> _NightSplatMap1;
Texture2D<float4> _NightSplatMap0;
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
static const int _1015 = SPIRV_CROSS_CONSTANT_ID_1;
static const uint _1016 = (uint(_1015) + 0u);
static const uint _1018 = (_1016 & 2147483648u);
static const int _1019 = int(_1018 + 0u);
static const int _1021 = (-_1015);

struct _1279
{
    uint _m0[3];
};

struct _1464
{
    uint _m0[1];
};

struct _1777
{
    uint _m0[1];
};

struct _1940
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


    float3 _VirtualLightColor[4];



    float _ToggleIgnoreLightColor;
    float4 _SplatMap0_ST;
    float4 _SplatMap1_ST;
    float4 _SplatMap2_ST;
    float4 _SplatMap3_ST;
    float4 _SplatColor0;
    float4 _SplatColor1;
    float4 _SplatColor2;
    float4 _SplatColor3;
    float _Saturation0;
    float _Saturation1;
    float _Saturation2;
    float _Saturation3;
    float4 _191_m13;
    float4 _191_m14;
    float4 _191_m15;
    float4 _191_m16;
    float4 _191_m17;
    float4 _191_m18;
    float4 _191_m19;
    float4 _191_m20;
    float _Smoothness0;
    float _Smoothness1;
    float _Smoothness2;
    float _Smoothness3;
    float _191_m25;
    float _191_m26;
    float _191_m27;
    float _191_m28;
    float _BumpScale0;
    float _BumpScale1;
    float _BumpScale2;
    float _BumpScale3;
    float _191_m33;
    float _VirtualLightIndex;
    float _CustomShadow;
    float3 _CustomShadowColor;
    float3 _SpecDirAdj;
    float _191_m38;
    float4 _191_m39;
    float4 _191_m40;
    float4 _191_m41;
    float4 _191_m42;



    float4 _MainLightWorldToShadow[20];
    float4 _CascadeShadowSplitSpheres0;
    float4 _CascadeShadowSplitSpheres1;
    float4 _CascadeShadowSplitSpheres2;
    float4 _CascadeShadowSplitSpheres3;
    float4 _CascadeShadowSplitSphereRadii;
    float4 _854_m6;
    float4 _854_m7;
    float4 _MainLightShadowParams;
    float4 _854_m9;
    float4 _854_m10;
    float4 _854_m11;
    float4 _854_m12;
    float4 _854_m13;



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


    float4 _1661_m2;


    float4 _1661_m5;
    float4 _1661_m6[2];
    float4 _1661_m7;

    float4 _1661_m9;
    float4 _1661_m10;
    float4 _1661_m11;
    float4 _1661_m12;
    float4 _1661_m13;
    float4 _1661_m14;
    float4 _1661_m15;
    float4 _1661_m16;
    float4 _1661_m17;
    float4 _1661_m18;
    float4 _1661_m19;







    float4 _1661_m27;
    float4 _1661_m28;
    float4 _1661_m29[4];
    float4 _1661_m30[4];
    float4 _1661_m31;
    float4 _1661_m32;
    float4 _1661_m33;


ByteAddressBuffer _AntiLeakData;
ByteAddressBuffer _SkyPrecomputedDirections;

    float4 _AdditionalLightsPosition[32];
    float4 _AdditionalLightsColor[32];
    float4 _AdditionalLightsAttenuation[32];
    float4 _AdditionalLightsSpotDir[32];
    float4 _3914_m4[32];
    float _3914_m5[32];



    float4 urp_ZBins[1024];



    float4 urp_Tiles[1024];


Texture2D<float4> _ControlMap;
SamplerState sampler_ControlMap;
Texture2D<float4> _SplatMap0;
SamplerState sampler_SplatMap0;
Texture2D<float4> _SplatMap1;
Texture2D<float4> _SplatMap2;
Texture2D<float4> _SplatMap3;
Texture2D<float4> _BumpMap0;
SamplerState sampler_BumpMap0;
Texture2D<float4> _BumpMap1;
Texture2D<float4> _BumpMap2;
Texture2D<float4> _BumpMap3;
Texture2D<float4> _MetallicGlossMap0;
SamplerState sampler_MetallicGlossMap0;
Texture2D<float4> _MetallicGlossMap1;
Texture2D<float4> _MetallicGlossMap2;
Texture2D<float4> _MetallicGlossMap3;
Texture3D<float4> _APVResValidity;
Texture3D<float4> _APVResL0_L1Rx;
SamplerState sampler_LinearClamp;
Texture3D<float4> _APVResL1G_L1Ry;
Texture3D<float4> _APVResL1B_L1Rz;
Texture3D<float4> _SkyOcclusionTexL0L1;
Texture3D<float4> _SkyShadingDirectionIndicesTex;
Texture2D<float4> _MainLightShadowmapTexture;
SamplerComparisonState sampler_MainLightShadowmapTexture;



static float4 gl_FragCoord;
static float2 vs_TEXCOORD0;
static float4 vs_TEXCOORD11;
static float4 vs_TEXCOORD12;
static float3 vs_TEXCOORD1;
static float3 vs_TEXCOORD2;
static float4 vs_TEXCOORD3;
static float3 vs_TEXCOORD4;
static float4 _4820;

struct SPIRV_Cross_Input
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD1 : TEXCOORD1;
    float3 vs_TEXCOORD2 : TEXCOORD2;
    float4 vs_TEXCOORD3 : TEXCOORD3;
    nointerpolation float3 vs_TEXCOORD4 : TEXCOORD4;
    float4 vs_TEXCOORD11 : TEXCOORD5;
    float4 vs_TEXCOORD12 : TEXCOORD6;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 _4820 : SV_Target0;
};

static float4 _74;
static float3 _103;
static float3 _116;
static float3 _127;
static float4 _139;
static float3 _152;
static float _179;
static float4 _183;
static float3 _198;
static float3 _205;
static float4 _212;
static float3 _222;
static float2 _236;
static float _247;
static float4 _259;
static float3 _285;
static float2 _296;
static float4 _312;
static float2 _612;
static bool _697;
static float2 _712;
static float3 _778;
static float4 _862;
static float3 _871;
static float3 _879;
static bool4 _909;
static float _952;
static uint _962;
static int _966;
static int _1020;
static int _1027;
static bool _1035;
static bool _1150;
static bool3 _1204;
static float4 _1243;
static uint3 _1254;
static uint4 _1315;
static uint4 _1323;
static uint4 _1374;
static int3 _1388;
static uint _1489;
static float _1499;
static bool _1622;
static uint _1630;
static int _1633;
static float _1667;
static int4 _1681;
static float4 _1790;
static float3 _1796;
static uint3 _1815;
static float4 _1864;
static float4 _1871;
static bool3 _1878;
static float4 _1892;
static bool _1934;
static uint4 _1975;
static uint4 _1997;
static float4 _2005;
static int4 _2011;
static float4 _2016;
static uint4 _2055;
static uint4 _2062;
static uint4 _2097;
static float4 _2101;
static float3 _2231;
static float3 _2243;
static float3 _2249;
static float3 _2255;
static bool4 _2265;
static float3 _2283;
static float4 _2307;
static float4 _2344;
static float4 _2357;
static float3 _2802;
static float _2834;
static float4 _2858;
static uint4 _3048;
static float4 _3141;
static float3 _3151;
static bool2 _3232;
static float _3238;
static bool _3242;
static float3 _3414;
static float _3487;
static float _3513;
static float _3520;
static float3 _3557;
static bool _3572;
static float _3617;
static int _3630;
static float3 _3635;
static float _3702;
static float3 _3765;
static float _3838;
static uint _3889;
static float3 _4049;
static uint2 _4121;
static uint2 _4125;
static int _4130;
static uint2 _4177;
static uint _4182;
static int3 _4211;
static int2 _4228;
static int2 _4245;
static uint4 _4296;
static bool _4322;
static bool _4330;
static uint _4343;
static int2 _4388;
static int4 _4405;
static int2 _4408;
static int _4427;
static int _4523;
static float _4637;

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
    _74 = _ControlMap.SampleBias(sampler_ControlMap, vs_TEXCOORD0, _GlobalMipBias.x);
    _103 = lerp(_SplatMap0.SampleBias(sampler_SplatMap0, vs_TEXCOORD11.xy, _GlobalMipBias.x),_NightSplatMap0.SampleBias(sampler_SplatMap0, vs_TEXCOORD11.xy, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _116 = lerp(_SplatMap1.SampleBias(sampler_SplatMap0, vs_TEXCOORD11.zw, _GlobalMipBias.x),_NightSplatMap1.SampleBias(sampler_SplatMap0, vs_TEXCOORD11.zw, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _127 = lerp(_SplatMap2.SampleBias(sampler_SplatMap0, vs_TEXCOORD12.xy, _GlobalMipBias.x),_NightSplatMap2.SampleBias(sampler_SplatMap0, vs_TEXCOORD12.xy, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    float3 _149 = lerp(_SplatMap3.SampleBias(sampler_SplatMap0, vs_TEXCOORD12.zw, _GlobalMipBias.x),_NightSplatMap3.SampleBias(sampler_SplatMap0, vs_TEXCOORD12.zw, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _139 = float4(_149.x, _149.y, _149.z, _139.w);
    _152.x = _74.y + _74.x;
    _152.x = _74.z + _152.x;
    _152.x = _74.w + _152.x;
    _152.x += 6.103515625e-05f;
    _179 = 1.0f / _152.x;
    _183 = _74 * _179.xxxx;
    _152 = _103 * _SplatColor0.xyz;
    _198 = _116 * _SplatColor1.xyz;
    _205 = _127 * _SplatColor2.xyz;
    float3 _219 = _139.xyz * _SplatColor3.xyz;
    _212 = float4(_219.x, _219.y, _219.z, _212.w);
    float2 _232 = float2(_Saturation0, _Saturation1) * (-0.00999999977648258209228515625f).xx;
    _222 = float3(_232.x, _232.y, _222.z);
    _236 = (float2(_Saturation0, _Saturation1) * 0.00999999977648258209228515625f.xx) + 1.0f.xx;
    _247 = dot(_152, float3(0.21267290413379669189453125f, 0.715152204036712646484375f, 0.072175003588199615478515625f));
    _222.x *= _247;
    float3 _266 = (_152 * _236.xxx) + _222.xxx;
    _259 = float4(_266.x, _266.y, _266.z, _259.w);
    _152.x = dot(_198, float3(0.21267290413379669189453125f, 0.715152204036712646484375f, 0.072175003588199615478515625f));
    _222.x = _222.y * _152.x;
    _222 = (_198 * _236.yyy) + _222.xxx;
    float2 _293 = float2(_Saturation2, _Saturation3) * (-0.00999999977648258209228515625f).xx;
    _285 = float3(_293.x, _293.y, _285.z);
    _296 = (float2(_Saturation2, _Saturation3) * 0.00999999977648258209228515625f.xx) + 1.0f.xx;
    _152.x = dot(_205, float3(0.21267290413379669189453125f, 0.715152204036712646484375f, 0.072175003588199615478515625f));
    _179 = _285.x * _152.x;
    float3 _319 = (_205 * _296.xxx) + _179.xxx;
    _312 = float4(_319.x, _319.y, _319.z, _312.w);
    _152.x = dot(_212.xyz, float3(0.21267290413379669189453125f, 0.715152204036712646484375f, 0.072175003588199615478515625f));
    _179 = _285.y * _152.x;
    _285 = (_212.xyz * _296.yyy) + _179.xxx;
    _152 = _183.yyy * _222;
    _152 = (_259.xyz * _183.xxx) + _152;
    _152 = (_312.xyz * _183.zzz) + _152;
    _152 = (_285 * _183.www) + _152;
    float2 _373 = RecoveredNormalPacking(_BumpMap0.SampleBias(sampler_BumpMap0, vs_TEXCOORD11.xy, _GlobalMipBias.x)).yw;
    _103 = float3(_373.x, _373.y, _103.z);
    float2 _383 = (_103.yx * 2.0f.xx) + (-1.0f).xx;
    _198 = float3(_383.x, _383.y, _198.z);
    _247 = dot(_198.xy, _198.xy);
    _247 = min(_247, 1.0f);
    _247 = (-_247) + 1.0f;
    _247 = sqrt(_247);
    _205.z = max(_247, 1.000000016862383526387164645044e-16f);
    float2 _408 = _198.xy * _BumpScale0.xx;
    _205 = float3(_408.x, _408.y, _205.z);
    float2 _420 = RecoveredNormalPacking(_BumpMap1.SampleBias(sampler_BumpMap0, vs_TEXCOORD11.zw, _GlobalMipBias.x)).yw;
    _103 = float3(_420.x, _420.y, _103.z);
    float2 _426 = (_103.yx * 2.0f.xx) + (-1.0f).xx;
    _198 = float3(_426.x, _426.y, _198.z);
    _247 = dot(_198.xy, _198.xy);
    _247 = min(_247, 1.0f);
    _247 = (-_247) + 1.0f;
    _247 = sqrt(_247);
    _212.z = max(_247, 1.000000016862383526387164645044e-16f);
    float2 _455 = _198.xy * float2(float2(_BumpScale1, _BumpScale1));
    _212 = float4(_455.x, _455.y, _212.z, _212.w);
    _198 = _183.yyy * _212.xyz;
    _198 = (_183.xxx * _205) + _198;
    float2 _478 = RecoveredNormalPacking(_BumpMap2.SampleBias(sampler_BumpMap0, vs_TEXCOORD12.xy, _GlobalMipBias.x)).yw;
    _103 = float3(_478.x, _478.y, _103.z);
    float2 _484 = (_103.yx * 2.0f.xx) + (-1.0f).xx;
    _205 = float3(_484.x, _484.y, _205.z);
    _247 = dot(_205.xy, _205.xy);
    _247 = min(_247, 1.0f);
    _247 = (-_247) + 1.0f;
    _247 = sqrt(_247);
    _212.z = max(_247, 1.000000016862383526387164645044e-16f);
    float2 _513 = _205.xy * float2(float2(_BumpScale2, _BumpScale2));
    _212 = float4(_513.x, _513.y, _212.z, _212.w);
    _198 = (_183.zzz * _212.xyz) + _198;
    float2 _532 = RecoveredNormalPacking(_BumpMap3.SampleBias(sampler_BumpMap0, vs_TEXCOORD12.zw, _GlobalMipBias.x)).yw;
    _103 = float3(_532.x, _532.y, _103.z);
    float2 _538 = (_103.yx * 2.0f.xx) + (-1.0f).xx;
    _205 = float3(_538.x, _538.y, _205.z);
    _247 = dot(_205.xy, _205.xy);
    _247 = min(_247, 1.0f);
    _247 = (-_247) + 1.0f;
    _247 = sqrt(_247);
    _212.z = max(_247, 1.000000016862383526387164645044e-16f);
    float2 _566 = _205.xy * float2(float2(_BumpScale3, _BumpScale3));
    _212 = float4(_566.x, _566.y, _212.z, _212.w);
    _198 = (_183.www * _212.xyz) + _198;
    _222.z = _198.z + 0.00999999977648258209228515625f;
    _222 = float3(_198.xy.x, _198.xy.y, _222.z);
    _247 = dot(_222, _222);
    _247 = rsqrt(_247);
    _198 = _222 * _247.xxx;
    float2 _603 = _MetallicGlossMap0.SampleBias(sampler_MetallicGlossMap0, vs_TEXCOORD11.xy, _GlobalMipBias.x).xw;
    _103 = float3(_603.x, _603.y, _103.z);
    _259 = float4(_183.xy.x, _259.y, _183.xy.y, _259.w);
    _259.y = 1.0f;
    _259.w = 1.0f;
    _612 = _MetallicGlossMap1.SampleBias(sampler_MetallicGlossMap0, vs_TEXCOORD11.zw, _GlobalMipBias.x).xw;
    _236 = _259.zw * _612;
    float2 _633 = (_103.xy * _259.xy) + _236;
    _222 = float3(_633.x, _633.y, _222.z);
    _612 = _MetallicGlossMap2.SampleBias(sampler_MetallicGlossMap0, vs_TEXCOORD12.xy, _GlobalMipBias.x).xw;
    _259 = float4(_183.zw.x, _259.y, _183.zw.y, _259.w);
    _259.y = 1.0f;
    _259.w = 1.0f;
    float2 _658 = (_612 * _259.xy) + _222.xy;
    _222 = float3(_658.x, _658.y, _222.z);
    _612 = _MetallicGlossMap3.SampleBias(sampler_MetallicGlossMap0, vs_TEXCOORD12.zw, _GlobalMipBias.x).xw;
    float2 _677 = (_612 * _259.zw) + _222.xy;
    _222 = float3(_677.x, _677.y, _222.z);
    _183.x = dot(_183, float4(_Smoothness0, _Smoothness1, _Smoothness2, _Smoothness3));
    _697 = unity_OrthoParams.w == 0.0f;
    float3 _709 = (-vs_TEXCOORD1) + _WorldSpaceCameraPos;
    _259 = float4(_709.x, _709.y, _709.z, _259.w);
    _712.x = dot(_259.xyz, _259.xyz);
    _712.x = rsqrt(_712.x);
    float3 _727 = _712.xxx * _259.xyz;
    _259 = float4(_727.x, _727.y, _727.z, _259.w);
    _285.x = unity_MatrixV[0].z;
    _285.y = unity_MatrixV[1].z;
    _285.z = unity_MatrixV[2].z;
    float3 _743;
    if (_697)
    {
        _743 = _259.xyz;
    }
    else
    {
        _743 = _285;
    }
    _205 = _743;
    float3 _757 = vs_TEXCOORD2.zxy * vs_TEXCOORD3.yzx;
    _212 = float4(_757.x, _757.y, _757.z, _212.w);
    float3 _768 = (vs_TEXCOORD2.yzx * vs_TEXCOORD3.zxy) + (-_212.xyz);
    _212 = float4(_768.x, _768.y, _768.z, _212.w);
    float3 _775 = _212.xzy * vs_TEXCOORD3.www;
    _212 = float4(_775.x, _775.y, _775.z, _212.w);
    _778.x = vs_TEXCOORD3.x;
    _778.y = _212.x;
    _778.z = vs_TEXCOORD2.x;
    _259.x = dot(_198, _778);
    _778.x = vs_TEXCOORD3.y;
    _778.y = _212.z;
    _778.z = vs_TEXCOORD2.y;
    _259.y = dot(_198, _778);
    _212.x = vs_TEXCOORD3.z;
    _212.z = vs_TEXCOORD2.z;
    _259.z = dot(_198, _212.xyz);
    _712.x = dot(_259.xyz, _259.xyz);
    _712.x = max(_712.x, 1.1754943508222875079687365372222e-38f);
    _712.x = rsqrt(_712.x);
    float3 _835 = _712.xxx * _259.xyz;
    _259 = float4(_835.x, _835.y, _835.z, _259.w);
    _247 = dot(_205, _205);
    _247 = max(_247, 6.103515625e-05f);
    _247 = rsqrt(_247);
    _198 = _247.xxx * _205;
    float3 _859 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres0.xyz);
    _312 = float4(_859.x, _859.y, _859.z, _312.w);
    float3 _868 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres1.xyz);
    _862 = float4(_868.x, _868.y, _868.z, _862.w);
    _871 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres2.xyz);
    _879 = vs_TEXCOORD1 + (-_CascadeShadowSplitSpheres3.xyz);
    _312.x = dot(_312.xyz, _312.xyz);
    _312.y = dot(_862.xyz, _862.xyz);
    _312.z = dot(_871, _871);
    _312.w = dot(_879, _879);
    _909 = bool4(_312.x < _CascadeShadowSplitSphereRadii.x, _312.y < _CascadeShadowSplitSphereRadii.y, _312.z < _CascadeShadowSplitSphereRadii.z, _312.w < _CascadeShadowSplitSphereRadii.w);
    _212.x = float(_909.x);
    _212.y = float(_909.y);
    _212.z = float(_909.z);
    _212.w = float(_909.w);
    _778.x = _909.x ? (-1.0f) : (-0.0f);
    _778.y = _909.y ? (-1.0f) : (-0.0f);
    _778.z = _909.z ? (-1.0f) : (-0.0f);
    _778 = _212.yzw + _778;
    float3 _949 = max(_778, 0.0f.xxx);
    _212 = float4(_212.x, _949.x, _949.y, _949.z);
    _952 = dot(_212, float4(4.0f, 3.0f, 2.0f, 1.0f));
    _952 = (-_952) + 4.0f;
    _962 = uint(_952);
    _966 = int(_962) << 2;
    float3 _977 = vs_TEXCOORD1.yyy * _MainLightWorldToShadow[_966 + 1].xyz;
    _312 = float4(_977.x, _977.y, _977.z, _312.w);
    float3 _989 = (_MainLightWorldToShadow[_966].xyz * vs_TEXCOORD1.xxx) + _312.xyz;
    _312 = float4(_989.x, _989.y, _989.z, _312.w);
    float3 _1002 = (_MainLightWorldToShadow[_966 + 2].xyz * vs_TEXCOORD1.zzz) + _312.xyz;
    _312 = float4(_1002.x, _1002.y, _1002.z, _312.w);
    float3 _1012 = _312.xyz + _MainLightWorldToShadow[_966 + 3].xyz;
    _312 = float4(_1012.x, _1012.y, _1012.z, _312.w);
    _966 = _1019;
    _1020 = max(_1015, _1021);
    _1020 = int(uint(_1020) & 1u);
    _1027 = 0 - _1020;
    _966 = (_966 != 0) ? _1027 : _1020;
    _1035 = 0 < _966;
    float2 _1040;
    if (_1035)
    {
        _1040 = _ScaledScreenParams.yx;
    }
    else
    {
        _1040 = _ScaledScreenParams.xy;
    }
    _712 = _1040;
    _712 = 1.0f.xx / float2(_712);
    float2 _1059 = _712 * _57.xy;
    _862 = float4(_1059.x, _1059.y, _862.z, _862.w);
    _712.x = (_862.y * _ScaleBiasRt.x) + _ScaleBiasRt.y;
    _862.z = (-_712.x) + 1.0f;
    if (_EnableProbeVolumes != 0u)
    {
        _712.x = trunc(_FrameIndex_Weights.x);
        _712 = (_712.xx * float2(2.0829999446868896484375f, 4.867000102996826171875f)) + _57.xy;
        _712.x = dot(_712, float2(0.067110560834407806396484375f, 0.005837149918079376220703125f));
        _712.x = frac(_712.x);
        _712.x *= 52.98291778564453125f;
        _712.x = frac(_712.x);
        _236 = _712.xx * float2(100.0f, 1000.0f);
        _236 = frac(_236);
        _236 += (-0.5f).xx;
        _871 = _236.yyy * unity_MatrixInvV[0].xyz;
        _871 = (unity_MatrixInvV[1].xyz * _236.xxx) + _871;
        _871 = (_205 * _247.xxx) + _871;
        _1150 = 0.0f < _MinEntryPos_Noise.w;
        _712.x *= _MinEntryPos_Noise.w;
        _871 = (_712.xxx * _871) + vs_TEXCOORD1;
        float3 _1167;
        if (_1150)
        {
            _1167 = _871;
        }
        else
        {
            _1167 = vs_TEXCOORD1;
        }
        _871 = _1167;
        _871 += (-_Offset_LayerCount.xyz);
        _871 = (_259.xyz * _Biases_NormalizationClamp.xxx) + _871;
        _871 = (_198 * _Biases_NormalizationClamp.yyy) + _871;
        _879 = _871 * _MaxLoadedCellInEntries_RcpIndirectionEntryDim.www;
        _879 = floor(_879);
        _1204 = bool4(_879.xyzx.x >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.x, _879.xyzx.y >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.y, _879.xyzx.z >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.z, _879.xyzx.w >= _MinLoadedCellInEntries_IndirectionEntryDim.xyzx.w).xyz;
        _1035 = _1204.y && _1204.x;
        _1035 = _1204.z && _1035;
        _1204 = bool4(_MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.x >= _879.xyzx.x, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.y >= _879.xyzx.y, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.z >= _879.xyzx.z, _MaxLoadedCellInEntries_RcpIndirectionEntryDim.xyzx.w >= _879.xyzx.w).xyz;
        _1150 = _1204.y && _1204.x;
        _1150 = _1204.z && _1150;
        _1035 = _1150 && _1035;
        if (_1035)
        {
            float3 _1249 = _879 + (-_MinEntryPos_Noise.xyz);
            _1243 = float4(_1249.x, _1249.y, _1249.z, _1243.w);
            _1254 = uint3(_1243.xyz);
            _966 = (int(_1254.y) * int(_EntryCount_X_XY_LeakReduction.x)) + int(_1254.x);
            _966 = (int(_1254.z) * int(_EntryCount_X_XY_LeakReduction.y)) + _966;
            _1254 = uint3(_APVResCellIndices.Load(_966 * 12 + 0), _APVResCellIndices.Load(_966 * 12 + 4), _APVResCellIndices.Load(_966 * 12 + 8));
            _962 = _1254.x >> 29u;
            _712.x = float(_962);
            _712.x *= 1.58496248722076416015625f;
            _712.x = exp2(_712.x);
            _712.x = round(_712.x);
            uint3 _1320 = _1254 & uint3(536870911u, 1023u, 1023u);
            _1315 = uint4(_1320.x, _1320.y, _1320.z, _1315.w);
            uint _1324 = _1254.y;
            int _1327 = 10;
            int _1328 = 10;
            uint _1330 = _1254.z;
            int _1333 = 10;
            int _1334 = 10;
            uint _1337 = _1254.z;
            int _1340 = 20;
            int _1341 = 10;
            uint _1343 = _1254.y;
            int _1346 = 20;
            int _1347 = 10;
            _1323 = uint4(_14(_1324, _1327, _1328), _14(_1330, _1333, _1334), _14(_1337, _1340, _1341), _14(_1343, _1346, _1347));
            _1150 = int(_1254.x) != (-1);
            _879 = ((-_879) * _MinLoadedCellInEntries_IndirectionEntryDim.www) + _871;
            _712.x *= _PoolDim_MinBrickSize.w;
            _879 /= _712.xxx;
            _879 = floor(_879);
            uint3 _1376 = uint3(_879);
            _1374 = uint4(_1376.x, _1376.y, _1376.z, _1374.w);
            uint3 _1383 = min(_1374.xyz, uint3(26u, 26u, 26u));
            _1374 = uint4(_1383.x, _1383.y, _1383.z, _1374.w);
            _1388.x = 0 - int(_1315.y);
            int2 _1400 = int2(0, 0) - int2(_1323.xw);
            _1388 = int3(_1388.x, _1400.x, _1400.y);
            uint3 _1407 = _1374.xyz + uint3(_1388);
            _1374 = uint4(_1407.x, _1407.y, _1407.z, _1374.w);
            _1323.x = _1315.z;
            _1204 = bool4(_1374.xyzx.x < _1323.xyzx.x, _1374.xyzx.y < _1323.xyzx.y, _1374.xyzx.z < _1323.xyzx.z, _1374.xyzx.w < _1323.xyzx.w).xyz;
            _1035 = _1204.y && _1204.x;
            _1035 = _1204.z && _1035;
            if (_1035)
            {
                _966 = int(_1323.y) * int(_1315.z);
                _1027 = (int(_1374.x) * int(_1323.y)) + int(_1374.y);
                _966 = (int(_1374.z) * _966) + _1027;
                _966 = (int(_1315.x) * 243) + _966;
                _962 = _APVResIndex.Load(_966 * 4 + 0);
            }
            else
            {
                _962 = 4294967295u;
            }
            _962 = _1150 ? _962 : 4294967295u;
        }
        else
        {
            _962 = 4294967295u;
        }
        _1020 = int((int(_962) != (-1)) ? 4294967295u : 0u);
        _1027 = ~_1020;
        if (_1020 != 0)
        {
            _1489 = _962 >> 28u;
            _962 &= 268435455u;
            _712.x = float(_962);
            _1499 = _712.x * _RcpPoolDim_XY.w;
            _879.z = floor(_1499);
            _1499 = _PoolDim_MinBrickSize.y * _PoolDim_MinBrickSize.x;
            _712.x = ((-_879.z) * _1499) + _712.x;
            _1499 = _712.x * _RcpPoolDim_XY.x;
            _879.y = floor(_1499);
            _712.x = ((-_879.y) * _PoolDim_MinBrickSize.x) + _712.x;
            _879.x = floor(_712.x);
            _712.x = float(_1489);
            _712.x *= 1.58496248722076416015625f;
            _712.x = exp2(_712.x);
            _712.x *= _PoolDim_MinBrickSize.w;
            _871 /= _712.xxx;
            _871 = frac(_871);
            _879 += 0.5f.xxx;
            _871 = (_871 * 3.0f.xxx) + _879;
            _871 *= _RcpPoolDim_XY.xyz;
            _1035 = int(_EntryCount_X_XY_LeakReduction.z) == 2;
            if (_1035)
            {
                _879 = (_871 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                float3 _1597 = frac(_879.yzx);
                _1243 = float4(_1597.x, _1597.y, _1597.z, _1243.w);
                uint3 _1602 = uint3(int3(_879));
                _1323 = uint4(_1602.x, _1602.y, _1602.z, _1323.w);
                _1323.w = 0u;
                _712.x = _APVResValidity.Load(int4(int3(_1323.xyz), int(_1323.w))).x;
                _1489 = uint(_Offset_LayerCount.w);
                _1622 = int(_1489) == 1;
                _1499 = _712.x * 255.0f;
                _1630 = uint(_1499);
                _1633 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                _1633 = int(uint(_1633) | _ProbeVolumeLayerMask.z);
                _1633 = int(uint(_1633) | _ProbeVolumeLayerMask.w);
                _1633 = int(uint(_1633) & asuint(unity_RenderingLayer.x));
                float _1671;
                if (_1633 != 0)
                {
                    _1671 = unity_RenderingLayer.x;
                }
                else
                {
                    _1671 = asfloat(-1);
                }
                _1667 = _1671;
                _1681 = int4(asuint(_1667.xxxx) & _ProbeVolumeLayerMask);
                float _1693;
                if (_1681.x != 0)
                {
                    _1693 = _712.x;
                }
                else
                {
                    _1693 = 0.0f;
                }
                _1667 = _1693;
                uint3 _1707 = asuint(_712.xxx) >> uint3(8u, 16u, 24u);
                _1374 = uint4(_1707.x, _1707.y, _1707.z, _1374.w);
                _712.x = asfloat(asuint(_1667) | _1374.x);
                float _1720;
                if (_1681.y != 0)
                {
                    _1720 = _712.x;
                }
                else
                {
                    _1720 = _1667;
                }
                _712.x = _1720;
                _1667 = asfloat(_1374.y | asuint(_712.x));
                float _1739;
                if (_1681.z != 0)
                {
                    _1739 = _1667;
                }
                else
                {
                    _1739 = _712.x;
                }
                _712.x = _1739;
                _1667 = asfloat(_1374.z | asuint(_712.x));
                float _1758;
                if (_1681.w != 0)
                {
                    _1758 = _1667;
                }
                else
                {
                    _1758 = _712.x;
                }
                _712.x = _1758;
                _962 = asuint(_712.x) & 255u;
                _962 = _1622 ? _1630 : _962;
                _1489 = _AntiLeakData.Load(_962 * 4 + 0);
                _1323 = _1489.xxxx & uint4(4u, 2u, 32u, 16u);
                _1790 = float4(_1323);
                _1790 = min(_1790, 1.0f.xxxx);
                float2 _1805 = (_1790.yw * _1243.zx) + (-_1243.zx);
                _1796 = float3(_1805.x, _1796.y, _1805.y);
                float2 _1812 = _1790.xz + _1796.xz;
                _879 = float3(_1812.x, _1812.y, _879.z);
                uint2 _1821 = _1489.xx & uint2(256u, 128u);
                _1815 = uint3(_1821.x, _1815.y, _1821.y);
                float2 _1826 = float2(_1815.xz);
                _1796 = float3(_1826.x, _1796.y, _1826.y);
                float2 _1831 = min(_1796.xz, 1.0f.xx);
                _1796 = float3(_1831.x, _1796.y, _1831.y);
                _1499 = (_1796.z * _1243.y) + (-_1243.y);
                _879.z = _1499 + _1796.x;
                _879 = (_879 * _RcpPoolDim_XY.xyz) + _871;
                _1790 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _879, 0.0f).wxyz;
                _1864 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _879, 0.0f);
                _1871 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _879, 0.0f);
                bool2 _1885 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zzww.x, 0.0f.xxxx.y < _FrameIndex_Weights.zzww.y, 0.0f.xxxx.z < _FrameIndex_Weights.zzww.z, 0.0f.xxxx.w < _FrameIndex_Weights.zzww.w).xz;
                _1878 = bool3(_1885.x, _1878.y, _1885.y);
                if (_1878.x)
                {
                    _1892 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _879, 0.0f);
                }
                else
                {
                    _1892.x = 0.0f;
                    _1892.y = 0.0f;
                    _1892.z = 0.0f;
                    _1892.w = 0.0f;
                }
                if (_1878.z)
                {
                    _879 = (_879 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _1916 = uint3(int3(_879));
                    _1374 = uint4(_1916.x, _1916.y, _1916.z, _1374.w);
                    _1374.w = 0u;
                    _1499 = _SkyShadingDirectionIndicesTex.Load(int4(int3(_1374.xyz), int(_1374.w))).x;
                    _1499 *= 255.0f;
                    _1630 = uint(_1499);
                    _1934 = int(_1630) == 255;
                    _879 = float3(asfloat(_SkyPrecomputedDirections.Load(_1630 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_1630 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_1630 * 12 + 8)));
                    float3 _1959;
                    if (_1934)
                    {
                        _1959 = 0.0f.xxx;
                    }
                    else
                    {
                        _1959 = _879;
                    }
                    _879 = _1959;
                }
                else
                {
                    _879.x = 0.0f;
                    _879.y = 0.0f;
                    _879.z = 0.0f;
                }
                _1035 = int(_962) != 255;
                if (_1035)
                {
                    uint _1977 = _1489;
                    int _1978 = 1;
                    int _1979 = 2;
                    uint _1982 = _1489;
                    int _1983 = 4;
                    int _1984 = 2;
                    uint _1987 = _1489;
                    int _1988 = 7;
                    int _1989 = 2;
                    uint _1992 = _1489;
                    int _1993 = 10;
                    int _1994 = 2;
                    _1975 = uint4(_14(_1977, _1978, _1979), _14(_1982, _1983, _1984), _14(_1987, _1988, _1989), _14(_1992, _1993, _1994));
                    uint3 _2002 = _1489.xxx & uint3(1u, 8u, 64u);
                    _1997 = uint4(_2002.x, _2002.y, _2002.z, _1997.w);
                    float3 _2008 = float3(_1997.xyz);
                    _2005 = float4(_2008.x, _2008.y, _2008.z, _2005.w);
                    _2011 = int4(_1975) + int4(-1, -1, -1, -1);
                    _2016 = float4(_2011);
                    _712.x = (_2016.x * _1243.z) + _2005.x;
                    float2 _2030 = min(_2005.yz, 1.0f.xx);
                    _2005 = float4(_2030.x, _2030.y, _2005.z, _2005.w);
                    float2 _2040 = (_2016.yz * _1243.xy) + _2005.xy;
                    _2016 = float4(_2040.x, _2040.y, _2016.z, _2016.w);
                    _712.x *= _2016.x;
                    _2005.x = _2016.y * _712.x;
                    _2055 = _1489.xxxx >> uint4(9u, 9u, 18u, 18u);
                    uint _2065 = _1489;
                    int _2066 = 13;
                    int _2067 = 2;
                    uint _2071 = _1489;
                    int _2072 = 16;
                    int _2073 = 2;
                    uint _2076 = _1489;
                    int _2077 = 9;
                    int _2078 = 1;
                    uint _2082 = _1489;
                    int _2083 = 19;
                    int _2084 = 2;
                    _2062 = uint4(_14(_2065, _2066, _2067), _14(_2071, _2072, _2073), _14(_2076, _2077, _2078), _14(_2082, _2083, _2084));
                    _1499 = float(_2062.z);
                    _1499 = (_2016.w * _1243.z) + _1499;
                    _2097 = _2055 & uint4(8u, 64u, 8u, 64u);
                    _2101 = float4(_2097);
                    _2101 = min(_2101, 1.0f.xxxx);
                    int3 _2110 = int3(_2062.xyw) + int3(-1, -1, -1);
                    _2011 = int4(_2110.x, _2011.y, _2110.y, _2110.z);
                    float3 _2115 = float3(_2011.xzw);
                    _2016 = float4(_2115.x, _2016.y, _2115.y, _2115.z);
                    float2 _2125 = (_2016.xz * _1243.xy) + _2101.xy;
                    _2016 = float4(_2125.x, _2016.y, _2125.y, _2016.w);
                    _1499 *= _2016.x;
                    _2005.y = _2016.z * _1499;
                    uint _2138 = _1489;
                    int _2139 = 22;
                    int _2140 = 2;
                    uint _2144 = _1489;
                    int _2145 = 25;
                    int _2146 = 2;
                    uint _2150 = _1489;
                    int _2151 = 18;
                    int _2152 = 1;
                    uint3 _2154 = uint3(_14(_2138, _2139, _2140), _14(_2144, _2145, _2146), _14(_2150, _2151, _2152));
                    _2062 = uint4(_2154.x, _2154.y, _2154.z, _2062.w);
                    _179 = float(_2062.z);
                    _179 = (_2016.w * _1243.z) + _179;
                    int2 _2171 = int2(_2062.xy) + int2(-1, -1);
                    _2011 = int4(_2171.x, _2011.y, _2171.y, _2011.w);
                    float2 _2176 = float2(_2011.xz);
                    _2016 = float4(_2176.x, _2016.y, _2176.y, _2016.w);
                    float2 _2186 = (_2016.xz * _1243.xy) + _2101.zw;
                    _2016 = float4(_2186.x, _2016.y, _2186.y, _2016.w);
                    _179 *= _2016.x;
                    _2005.z = _2016.z * _179;
                    _712.x = (_712.x * _2016.y) + _2005.y;
                    _712.x = (_179 * _2016.z) + _712.x;
                    _712.x = max(_712.x, 9.9999997473787516355514526367188e-05f);
                    _712.x = 1.0f / _712.x;
                    float3 _2228 = _712.xxx * _2005.xyz;
                    _2016 = float4(_2228.x, _2228.y, _2228.z, _2016.w);
                    _2231 = _1790.yzw * _2016.xxx;
                    _1790.y = _1864.w;
                    _1790.z = _1871.w;
                    _2243 = _2016.xxx * _1790.xyz;
                    _2249 = _1864.xyz * _2016.xxx;
                    _2255 = _1871.xyz * _2016.xxx;
                    _1892 *= _2016.xxxx;
                    bool2 _2269 = bool4(_2016.yyyz.x != 0.0f.xxxx.x, _2016.yyyz.y != 0.0f.xxxx.y, _2016.yyyz.z != 0.0f.xxxx.z, _2016.yyyz.w != 0.0f.xxxx.w).xw;
                    _2265 = bool4(_2269.x, _2265.y, _2265.z, _2269.y);
                    if (_2265.x)
                    {
                        _1997 = _2055.yyyy & uint4(4u, 2u, 32u, 16u);
                        _2005 = float4(_1997);
                        _2005 = min(_2005, 1.0f.xxxx);
                        float2 _2292 = (_2005.yw * _1243.zx) + (-_1243.zx);
                        _2283 = float3(_2292.x, _2283.y, _2292.y);
                        float2 _2299 = _2283.xz + _2005.xz;
                        _2005 = float4(_2299.x, _2299.y, _2005.z, _2005.w);
                        uint2 _2304 = _2055.yy & uint2(256u, 128u);
                        _2055 = uint4(_2304.x, _2304.y, _2055.z, _2055.w);
                        float2 _2310 = float2(_2055.xy);
                        _2307 = float4(_2310.x, _2310.y, _2307.z, _2307.w);
                        float2 _2315 = min(_2307.xy, 1.0f.xx);
                        _2307 = float4(_2315.x, _2315.y, _2307.z, _2307.w);
                        _712.x = (_2307.y * _1243.y) + (-_1243.y);
                        _2005.z = _712.x + _2307.x;
                        float3 _2341 = (_2005.xyz * _RcpPoolDim_XY.xyz) + _871;
                        _2005 = float4(_2341.x, _2341.y, _2341.z, _2005.w);
                        _2344 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _2005.xyz, 0.0f);
                        _2101 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _2005.xyz, 0.0f);
                        _2357 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _2005.xyz, 0.0f);
                        if (_1878.x)
                        {
                            _2005 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _2005.xyz, 0.0f);
                        }
                        else
                        {
                            _2005.x = 0.0f;
                            _2005.y = 0.0f;
                            _2005.z = 0.0f;
                            _2005.w = 0.0f;
                        }
                        _2307.x = _2344.w;
                        _2307.y = _2101.w;
                        _2307.z = _2357.w;
                        _2231 = (_2344.xyz * _2016.yyy) + _2231;
                        _2243 = (_2307.xyz * _2016.yyy) + _2243;
                        _2249 = (_2101.xyz * _2016.yyy) + _2249;
                        _2255 = (_2357.xyz * _2016.yyy) + _2255;
                        _1892 = (_2005 * _2016.yyyy) + _1892;
                    }
                    if (_2265.w)
                    {
                        _1997 = _2055.wwww & uint4(4u, 2u, 32u, 16u);
                        _2005 = float4(_1997);
                        _2005 = min(_2005, 1.0f.xxxx);
                        float2 _2441 = (_2005.yw * _1243.zx) + (-_1243.zx);
                        _1243 = float4(_2441.x, _1243.y, _2441.y, _1243.w);
                        float2 _2448 = _1243.xz + _2005.xz;
                        _2005 = float4(_2448.x, _2448.y, _2005.z, _2005.w);
                        uint2 _2453 = _2055.ww & uint2(256u, 128u);
                        _1254 = uint3(_2453.x, _1254.y, _2453.y);
                        float2 _2458 = float2(_1254.xz);
                        _1243 = float4(_2458.x, _1243.y, _2458.y, _1243.w);
                        float2 _2463 = min(_1243.xz, 1.0f.xx);
                        _1243 = float4(_2463.x, _1243.y, _2463.y, _1243.w);
                        _712.x = (_1243.z * _1243.y) + (-_1243.y);
                        _2005.z = _712.x + _1243.x;
                        float3 _2489 = (_2005.xyz * _RcpPoolDim_XY.xyz) + _871;
                        _1243 = float4(_2489.x, _2489.y, _2489.z, _1243.w);
                        _2005 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _1243.xyz, 0.0f);
                        _2307 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _1243.xyz, 0.0f);
                        _2344 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _1243.xyz, 0.0f);
                        if (_1878.x)
                        {
                            _1243 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _1243.xyz, 0.0f);
                        }
                        else
                        {
                            _1243.x = 0.0f;
                            _1243.y = 0.0f;
                            _1243.z = 0.0f;
                            _1243.w = 0.0f;
                        }
                        _2101.x = _2005.w;
                        _2101.y = _2307.w;
                        _2101.z = _2344.w;
                        _2231 = (_2005.xyz * _2016.zzz) + _2231;
                        _2243 = (_2101.xyz * _2016.zzz) + _2243;
                        _2249 = (_2307.xyz * _2016.zzz) + _2249;
                        _2255 = (_2344.xyz * _2016.zzz) + _2255;
                        _1892 = (_1243 * _2016.zzzz) + _1892;
                    }
                }
                else
                {
                    _2231 = _1790.yzw;
                    _2243.x = _1790.x;
                    _2243.y = _1864.w;
                    _2243.z = _1871.w;
                    _2249 = _1864.xyz;
                    _2255 = _1871.xyz;
                }
            }
            else
            {
                _1035 = int(_EntryCount_X_XY_LeakReduction.z) == 1;
                if (_1035)
                {
                    float3 _2597 = (_871 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    _1243 = float4(_2597.x, _2597.y, _2597.z, _1243.w);
                    uint3 _2603 = uint3(int3(_1243.xyz));
                    _1323 = uint4(_2603.x, _2603.y, _2603.z, _1323.w);
                    _1323.w = 0u;
                    _712.x = _APVResValidity.Load(int4(int3(_1323.xyz), int(_1323.w))).x;
                    _1489 = uint(_Offset_LayerCount.w);
                    _1622 = int(_1489) == 1;
                    _1499 = _712.x * 255.0f;
                    _1630 = uint(_1499);
                    _1633 = int(_ProbeVolumeLayerMask.y | _ProbeVolumeLayerMask.x);
                    _1633 = int(uint(_1633) | _ProbeVolumeLayerMask.z);
                    _1633 = int(uint(_1633) | _ProbeVolumeLayerMask.w);
                    _1633 = int(uint(_1633) & asuint(unity_RenderingLayer.x));
                    float _2655;
                    if (_1633 != 0)
                    {
                        _2655 = unity_RenderingLayer.x;
                    }
                    else
                    {
                        _2655 = asfloat(-1);
                    }
                    _1667 = _2655;
                    _1681 = int4(asuint(_1667.xxxx) & _ProbeVolumeLayerMask);
                    float _2673;
                    if (_1681.x != 0)
                    {
                        _2673 = _712.x;
                    }
                    else
                    {
                        _2673 = 0.0f;
                    }
                    _1667 = _2673;
                    uint3 _2683 = asuint(_712.xxx) >> uint3(8u, 16u, 24u);
                    _1315 = uint4(_2683.x, _2683.y, _2683.z, _1315.w);
                    _712.x = asfloat(asuint(_1667) | _1315.x);
                    float _2696;
                    if (_1681.y != 0)
                    {
                        _2696 = _712.x;
                    }
                    else
                    {
                        _2696 = _1667;
                    }
                    _712.x = _2696;
                    _1667 = asfloat(_1315.y | asuint(_712.x));
                    float _2715;
                    if (_1681.z != 0)
                    {
                        _2715 = _1667;
                    }
                    else
                    {
                        _2715 = _712.x;
                    }
                    _712.x = _2715;
                    _1667 = asfloat(_1315.z | asuint(_712.x));
                    float _2734;
                    if (_1681.w != 0)
                    {
                        _2734 = _1667;
                    }
                    else
                    {
                        _2734 = _712.x;
                    }
                    _712.x = _2734;
                    _962 = asuint(_712.x) & 255u;
                    _962 = _1622 ? _1630 : _962;
                    _1622 = int(_962) != 255;
                    if (_1622)
                    {
                        float3 _2759 = frac(_1243.xyz);
                        _1243 = float4(_2759.x, _2759.y, _2759.z, _1243.w);
                        float3 _2766 = (-_1243.xyz) + 1.0f.xxx;
                        _1871 = float4(_2766.x, _2766.y, _2766.z, _1871.w);
                        _179 = _1871.y * _1871.x;
                        _1499 = _1871.z * _179;
                        _1323 = _962.xxxx & uint4(1u, 2u, 4u, 8u);
                        _952 = float(int(_1323.x));
                        _1864 = _1243.xxyy * _1871.yyxx;
                        _2016 = _1871.zzzz * _1864.yyww;
                        uint3 _2799 = min(_1323.yzw, uint3(1u, 1u, 1u));
                        _1315 = uint4(_2799.x, _2799.y, _1315.z, _2799.z);
                        _2802 = float3(int3(_1315.xyw));
                        _1790 = _2016 * _2802.xxyy;
                        _1499 = (_1499 * _952) + _1790.y;
                        _1499 = (_2016.w * _2802.y) + _1499;
                        _1667 = _1243.y * _1243.x;
                        _1796.x = _1871.z * _1667;
                        _2834 = _2802.z * _1796.x;
                        _1499 = (_1796.x * _2802.z) + _1499;
                        _179 = _1243.z * _179;
                        _1315 = _962.xxxx & uint4(16u, 32u, 64u, 128u);
                        _1315 = min(_1315, uint4(1u, 1u, 1u, 1u));
                        _2858 = float4(int4(_1315));
                        _712.x = _179 * _2858.x;
                        _179 = (_179 * _2858.x) + _1499;
                        _1864 = _1243.zzzz * _1864;
                        _2016 = _2858.yyzz * _1864;
                        _179 = (_1864.y * _2858.y) + _179;
                        _179 = (_1864.w * _2858.z) + _179;
                        _1499 = _1243.z * _1667;
                        _1667 = _2858.w * _1499;
                        _179 = (_1499 * _2858.w) + _179;
                        _179 = max(_179, 9.9999997473787516355514526367188e-05f);
                        _179 = 1.0f / _179;
                        _1790 = _179.xxxx * _1790;
                        float3 _2924 = (_1790.xyy * float3(1.0f, 0.0f, 0.0f)) + (-_1243.xyz);
                        _1243 = float4(_2924.x, _2924.y, _2924.z, _1243.w);
                        float3 _2933 = (_1790.zwz * float3(0.0f, 1.0f, 0.0f)) + _1243.xyz;
                        _1243 = float4(_2933.x, _2933.y, _2933.z, _1243.w);
                        _1499 = _179 * _2834;
                        float3 _2945 = (_1499.xxx * float3(1.0f, 1.0f, 0.0f)) + _1243.xyz;
                        _1243 = float4(_2945.x, _2945.y, _2945.z, _1243.w);
                        _712.x *= _179;
                        float3 _2959 = (_712.xxx * float3(0.0f, 0.0f, 1.0f)) + _1243.xyz;
                        _1243 = float4(_2959.x, _2959.y, _2959.z, _1243.w);
                        _1790 = _179.xxxx * _2016;
                        float3 _2972 = (_1790.xyx * float3(1.0f, 0.0f, 1.0f)) + _1243.xyz;
                        _1243 = float4(_2972.x, _2972.y, _2972.z, _1243.w);
                        float3 _2981 = (_1790.zww * float3(0.0f, 1.0f, 1.0f)) + _1243.xyz;
                        _1243 = float4(_2981.x, _2981.y, _2981.z, _1243.w);
                        float3 _2991 = (_1667.xxx * _179.xxx) + _1243.xyz;
                        _1243 = float4(_2991.x, _2991.y, _2991.z, _1243.w);
                        _871 = (_1243.xyz * _RcpPoolDim_XY.xyz) + _871;
                    }
                }
                _1790 = _APVResL0_L1Rx.SampleLevel(sampler_LinearClamp, _871, 0.0f);
                _1864 = _APVResL1G_L1Ry.SampleLevel(sampler_LinearClamp, _871, 0.0f);
                _1243 = _APVResL1B_L1Rz.SampleLevel(sampler_LinearClamp, _871, 0.0f);
                bool2 _3021 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zzww.x, 0.0f.xxxx.y < _FrameIndex_Weights.zzww.y, 0.0f.xxxx.z < _FrameIndex_Weights.zzww.z, 0.0f.xxxx.w < _FrameIndex_Weights.zzww.w).xz;
                _1878 = bool3(_3021.x, _1878.y, _3021.y);
                if (_1878.x)
                {
                    _1892 = _SkyOcclusionTexL0L1.SampleLevel(sampler_LinearClamp, _871, 0.0f);
                }
                else
                {
                    _1892.x = 0.0f;
                    _1892.y = 0.0f;
                    _1892.z = 0.0f;
                    _1892.w = 0.0f;
                }
                if (_1878.z)
                {
                    _871 = (_871 * _PoolDim_MinBrickSize.xyz) + (-0.5f).xxx;
                    uint3 _3051 = uint3(int3(_871));
                    _3048 = uint4(_3051.x, _3051.y, _3051.z, _3048.w);
                    _3048.w = 0u;
                    _712.x = _SkyShadingDirectionIndicesTex.Load(int4(int3(_3048.xyz), int(_3048.w))).x;
                    _712.x *= 255.0f;
                    _962 = uint(_712.x);
                    _1622 = int(_962) == 255;
                    _871 = float3(asfloat(_SkyPrecomputedDirections.Load(_962 * 12 + 0)), asfloat(_SkyPrecomputedDirections.Load(_962 * 12 + 4)), asfloat(_SkyPrecomputedDirections.Load(_962 * 12 + 8)));
                    float3 _3089;
                    if (_1622)
                    {
                        _3089 = 0.0f.xxx;
                    }
                    else
                    {
                        _3089 = _871;
                    }
                    _879 = _3089;
                }
                else
                {
                    _879.x = 0.0f;
                    _879.y = 0.0f;
                    _879.z = 0.0f;
                }
                _2231 = _1790.xyz;
                _2243.x = _1790.w;
                _2243.y = _1864.w;
                _2243.z = _1243.w;
                _2249 = _1864.xyz;
                _2255 = _1243.xyz;
            }
        }
        else
        {
            _2231.x = 0.0f;
            _2231.y = 0.0f;
            _2231.z = 0.0f;
            _2243.x = 0.0f;
            _2243.y = 0.0f;
            _2243.z = 0.0f;
            _2249.x = 0.0f;
            _2249.y = 0.0f;
            _2249.z = 0.0f;
            _2255.x = 0.0f;
            _2255.y = 0.0f;
            _2255.z = 0.0f;
            _1892.x = 0.0f;
            _1892.y = 0.0f;
            _1892.z = 0.0f;
            _1892.w = 0.0f;
            _879.x = 0.0f;
            _879.y = 0.0f;
            _879.z = 0.0f;
        }
        _1035 = _1027 != (-1);
        if (_1035)
        {
            _2802 = _2243 + (-0.5f).xxx;
            float3 _3144 = _2231 * 4.0f.xxx;
            _3141 = float4(_3144.x, _3144.y, _3144.z, _3141.w);
            _2802 *= _3141.xxx;
            _3151 = _2249 + (-0.5f).xxx;
            float3 _3157 = _3141.yyy * _3151;
            _3141 = float4(_3157.x, _3157.y, _3141.z, _3157.z);
            _3151 = _2255 + (-0.5f).xxx;
            _3151 = _3141.zzz * _3151;
            float3 _3168;
            if (_1020 != 0)
            {
                _3168 = _2802;
            }
            else
            {
                _3168 = _2243;
            }
            _2243 = _3168;
            float3 _3177;
            if (_1020 != 0)
            {
                _3177 = _3141.xyw;
            }
            else
            {
                _3177 = _2249;
            }
            _2249 = _3177;
            float3 _3187;
            if (_1020 != 0)
            {
                _3187 = _3151;
            }
            else
            {
                _3187 = _2255;
            }
            _2255 = _3187;
            _2243.x = dot(_2243, _259.xyz);
            _2243.y = dot(_2249, _259.xyz);
            _2243.z = dot(_2255, _259.xyz);
            _871 = _2231 + _2243;
            float3 _3216 = _259.xyz * 0.48860251903533935546875f.xxx;
            _1790 = float4(_1790.x, _3216.x, _3216.y, _3216.z);
            _1790.x = 0.2820948064327239990234375f;
            _712.x = dot(_1790, _1892);
            _712.x *= _FrameIndex_Weights.z;
            _3232 = bool4(0.0f.xxxx.x < _FrameIndex_Weights.zwzw.x, 0.0f.xxxx.y < _FrameIndex_Weights.zwzw.y, 0.0f.xxxx.z < _FrameIndex_Weights.zwzw.z, 0.0f.xxxx.w < _FrameIndex_Weights.zwzw.w).xy;
            _3238 = dot(_879, _879);
            _3242 = _3238 < 0.20000000298023223876953125f;
            _3238 = rsqrt(_3238);
            _1790 = _3238.xxxx * _879.xyzz;
            float4 _3254;
            if (_3242)
            {
                _3254 = _259.xyzz;
            }
            else
            {
                _3254 = _1790;
            }
            _1790 = _3254;
            float4 _3264;
            if (_3232.y)
            {
                _3264 = _1790;
            }
            else
            {
                _3264 = _259.xyzz;
            }
            _1790 = _3264;
            _1864 = float4(_1790.xyw.x, _1790.xyw.y, _1790.xyw.z, _1864.w);
            _1864.w = 1.0f;
            _2231.x = dot(unity_SHAr, _1864);
            _2231.y = dot(unity_SHAg, _1864);
            _2231.z = dot(unity_SHAb, _1864);
            _212 = _1790.ywzx * _1790;
            _2243.x = dot(unity_SHBr, _212);
            _2243.y = dot(unity_SHBg, _212);
            _2243.z = dot(unity_SHBb, _212);
            _952 = _1864.y * _1864.y;
            _952 = (_1864.x * _1864.x) + (-_952);
            _2243 = (unity_SHC.xyz * _952.xxx) + _2243;
            _2231 += _2243;
            _879 = (_712.xxx * _2231) + _871;
            float3 _3344;
            if (_3232.x)
            {
                _3344 = _879;
            }
            else
            {
                _3344 = _871;
            }
            _871 = _3344;
            _871 *= _FrameIndex_Weights.yyy;
        }
        else
        {
            _259.w = 1.0f;
            _2231.x = dot(unity_SHAr, _259);
            _2231.y = dot(unity_SHAg, _259);
            _2231.z = dot(unity_SHAb, _259);
            _212 = _259.yzzx * _259.xyzz;
            _2243.x = dot(unity_SHBr, _212);
            _2243.y = dot(unity_SHBg, _212);
            _2243.z = dot(unity_SHBb, _212);
            _952 = _259.y * _259.y;
            _952 = (_259.x * _259.x) + (-_952);
            _2243 = (unity_SHC.xyz * _952.xxx) + _2243;
            _3414 = _2231 + _2243;
            _871 = _3414;
        }
        _2231 = _871;
    }
    else
    {
        _259.w = 1.0f;
        _2243.x = dot(unity_SHAr, _259);
        _2243.y = dot(unity_SHAg, _259);
        _2243.z = dot(unity_SHAb, _259);
        _212 = _259.yzzx * _259.xyzz;
        _2249.x = dot(unity_SHBr, _212);
        _2249.y = dot(unity_SHBg, _212);
        _2249.z = dot(unity_SHBb, _212);
        _952 = _259.y * _259.y;
        _952 = (_259.x * _259.x) + (-_952);
        _2249 = (unity_SHC.xyz * _952.xxx) + _2249;
        _2231 = _2243 + _2249;
    }
 _2231=RecoveredIrradiance(vs_TEXCOORD1,_259,_2231);

    _952 = ((-_222.x) * 0.959999978542327880859375f) + 0.959999978542327880859375f;
    _3487 = (-_952) + 1.0f;
    _2243 = _152 * _952.xxx;
    _152 += (-0.039999999105930328369140625f).xxx;
    _152 = (_222.xxx * _152) + 0.039999999105930328369140625f.xxx;
    _952 = ((-_222.y) * _183.x) + 1.0f;
    _3513 = _952 * _952;
    _3513 = max(_3513, 0.0078125f);
    _3520 = _3513 * _3513;
    _3487 = (_222.y * _183.x) + _3487;
    _3487 = clamp(_3487, 0.0f, 1.0f);
    _2249.x = (_3513 * 4.0f) + 2.0f;
    float3 _3537 = float3(_312.xy, _312.z);
    _74.x = RecoveredShadow(_3537.xy,_3537.z);
    _3557.x = (-_MainLightShadowParams.x) + 1.0f;
    _3557.x = (_74.x * _MainLightShadowParams.x) + _3557.x;
    _3572 = 0.0f >= _312.z;
    _1035 = _312.z >= 1.0f;
    _3572 = _1035 || _3572;
    float _3583;
    if (_3572)
    {
        _3583 = 1.0f;
    }
    else
    {
        _3583 = _3557.x;
    }
    _3557.x = _3583;
    float3 _3595 = vs_TEXCOORD1 + (-_WorldSpaceCameraPos);
    _183 = float4(_3595.x, _183.y, _3595.y, _3595.z);
    _222.x = dot(_183.xzw, _183.xzw);
    _222.x = (_222.x * _MainLightShadowParams.z) + _MainLightShadowParams.w;
    _222.x = clamp(_222.x, 0.0f, 1.0f);
    _3617 = (-_3557.x) + 1.0f;
    _3557.x = (_222.x * _3617) + _3557.x;
    _3630 = int(_VirtualLightIndex);
    _3635 = 1.0f.xxx + (-_VirtualLightColor[_3630]);
    _222 = (_ToggleIgnoreLightColor.xxx * _3635) + _VirtualLightColor[_3630];
    _1622 = 0.0f < _CustomShadow;
    if (_1622)
    {
        _2255 = _2231 + (-_CustomShadowColor);
        _2231 = (_3557.xxx * _2255) + _CustomShadowColor;
    }
    _3617 = dot(-_198, _259.xyz);
    _3617 += _3617;
    _2255 = (_259.xyz * (-_3617.xxx)) + (-_198);
    _3617 = dot(_259.xyz, _198);
    _3617 = clamp(_3617, 0.0f, 1.0f);
    _3617 = (-_3617) + 1.0f;
    _3617 *= _3617;
    _3617 *= _3617;
    _3702 = ((-_952) * 0.699999988079071044921875f) + 1.7000000476837158203125f;
    _952 *= _3702;
    _952 *= 6.0f;
    _139 = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, _2255, _952);
    _952 = _139.w + (-1.0f);
    _952 = (unity_SpecCube0_HDR.w * _952) + 1.0f;
    _952 = max(_952, 0.0f);
    _952 = log2(_952);
    _952 *= unity_SpecCube0_HDR.y;
    _952 = exp2(_952);
    _952 *= unity_SpecCube0_HDR.x;
    _2255 = _139.xyz * _952.xxx;
    float2 _3759 = (_3513.xx * _3513.xx) + float2(-1.0f, 1.0f);
    _2802 = float3(_3759.x, _3759.y, _2802.z);
    _952 = 1.0f / _2802.y;
    _3765 = (-_152) + _3487.xxx;
    _3765 = (_3617.xxx * _3765) + _152;
    float3 _3780 = _952.xxx * _3765;
    _312 = float4(_3780.x, _3780.y, _3780.z, _312.w);
    _2255 = _312.xyz * _2255;
    _2231 = (_2231 * _2243) + _2255;
    _952 = dot(_259.xyz, vs_TEXCOORD4);
    _952 = clamp(_952, 0.0f, 1.0f);
    _179 = _952 * _3557.x;
    _222 = _179.xxx * _222;
    float3 _3812 = (_205 * _247.xxx) + vs_TEXCOORD4;
    _312 = float4(_3812.x, _3812.y, _3812.z, _312.w);
    _179 = dot(_312.xyz, _312.xyz);
    _179 = max(_179, 1.1754943508222875079687365372222e-38f);
    _179 = rsqrt(_179);
    float3 _3828 = _179.xxx * _312.xyz;
    _312 = float4(_3828.x, _3828.y, _3828.z, _312.w);
    _179 = dot(_259.xyz, _312.xyz);
    _179 = clamp(_179, 0.0f, 1.0f);
    _3838 = dot(vs_TEXCOORD4, _312.xyz);
    _3838 = clamp(_3838, 0.0f, 1.0f);
    _179 *= _179;
    _179 = (_179 * _2802.x) + 1.000010013580322265625f;
    _247 = _3838 * _3838;
    _179 *= _179;
    _3838 = max(_247, 0.100000001490116119384765625f);
    _179 *= _3838;
    _179 = _2249.x * _179;
    _179 = _3520 / _179;
    _247 = _179 + (-6.103515625e-05f);
    _247 = max(_247, 0.0f);
    _247 = min(_247, 1000.0f);
    _205 = (_152 * _247.xxx) + _2243;
    _1489 = uint(_FPParams0.w);
    _3889 = min(_1489, 32u);
    _3557.x = 0.0f;
    _3557.y = 0.0f;
    _3557.z = 0.0f;
    for (uint _3895 = 0u; _3895 < _3889; _3895++)
    {
        float3 _3926 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[int(_3895)].www) + _AdditionalLightsPosition[int(_3895)].xyz;
        _312 = float4(_3926.x, _3926.y, _3926.z, _312.w);
        _1667 = dot(_312.xyz, _312.xyz);
        _1667 = max(_1667, 6.103515625e-05f);
        _1796.x = rsqrt(_1667);
        _871 = _312.xyz * _1796.xxx;
        _2834 = 1.0f / _1667;
        _1667 *= _AdditionalLightsAttenuation[int(_3895)].x;
        _247 = ((-_1667) * _1667) + 1.0f;
        _247 = max(_247, 0.0f);
        _247 *= _247;
        _1667 = _247 * _2834;
        _247 = dot(_AdditionalLightsSpotDir[int(_3895)].xyz, _871);
        _247 = (_247 * _AdditionalLightsAttenuation[int(_3895)].z) + _AdditionalLightsAttenuation[int(_3895)].w;
        _247 = clamp(_247, 0.0f, 1.0f);
        _247 *= _247;
        _1667 *= _247;
        _247 = dot(_259.xyz, _871);
        _247 = clamp(_247, 0.0f, 1.0f);
        _1667 *= _247;
        _879 = _1667.xxx * _AdditionalLightsColor[int(_3895)].xyz;
        float3 _4014 = (_312.xyz * _1796.xxx) + _198;
        _312 = float4(_4014.x, _4014.y, _4014.z, _312.w);
        _1667 = dot(_312.xyz, _312.xyz);
        _1667 = max(_1667, 1.1754943508222875079687365372222e-38f);
        _1667 = rsqrt(_1667);
        float3 _4030 = _1667.xxx * _312.xyz;
        _312 = float4(_4030.x, _4030.y, _4030.z, _312.w);
        _1667 = dot(_259.xyz, _312.xyz);
        _1667 = clamp(_1667, 0.0f, 1.0f);
        _312.x = dot(_871, _312.xyz);
        _312.x = clamp(_312.x, 0.0f, 1.0f);
        _4049.x = _1667 * _1667;
        _4049.x = (_4049.x * _2802.x) + 1.000010013580322265625f;
        _247 = _312.x * _312.x;
        _312.x = _4049.x * _4049.x;
        _4049.x = max(_247, 0.100000001490116119384765625f);
        _312.x = _4049.x * _312.x;
        _312.x = _2249.x * _312.x;
        _312.x = _3520 / _312.x;
        _247 = _312.x + (-6.103515625e-05f);
        _247 = max(_247, 0.0f);
        _247 = min(_247, 1000.0f);
        _2255 = (_152 * _247.xxx) + _2243;
        _3557 = (_2255 * _879) + _3557;
    }
    float2 _4117 = _862.xz * _FPParams1.xy;
    _312 = float4(_4117.x, _4117.y, _312.z, _312.w);
    _4121 = uint2(_312.xy);
    _4125 = uint2(_FPParams1.zw);
    _4130 = (int(_4121.y) * int(_4125.x)) + int(_4121.x);
    _3889 = _4125.y * uint(_4130);
    _183.x = dot(-_285, _183.xzw);
    _712.x = log2(_183.x);
    float _4158;
    if (_697)
    {
        _4158 = _712.x;
    }
    else
    {
        _4158 = _183.x;
    }
    _183.x = _4158;
    _183.x = (_183.x * _FPParams0.x) + _FPParams0.y;
    _4177.x = uint(_183.x);
    _4182 = uint(_FPParams2.x);
    _4182 += 4294967295u;
    _966 = int(_4125.y) + 2;
    _4177.x = min(_4182, _4177.x);
    _4182 = uint(_966) * _4177.x;
    _4177.x = (_4177.x * uint(_966)) + 2u;
    _962 = _4182 >> 2u;
    int _4214 = int(_4182);
    int _4215 = 0;
    int _4216 = 1;
    int _4220 = int(_4182);
    int _4221 = 1;
    int _4222 = 1;
    int2 _4224 = int2(_20(_4214, _4215, _4216), _20(_4220, _4221, _4222));
    _4211 = int3(_4224.x, _4211.y, _4224.y);
    _4228 = int2(uint2(_4211.xx) & asuint(urp_ZBins[int(_962)].wy));
    _4245 = ~_4211.xz;
    int2 _4259 = int2(uint2(_4245.xx) & asuint(urp_ZBins[int(_962)].zx));
    _4211 = int3(_4259.x, _4259.y, _4211.z);
    int2 _4268 = int2(uint2(_4211.xy) | uint2(_4228));
    _4211 = int3(_4268.x, _4268.y, _4211.z);
    _4211.x = int(uint(_4211.z) & uint(_4211.x));
    _966 = int(uint(_4245.y) & uint(_4211.y));
    _4177.y = uint(_966) | uint(_4211.x);
    _2255 = _3557;
    _4296.x = _3889;
    _4245.x = 0;
    _4296 = uint4(_4296.x, _4177.x, _4296.z, _4177.y);
    while (true)
    {
        _962 = _4296.w >> 16u;
        _1020 = _4245.x;
        _4121.x = _4296.w;
        while (true)
        {
            _4322 = _1020 == 0;
            _4125.x = _4121.x & 65535u;
            _4330 = _962 >= _4125.x;
            _4322 = _4330 && _4322;
            if (!_4322)
            {
                break;
            }
            uint _4344 = _4121.x;
            int _4347 = 5;
            int _4348 = 11;
            _4343 = _14(_4344, _4347, _4348);
            _1323 = _4296.xxyy + _4343.xxxx;
            _4125 = _1323.yw >> uint2(2u, 2u);
            int _4362 = int(_1323.x);
            int _4363 = 0;
            int _4364 = 1;
            int _4369 = int(_1323.y);
            int _4370 = 1;
            int _4371 = 1;
            int _4376 = int(_1323.z);
            int _4377 = 0;
            int _4378 = 1;
            int _4383 = int(_1323.w);
            int _4384 = 1;
            int _4385 = 1;
            _1681 = int4(_20(_4362, _4363, _4364), _20(_4369, _4370, _4371), _20(_4376, _4377, _4378), _20(_4383, _4384, _4385));
            _4388 = int2(uint2(_1681.xx) & asuint(urp_Tiles[int(_4125.x)].wy));
            _4405 = ~_1681;
            _4408 = int2(uint2(_4405.xx) & asuint(urp_Tiles[int(_4125.x)].zx));
            _4388 = int2(uint2(_4408) | uint2(_4388));
            _4427 = int(uint(_1681.y) & uint(_4388.x));
            _4388.x = int(uint(_4405.y) & uint(_4388.y));
            _4427 = int(uint(_4427) | uint(_4388.x));
            _4388 = int2(uint2(_1681.zz) & asuint(urp_ZBins[int(_4125.y)].wy));
            _4408 = int2(uint2(_4405.zz) & asuint(urp_ZBins[int(_4125.y)].zx));
            _4388 = int2(uint2(_4408) | uint2(_4388));
            _1633 = int(uint(_1681.w) & uint(_4388.x));
            _4388.x = int(uint(_4405.w) & uint(_4388.y));
            _1633 = int(uint(_1633) | uint(_4388.x));
            _4427 = int(uint(_1633) & uint(_4427));
            _1633 = (-1) << (int(_4121.x) & 31);
            _4427 = int(uint(_1633) & uint(_4427));
            _4523 = int(_4343) << 5;
            _4343 = _962 + (-uint(_4523));
            _4343 = min(_4343, 31u);
            _4343 = (-_4343) + 31u;
            _4343 = 4294967295u >> (_4343 & 31u);
            _1020 = int(_4343 & uint(_4427));
            _4523 = int(_4121.x) + 32;
            _4121.x = uint(_4523) & 4294967264u;
        }
        _4296.w = _4121.x;
        if (_1020 == 0)
        {
            break;
        }
        _966 = 0 - _1020;
        _962 = uint(_966) & uint(_1020);
        _712.x = float(_962);
        _962 = asuint(_712.x) >> 23u;
        _966 = int(_962) + (-127);
        _4523 = 1 << (_966 & 31);
        _4245.x = int(uint(_1020) ^ uint(_4523));
        _4523 = int(_4296.w) + (-32);
        _4523 = int(uint(_4523) & 65504u);
        _966 += _4523;
        _966 = int(_1489) + _966;
        _4049 = ((-vs_TEXCOORD1) * _AdditionalLightsPosition[_966].www) + _AdditionalLightsPosition[_966].xyz;
        _862.x = dot(_4049, _4049);
        _862.x = max(_862.x, 6.103515625e-05f);
        _1796.x = rsqrt(_862.x);
        _871 = _4049 * _1796.xxx;
        _4637 = 1.0f / _862.x;
        _862.x *= _AdditionalLightsAttenuation[_966].x;
        _247 = ((-_862.x) * _862.x) + 1.0f;
        _247 = max(_247, 0.0f);
        _247 *= _247;
        _862.x = _247 * _4637;
        _247 = dot(_AdditionalLightsSpotDir[_966].xyz, _871);
        _247 = (_247 * _AdditionalLightsAttenuation[_966].z) + _AdditionalLightsAttenuation[_966].w;
        _247 = clamp(_247, 0.0f, 1.0f);
        _247 *= _247;
        _862.x = _247 * _862.x;
        _247 = dot(_259.xyz, _871);
        _247 = clamp(_247, 0.0f, 1.0f);
        _862.x = _247 * _862.x;
        float3 _4706 = _862.xxx * _AdditionalLightsColor[_966].xyz;
        _862 = float4(_4706.x, _862.y, _4706.y, _4706.z);
        _4049 = (_4049 * _1796.xxx) + _198;
        _712.x = dot(_4049, _4049);
        _712.x = max(_712.x, 1.1754943508222875079687365372222e-38f);
        _712.x = rsqrt(_712.x);
        _4049 = _712.xxx * _4049;
        _712.x = dot(_259.xyz, _4049);
        _712.x = clamp(_712.x, 0.0f, 1.0f);
        _4049.x = dot(_871, _4049);
        _4049.x = clamp(_4049.x, 0.0f, 1.0f);
        _712.x *= _712.x;
        _712.x = (_712.x * _2802.x) + 1.000010013580322265625f;
        _247 = _4049.x * _4049.x;
        _712.x *= _712.x;
        _4049.x = max(_247, 0.100000001490116119384765625f);
        _712.x *= _4049.x;
        _712.x = _2249.x * _712.x;
        _712.x = _3520 / _712.x;
        _247 = _712.x + (-6.103515625e-05f);
        _247 = max(_247, 0.0f);
        _247 = min(_247, 1000.0f);
        _3765 = (_152 * _247.xxx) + _2243;
        _2255 = (_3765 * _862.xzw) + _2255;
    }
    _152 = (_205 * _222) + _2231;
    _152 = _2255 + _152;
    float3 _4824 = min(_152, 65504.0f.xxx);
    _4820 = float4(_4824.x, _4824.y, _4824.z, _4820.w);
    _4820.w = 1.0f;
}

SPIRV_Cross_Output frag(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    vs_TEXCOORD0 = stage_input.vs_TEXCOORD0;
    vs_TEXCOORD11 = stage_input.vs_TEXCOORD11;
    vs_TEXCOORD12 = stage_input.vs_TEXCOORD12;
    vs_TEXCOORD1 = stage_input.vs_TEXCOORD1;
    vs_TEXCOORD2 = stage_input.vs_TEXCOORD2;
    vs_TEXCOORD3 = stage_input.vs_TEXCOORD3;
    vs_TEXCOORD4 = stage_input.vs_TEXCOORD4;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._4820 = _4820;
    float fog=saturate((distance(stage_input.vs_TEXCOORD1,_WorldSpaceCameraPos)-_RecoveredFogRange.x)/max(.01,_RecoveredFogRange.y-_RecoveredFogRange.x))*_FogEnable;stage_output._4820.rgb=lerp(stage_output._4820.rgb,_RecoveredFogColor.rgb,fog);return stage_output;
}
