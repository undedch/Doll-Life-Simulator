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

    float2 _GlobalMipBias;



    float3 _VirtualLightDir[4];



    float _VirtualLightIndex;
    float4 _BaseMap_ST;
    float4 _BaseColor;
    float _Saturation;
    float _122_m4;
    float _Surface;
    float _ShadeThreshold;
    float _ShadeSharpness;
    float3 _ShadeColor;
    float _122_m9;
    float4 _122_m10;
    float4 _122_m11;
    float4 _122_m12;
    float4 _122_m13;


Texture2D<float4> _MaskMap;
SamplerState sampler_MaskMap;
Texture2D<float4> _BaseMap;
SamplerState sampler_BaseMap;
Texture2D<float4> _ShadeMap;
SamplerState sampler_ShadeMap;

static float3 vs_TEXCOORD3;
static float3 vs_TEXCOORD2;
static float2 vs_TEXCOORD0;
static float4 _294;

struct SPIRV_Cross_Input
{
    float4 gl_FragCoord : SV_POSITION;
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD2 : TEXCOORD1;
    float3 vs_TEXCOORD3 : TEXCOORD2;
};

struct SPIRV_Cross_Output
{
    float4 _294 : SV_Target0;
};

static float3 _9;
static float3 _32;
static float _50;
static bool _62;
static float4 _71;
static float _110;
static int _119;
static float _152;
static float3 _165;
static float _172;
static float _226;
static float3 _262;
static float3 _283;
static bool _303;

void frag_main()
{
    _9.x = dot(vs_TEXCOORD3, vs_TEXCOORD3);
    _9.x = max(_9.x, 6.103515625e-05f);
    _9.x = rsqrt(_9.x);
    _9 = _9.xxx * vs_TEXCOORD3;
    _32 = (-vs_TEXCOORD2) + _WorldSpaceCameraPos;
    _50 = dot(_32, _32);
    _50 = rsqrt(_50);
    _32 = _50.xxx * _32;
    _62 = unity_OrthoParams.w == 0.0f;
    float _74;
    if (_62)
    {
        _74 = _32.x;
    }
    else
    {
        _74 = unity_MatrixV[0].z;
    }
    _71.x = _74;
    float _88;
    if (_62)
    {
        _88 = _32.y;
    }
    else
    {
        _88 = unity_MatrixV[1].z;
    }
    _71.y = _88;
    float _100;
    if (_62)
    {
        _100 = _32.z;
    }
    else
    {
        _100 = unity_MatrixV[2].z;
    }
    _71.z = _100;
    _110 = dot(_9, _71.xyz);
    _110 = clamp(_110, 0.0f, 1.0f);
    _119 = int(_VirtualLightIndex);
    _9.x = dot(_9, _VirtualLightDir[_119]);
    _32.x = (_110 * 0.769999980926513671875f) + _9.x;
    _9.x = _32.x + (-_ShadeThreshold);
    _9.x = min(_9.x, 1.0f);
    _152 = lerp(_MaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightMaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).y;
    _165.x = (_152 * 1.545454502105712890625f) + (-0.515151500701904296875f);
    _172 = _165.x * _165.x;
    _110 = _165.x * _172;
    _172 = ((-_172) * _165.x) + _165.x;
    _165.x = min(abs(_165.x), 1.0f);
    _165.x = (_165.x * _172) + _110;
    _9.x = (-_165.x) + _9.x;
    _9.x *= _ShadeSharpness;
    _9.x = clamp(_9.x, 0.0f, 1.0f);
    _32.x = (_Saturation * 0.00999999977648258209228515625f) + 1.0f;
    _226 = _Saturation * (-0.00999999977648258209228515625f);
    _71 = lerp(_BaseMap.SampleBias(sampler_BaseMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightBaseMap.SampleBias(sampler_BaseMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix);
    _71 *= _BaseColor;
    _165.x = dot(_71.xyz, float3(0.21267290413379669189453125f, 0.715152204036712646484375f, 0.072175003588199615478515625f));
    _226 *= _165.x;
    _32 = (_71.xyz * _32.xxx) + _226.xxx;
    _262 = lerp(_ShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_NightShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x),_RecoveredNightMix).xyz;
    _165 = ((-_262) * float3(_ShadeColor.x, _ShadeColor.y, _ShadeColor.z)) + _32;
    _283 = _262 * float3(_ShadeColor.x, _ShadeColor.y, _ShadeColor.z);
    float3 _300 = (_9.xxx * _165) + _283;
    _294 = float4(_300.x, _300.y, _300.z, _294.w);
    _303 = _Surface == 1.0f;
    float _309;
    if (_303)
    {
        _309 = _71.w;
    }
    else
    {
        _309 = 1.0f;
    }
    _294.w = _309;
}

SPIRV_Cross_Output frag(SPIRV_Cross_Input stage_input)
{
    vs_TEXCOORD3 = stage_input.vs_TEXCOORD3;
    vs_TEXCOORD2 = stage_input.vs_TEXCOORD2;
    vs_TEXCOORD0 = stage_input.vs_TEXCOORD0;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._294 = _294;
    float fog=saturate((distance(stage_input.vs_TEXCOORD2,_WorldSpaceCameraPos)-_RecoveredFogRange.x)/max(.01,_RecoveredFogRange.y-_RecoveredFogRange.x))*_FogEnable;stage_output._294.rgb=lerp(stage_output._294.rgb,_RecoveredFogColor.rgb,fog);return stage_output;
}
