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

    float4 _ScaledScreenParams;
    float2 _GlobalMipBias;

    float3 _VirtualLightDir[4];
    float3 _VirtualLightColor[4];



    float _ToggleIgnoreLightColor;
    float _VirtualLightIndex;
    float4 _162_m2;
    float4 _BaseColor;
    float4 _162_m4;
    float _EnvLightStrength;
    float _ShadeThreshold;
    float _ShadeSharpness;
    float3 _ShadeColor;
    float _162_m9;
    float _162_m10;
    float _162_m11;
    float _NormalUnmap;
    float3 _NormalUnmapCenterOffset;
    float _162_m14;
    float _162_m15;
    float _162_m16;
    float _162_m17;
    float _162_m18;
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
    float _162_m46;
    float _162_m47;
    float _162_m48;
    float4 _162_m49;
    float3 _162_m50;
    float _162_m51;
    float _AdditionalLightIntensity;
    float _162_m53;
    float _162_m54;
    float _162_m55;
    float _162_m56;
    float _162_m57;
    float _162_m58;
    float _162_m59;
    float _162_m60;
    float _162_m61;
    float _162_m62;
    float _162_m63;
    float _162_m64;
    float _162_m65;
    float _162_m66;
    float4 _162_m67;
    float4 _162_m68;
    float _162_m69;
    float3 _162_m70;
    float3 _162_m71;
    float _162_m72;
    float _162_m73;
    float _162_m74;
    float _162_m75;
    float _162_m76;
    float _MaxEyeHairDistance;
    float4 _162_m78;
    float4 _162_m79;
    float4 _162_m80;
    float4 _ExCheekColor;
    float _ExCheekIntensity;
    float4 _ExShyColor;
    float _ExShyIntensity;
    float4 _ExShadowColor;
    float _ExShadowIntensity;
    float4 _162_m87;
    float4 _162_m88;
    float4 _162_m89;
    float _162_m90;
    float _162_m91;
    float _162_m92;
    float _162_m93;


    float4 _347_m2;
    float4 _347_m3;
    float4 _347_m4;
    float4 unity_LightData;
    float4 _347_m6[2];
    float4 _347_m7;
    float4 _347_m8;
    float4 _347_m9;
    float4 _347_m10;
    float4 _347_m11;
    float4 _347_m12;
    float4 _347_m13;
    float4 _347_m14;
    float4 _347_m15;
    float4 _347_m16;
    float4 _347_m17;
    float4 _347_m18;
    float4 _347_m19;







    float4 _347_m27;
    float4 _347_m28;
    float4 _347_m29[4];
    float4 _347_m30[4];
    float4 _347_m31;
    float4 _347_m32;
    float4 _347_m33;


Texture2D<float4> _CameraDepthTexture;
SamplerState sampler_CameraDepthTexture;
Texture2D<float4> _FaceMap;
SamplerState sampler_FaceMap;
Texture2D<float4> _BaseMap;
SamplerState sampler_BaseMap;
Texture2D<float4> _MaskMap;
SamplerState sampler_MaskMap;
Texture2D<float4> _ShadeMap;
SamplerState sampler_ShadeMap;
Texture2D<float4> _ExpressionMap;
SamplerState sampler_ExpressionMap;

static float4 gl_FragCoord;
static float2 vs_TEXCOORD0;
static float4 _219;
static float3 vs_TEXCOORD3;
static float3 vs_TEXCOORD4;
static float3 vs_TEXCOORD10;
static float3 vs_TEXCOORD6;

struct SPIRV_Cross_Input
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD3 : TEXCOORD1;
    float3 vs_TEXCOORD4 : TEXCOORD2;
    float3 vs_TEXCOORD6 : TEXCOORD3;
    float3 vs_TEXCOORD10 : TEXCOORD4;
    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 _219 : SV_Target0;
};

static float4 _27;
static uint4 _36;
static float _67;
static bool _89;
static float _94;
static float2 _134;
static bool _159;
static float _173;
static float4 _202;
static float3 _210;
static float4 _227;
static float3 _243;
static float _248;
static float3 _257;
static float4 _262;
static float4 _313;
static float3 _323;
static float3 _339;
static float3 _372;
static int _424;
static float3 _428;
static float _473;
static float _478;
static float _491;
static float _498;
static float _502;
static float3 _506;
static float3 _576;
static float3 _598;
static float4 _608;
static float _661;
static bool _672;
static float3 _682;
static int _744;
static uint4 _789;
static float _808;
static float _882;
static float _1106;

void frag_main()
{
    float4 _9 = float4(gl_FragCoord.xyz, 1.0f / gl_FragCoord.w);
    _27 = _9.xyxy + float4(-0.5f, -0.5f, -0.5f, 0.0f);
    uint2 _41 = uint2(_27.xy);
    _36 = uint4(_41.x, _41.y, _36.z, _36.w);
    _36.z = 0u;
    _36.w = 0u;
    _27.x = _CameraDepthTexture.Load(int3(int2(_36.xy), int(_36.w))).x;
    _67 = (_ZBufferParams.z * _27.x) + _ZBufferParams.w;
    _67 = 1.0f / _67;
    _89 = unity_OrthoParams.w != 0.0f;
    _94 = (-_ProjectionParams.y) + _ProjectionParams.z;
    _27.x = ((-_94) * _27.x) + _ProjectionParams.z;
    float _114;
    if (_89)
    {
        _114 = _27.x;
    }
    else
    {
        _114 = _67;
    }
    _27.x = _114;
    _67 = (_ZBufferParams.z * _9.z) + _ZBufferParams.w;
    _67 = 1.0f / _67;
    _134.x = ((-_94) * _9.z) + _ProjectionParams.z;
    float _145;
    if (_89)
    {
        _145 = _134.x;
    }
    else
    {
        _145 = _67;
    }
    _67 = _145;
    _27.x = (-_67) + _27.x;
    _159 = true;
    _27.x = float(_159);
    _173 = _FaceMap.SampleBias(sampler_FaceMap, vs_TEXCOORD0, _GlobalMipBias.x).y;
    _27.x = (_173 * _27.x) + (-0.5f);
    _159 = _27.x < 0.0f;
    if ((int(_159) * (-1)) != 0)
    {
        discard;
    }
    _202 = _BaseMap.SampleBias(sampler_BaseMap, vs_TEXCOORD0, _GlobalMipBias.x);
    _210 = _MaskMap.SampleBias(sampler_MaskMap, vs_TEXCOORD0, _GlobalMipBias.x).xyz;
    _219.w = _202.w * _BaseColor.w;
    _227.x = dot(vs_TEXCOORD3, vs_TEXCOORD3);
    _227.x = max(_227.x, 6.103515625e-05f);
    _227.x = rsqrt(_227.x);
    _243 = _227.xxx * vs_TEXCOORD3;
    _248 = dot(vs_TEXCOORD4, vs_TEXCOORD4);
    _248 = max(_248, 6.103515625e-05f);
    _248 = rsqrt(_248);
    _257 = _248.xxx * vs_TEXCOORD4;
    float3 _270 = ((-vs_TEXCOORD3) * _227.xxx) + vs_TEXCOORD10;
    _262 = float4(_270.x, _270.y, _270.z, _262.w);
    float3 _289 = (float3(float3(_NormalUnmap, _NormalUnmap, _NormalUnmap)) * _262.xyz) + _243;
    _262 = float4(_289.x, _289.y, _289.z, _262.w);
    _227.x = dot(_262.xyz, _262.xyz);
    _227.x = max(_227.x, 6.103515625e-05f);
    _227.x = rsqrt(_227.x);
    float3 _310 = _227.xxx * _262.xyz;
    _262 = float4(_310.x, _310.y, _310.z, _262.w);
    float3 _320 = _ShadeMap.SampleBias(sampler_ShadeMap, vs_TEXCOORD0, _GlobalMipBias.x).xyz;
    _313 = float4(_320.x, _320.y, _320.z, _313.w);
    _323 = _313.xyz * _ShadeColor;
    _159 = 0.0f < _EnvLightStrength;
    if (_159)
    {
        _262.w = 1.0f;
        _339.x = dot(unity_SHAr, _262);
        _339.y = dot(unity_SHAg, _262);
        _339.z = dot(unity_SHAb, _262);
        _313 = _262.yzzx * _262.xyzz;
        _372.x = dot(unity_SHBr, _313);
        _372.y = dot(unity_SHBg, _313);
        _372.z = dot(unity_SHBb, _313);
        _227.x = _262.y * _262.y;
        _227.x = (_262.x * _262.x) + (-_227.x);
        _372 = (unity_SHC.xyz * _227.xxx) + _372;
        _339 += _372;
    }
    else
    {
        _339.x = 0.0f;
        _339.y = 0.0f;
        _339.z = 0.0f;
    }
    _424 = int(_VirtualLightIndex);
    _428 = 1.0f.xxx + (-_VirtualLightColor[_424]);
    _428 = (_ToggleIgnoreLightColor.xxx * _428) + _VirtualLightColor[_424];
    _227.x = dot(_VirtualLightDir[_424], _VirtualLightDir[_424]);
    _227.x = max(_227.x, 6.103515625e-05f);
    _227.x = rsqrt(_227.x);
    _372 = _227.xxx * _VirtualLightDir[_424];
    _227.x = dot(_262.xyz, _372);
    _473 = dot(_262.xyz, _257);
    _478 = dot(_243, _257);
    _478 = (-_478) + 1.0f;
    _473 = (_473 * 0.769999980926513671875f) + _227.x;
    _491 = (_210.y * 1.545454502105712890625f) + (-0.515151500701904296875f);
    _498 = _491 * _491;
    _502 = _491 * _498;
    _506.x = min(abs(_491), 1.0f);
    _491 = ((-_498) * _491) + _491;
    _491 = (_506.x * _491) + _502;
    _498 = _473 + (-_ShadeThreshold);
    _498 = min(_498, 1.0f);
    _498 = (-_491) + _498;
    _498 *= _ShadeSharpness;
    _498 = clamp(_498, 0.0f, 1.0f);
    if (_159)
    {
        _339 *= _EnvLightStrength.xxx;
    }
    else
    {
        _339.x = 0.0f;
        _339.y = 0.0f;
        _339.z = 0.0f;
    }
    _506 = (_202.xyz * _BaseColor.xyz) + (-_323);
    _323 = (_498.xxx * _506) + _323;
    float3 _573 = _ExpressionMap.SampleBias(sampler_ExpressionMap, vs_TEXCOORD0, _GlobalMipBias.x).xyz;
    _202 = float4(_573.x, _573.y, _573.z, _202.w);
    _576 = (_323 * _ExCheekColor.xyz) + (-_323);
    _576 = _202.xxx * _576;
    _576 = (_ExCheekIntensity.xxx * _576) + _323;
    _598 = (_576 * _ExShyColor.xyz) + (-_576);
    float3 _612 = _202.yyy * _598;
    _608 = float4(_612.x, _612.y, _608.z, _612.z);
    float3 _623 = (_ExShyIntensity.xxx * _608.xyw) + _576;
    _608 = float4(_623.x, _623.y, _608.z, _623.z);
    _576 = (_608.xyw * _ExShadowColor.xyz) + (-_608.xyw);
    _576 = _202.zzz * _576;
    float3 _649 = (_ExShadowIntensity.xxx * _576) + _608.xyw;
    _608 = float4(_649.x, _649.y, _649.z, _608.w);
    _323.x = max(_ModelScale, 6.103515625e-05f);
    _323.x = 1.0f / _323.x;
    _661 = _RimWidth * 0.0005000000237487256526947021484375f;
    _27.x = _661 * _ScaledScreenParams.y;
    _672 = unity_OrthoParams.w == 0.0f;
    _27.x *= transpose(unity_CameraProjection)[1].y;
    float2 _688 = _27.xx * float2(0.414200007915496826171875f, 0.625199973583221435546875f);
    _682 = float3(_688.x, _682.y, _688.y);
    float _692;
    if (_672)
    {
        _692 = _682.x;
    }
    else
    {
        _692 = _682.z;
    }
    _27.x = _692;
    _134.x = _67 * _323.x;
    _134.x = rsqrt(_134.x);
    _27.x *= _134.x;
    _27.x *= 10.0f;
    _257.x = _243.z * _257.x;
    _257.x = (_257.z * _243.x) + (-_257.x);
    _424 = int((0.0f < _257.x) ? 4294967295u : 0u);
    _744 = int((_257.x < 0.0f) ? 4294967295u : 0u);
    _424 += (-_744);
    _134.x = float(_424);
    _576.x = _27.x * _134.x;
    _576.y = -0.5f;
    float2 _768 = _27.zw + _576.xy;
    _27 = float4(_768.x, _27.y, _768.y, _27.w);
    _134 = _ScaledScreenParams.xy + (-1.0f).xx;
    float2 _780 = max(_27.xz, 0.0f.xx);
    _27 = float4(_780.x, _27.y, _780.y, _27.w);
    float2 _786 = min(_134, _27.xz);
    _27 = float4(_786.x, _27.y, _786.y, _27.w);
    uint2 _792 = uint2(_27.xz);
    _789 = uint4(_792.x, _792.y, _789.z, _789.w);
    _789.z = 0u;
    _789.w = 0u;
    _27.x = _CameraDepthTexture.Load(int3(int2(_789.xy), int(_789.w))).x;
    _808 = (_ZBufferParams.z * _27.x) + _ZBufferParams.w;
    _808 = 1.0f / _808;
    _27.x = ((-_94) * _27.x) + _ProjectionParams.z;
    float _829;
    if (_89)
    {
        _829 = _27.x;
    }
    else
    {
        _829 = _808;
    }
    _27.x = _829;
    _27.x = (-_67) + _27.x;
    _27.x = (_27.x * _323.x) + (-0.119999997317790985107421875f);
    _27.x *= 16.66666412353515625f;
    _27.x = clamp(_27.x, 0.0f, 1.0f);
    _67 = (_27.x * (-2.0f)) + 3.0f;
    _27.x *= _27.x;
    _27.x *= _67;
    _257.x = max(_478, 0.00999999977648258209228515625f);
    _882 = max(_RimEdgeSoftness, 0.00999999977648258209228515625f);
    _257.x = log2(_257.x);
    _257.x *= _882;
    _257.x = exp2(_257.x);
    _257.x = _27.x * _257.x;
    _257.x = min(_257.x, 1.0f);
    _257.x = _210.x * _257.x;
    _882 = _RimLitThreshold * _RimLitStrength;
    _882 *= _257.x;
    _323 = _882.xxx * float3(_RimLitColor.x, _RimLitColor.y, _RimLitColor.z);
    _502 = _RimShadeThreshold * _RimShadeStrength;
    _257.x *= _502;
    _506 = _257.xxx * _RimShadeColor;
    _159 = 0.0f < _ToggleIgnoreNormalUnmapInRim;
    _243.x = dot(_243, _372);
    float _959;
    if (_159)
    {
        _959 = _243.x;
    }
    else
    {
        _959 = _473;
    }
    _243.x = _959;
    _243.x += (-_ShadeThreshold);
    _243.x = min(_243.x, 1.0f);
    _243.x = (-_491) + _243.x;
    _243.x *= _RimBlendSharpness;
    _243.x = clamp(_243.x, 0.0f, 1.0f);
    _372 = (_882.xxx * float3(_RimLitColor.x, _RimLitColor.y, _RimLitColor.z)) + (-_506);
    _372 = (_243.xxx * _372) + _506;
    _27.x = _227.x * unity_LightData.z;
    _27.x = clamp(_27.x, 0.0f, 1.0f);
    float3 _1027 = _27.xxx * _428;
    _227 = float4(_1027.x, _227.y, _1027.y, _1027.z);
    float3 _1035 = ((-_428) * _27.xxx) + 1.0f.xxx;
    _27 = float4(_1035.x, _1035.y, _1035.z, _27.w);
    float3 _1055 = (float3(float3(_ToggleIgnoreMainLightInRim, _ToggleIgnoreMainLightInRim, _ToggleIgnoreMainLightInRim)) * _27.xyz) + _227.xzw;
    _27 = float4(_1055.x, _1055.y, _1055.z, _27.w);
    float3 _1061 = _27.xyz * _372;
    _27 = float4(_1061.x, _1061.y, _1061.z, _27.w);
    float3 _1067 = _243.xxx * _323;
    _227 = float4(_1067.x, _227.y, _1067.y, _1067.z);
    float3 _1079 = (_27.xyz * _RimIntensity.xxx) + _227.xzw;
    _227 = float4(_1079.x, _227.y, _1079.y, _1079.z);
    _27.x = (-_243.x) + 1.0f;
    float3 _1093 = (_506 * _27.xxx) + _227.xzw;
    _227 = float4(_1093.x, _1093.y, _1093.z, _227.w);
    _159 = 0.0f < _ToggleInvSpecular;
    if (_159)
    {
        _478 = _478;
        _478 = clamp(_478, 0.0f, 1.0f);
        _1106 = _RimLitThreshold + (-_RimShadeThreshold);
        _1106 = (_498 * _1106) + _RimShadeThreshold;
        _257.x = _478 * _478;
        _257.x *= _257.x;
        _159 = _257.x >= _1106;
        _1106 = float(_159);
        _257.x = log2(_478);
        _257.x *= _InvSpecExp;
        _257.x = exp2(_257.x);
        _257.x += (-_InvSpecThreshold);
        _257.x *= _InvSpecSharpness;
        _257.x = clamp(_257.x, 0.0f, 1.0f);
        _27.x = ((-_1106) * _210.x) + 1.0f;
        _27.x *= _257.x;
        _1106 = _27.x * _InvSpecStrength;
        _257 = _1106.xxx * float3(_InvSpecColor.x, _InvSpecColor.y, _InvSpecColor.z);
        _257 *= float3(float3(_ToggleInvSpecular, _ToggleInvSpecular, _ToggleInvSpecular));
    }
    else
    {
        _257.x = 0.0f;
        _257.y = 0.0f;
        _257.z = 0.0f;
    }
    _159 = 0.0f < _ToggleSpecular;
    if (_159)
    {
        _323 = (vs_TEXCOORD4 * _248.xxx) + vs_TEXCOORD6;
        _1106 = dot(_323, _323);
        _1106 = max(_1106, 6.103515625e-05f);
        _1106 = rsqrt(_1106);
        _323 = _1106.xxx * _323;
        _1106 = dot(_262.xyz, _323);
        _1106 = clamp(_1106, 0.0f, 1.0f);
        _1106 = log2(_1106);
        _1106 *= _SpecExp;
        _1106 = exp2(_1106);
        _1106 += (-_SpecThreshold);
        _1106 *= _SpecSharpness;
        _1106 = clamp(_1106, 0.0f, 1.0f);
        _1106 *= _ToggleSpecular;
        float3 _1287 = _SpecColor * float3(float3(_SpecStrength, _SpecStrength, _SpecStrength));
        _262 = float4(_1287.x, _1287.y, _1287.z, _262.w);
        float3 _1293 = _428 * _262.xyz;
        _262 = float4(_1293.x, _1293.y, _1293.z, _262.w);
        float3 _1309 = _262.xyz * float3(float3(_ToggleSpecular, _ToggleSpecular, _ToggleSpecular));
        _262 = float4(_1309.x, _1309.y, _1309.z, _262.w);
    }
    else
    {
        _262.x = 0.0f;
        _262.y = 0.0f;
        _262.z = 0.0f;
        _1106 = 0.0f;
    }
    float3 _1320 = _262.xyz * _1106.xxx;
    _262 = float4(_1320.x, _1320.y, _1320.z, _262.w);
    float3 _1329 = _262.xyz * _AdditionalLightIntensity.xxx;
    _262 = float4(_1329.x, _1329.y, _1329.z, _262.w);
    _323 = (_498.xxx * _262.xyz) + (-_262.xyz);
    float3 _1349 = (_ToggleIgnoreSpecularInShadow.xxx * _323) + _262.xyz;
    _262 = float4(_1349.x, _1349.y, _1349.z, _262.w);
    _323 = _428 + _339;
    float3 _1358 = _227.xyz + _257;
    _227 = float4(_1358.x, _1358.y, _1358.z, _227.w);
    float3 _1364 = _428 * _227.xyz;
    _227 = float4(_1364.x, _1364.y, _1364.z, _227.w);
    float3 _1373 = (_608.xyz * _323) + _227.xyz;
    _227 = float4(_1373.x, _1373.y, _1373.z, _227.w);
    float3 _1383 = (_262.xyz * _210.zzz) + _227.xyz;
    _219 = float4(_1383.x, _1383.y, _1383.z, _219.w);
}

SPIRV_Cross_Output NativeCharacterFragment(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = stage_input.gl_FragCoord;
    gl_FragCoord.w = 1.0 / gl_FragCoord.w;
    vs_TEXCOORD0 = stage_input.vs_TEXCOORD0;
    vs_TEXCOORD3 = stage_input.vs_TEXCOORD3;
    vs_TEXCOORD4 = stage_input.vs_TEXCOORD4;
    vs_TEXCOORD10 = stage_input.vs_TEXCOORD10;
    vs_TEXCOORD6 = stage_input.vs_TEXCOORD6;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._219 = _219;
    return stage_output;
}

float4 _HeadBoneForward;

struct CharacterVaryings{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD3 : TEXCOORD1;
    float3 vs_TEXCOORD4 : TEXCOORD2;
    float3 vs_TEXCOORD6 : TEXCOORD3;
    float3 vs_TEXCOORD10 : TEXCOORD4;
    float4 gl_FragCoord : SV_Position;
};
SPIRV_Cross_Output frag(CharacterVaryings i,bool front:SV_IsFrontFace){clip(dot(normalize(i.vs_TEXCOORD4),normalize(_HeadBoneForward.xyz))-.5);SPIRV_Cross_Input p;p.vs_TEXCOORD0=i.vs_TEXCOORD0;p.vs_TEXCOORD3=i.vs_TEXCOORD3;p.vs_TEXCOORD4=i.vs_TEXCOORD4;p.vs_TEXCOORD6=i.vs_TEXCOORD6;p.vs_TEXCOORD10=i.vs_TEXCOORD10;p.gl_FragCoord=i.gl_FragCoord;SPIRV_Cross_Output r=NativeCharacterFragment(p);float3 eyeAlbedo=_BaseMap.Sample(sampler_BaseMap,i.vs_TEXCOORD0).rgb*_BaseColor.rgb;r._219.rgb=lerp(r._219.rgb,eyeAlbedo*_VirtualLightColor[(int)_VirtualLightIndex],.85);return r;}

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
    cv_198 = cv_150 + _VirtualLightDir[cv_235];
    cv_245 = dot(cv_198, cv_198);
    cv_245 = max(cv_245, 6.103515625e-05f);
    cv_245 = rsqrt(cv_245);
    cvvs_TEXCOORD6 = cv_245.xxx * cv_198;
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
    
CharacterVaryings o;o.vs_TEXCOORD0=cvvs_TEXCOORD0;o.vs_TEXCOORD3=cvvs_TEXCOORD3;o.vs_TEXCOORD4=cvvs_TEXCOORD4;o.vs_TEXCOORD6=cvvs_TEXCOORD6;o.vs_TEXCOORD10=cvvs_TEXCOORD10;o.gl_FragCoord=cvgl_Position;return o;}
