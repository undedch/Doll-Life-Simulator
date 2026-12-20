cbuffer UnityPerMaterial
{
    float _VirtualLightIndex : packoffset(c0);
    float4 _BaseMap_ST : packoffset(c1);
    float4 _BaseColor : packoffset(c2);
    float _Saturation : packoffset(c3);
    float _17_m4 : packoffset(c3.y);
    float _Surface : packoffset(c3.z);
    float _ShadeThreshold : packoffset(c3.w);
    float _ShadeSharpness : packoffset(c4);
    float3 _ShadeColor : packoffset(c5);
    float _17_m9 : packoffset(c5.w);
    float4 _17_m10 : packoffset(c6);
    float4 _17_m11 : packoffset(c7);
    float4 _17_m12 : packoffset(c8);
    float4 _17_m13 : packoffset(c9);
};

cbuffer UnityPerDraw
{
    float4 unity_ObjectToWorld[4] : packoffset(c0);
    float4 unity_WorldToObject[4] : packoffset(c4);
    float4 _45_m2 : packoffset(c8);
    float4 _45_m3 : packoffset(c9);
    float4 _45_m4 : packoffset(c10);
    float4 _45_m5 : packoffset(c11);
    float4 _45_m6[2] : packoffset(c12);
    float4 _45_m7 : packoffset(c14);
    float4 _45_m8 : packoffset(c15);
    float4 _45_m9 : packoffset(c16);
    float4 _45_m10 : packoffset(c17);
    float4 _45_m11 : packoffset(c18);
    float4 _45_m12 : packoffset(c19);
    float4 _45_m13 : packoffset(c20);
    float4 _45_m14 : packoffset(c21);
    float4 _45_m15 : packoffset(c22);
    float4 _45_m16 : packoffset(c23);
    float4 _45_m17 : packoffset(c24);
    float4 _45_m18 : packoffset(c25);
    float4 _45_m19 : packoffset(c26);
    float4 _45_m20 : packoffset(c27);
    float4 _45_m21 : packoffset(c28);
    float4 _45_m22 : packoffset(c29);
    float4 _45_m23 : packoffset(c30);
    float4 _45_m24 : packoffset(c31);
    float4 _45_m25 : packoffset(c32);
    float4 _45_m26 : packoffset(c33);
    float4 _45_m27 : packoffset(c34);
    float4 _45_m28 : packoffset(c35);
    float4 _45_m29[4] : packoffset(c36);
    float4 _45_m30[4] : packoffset(c40);
    float4 _45_m31 : packoffset(c44);
    float4 _45_m32 : packoffset(c45);
    float4 _45_m33 : packoffset(c46);
};

cbuffer VGlobals765126519
{
    float3 _WorldSpaceCameraPos : packoffset(c0);
    float4 unity_OrthoParams : packoffset(c1);
    float4 unity_MatrixV[4] : packoffset(c2);
    float4 unity_MatrixVP[4] : packoffset(c6);
};


static float4 gl_Position;
static float2 vs_TEXCOORD0;
static float2 _11;
static float4 _32;
static float vs_TEXCOORD1;
static float3 vs_TEXCOORD2;
static float3 _151;
static float3 vs_TEXCOORD3;
static float3 vs_TEXCOORD4;

struct SPIRV_Cross_Input
{
    float4 _32 : POSITION;
    float2 _11 : TEXCOORD1;
    float3 _151 : TEXCOORD2;
};

struct SPIRV_Cross_Output
{
    float2 vs_TEXCOORD0 : TEXCOORD0;
    float3 vs_TEXCOORD2 : TEXCOORD1;
    float3 vs_TEXCOORD3 : TEXCOORD2;
    float vs_TEXCOORD1 : TEXCOORD3;
    float3 vs_TEXCOORD4 : TEXCOORD4;
    float4 gl_Position : SV_Position;
};

static float3 _30;
static float _75;
static float4 _111;
static bool _192;

void vert_main()
{
    vs_TEXCOORD0 = (_11 * _BaseMap_ST.xy) + _BaseMap_ST.zw;
    _30 = _32.yyy * unity_ObjectToWorld[1].xyz;
    _30 = (unity_ObjectToWorld[0].xyz * _32.xxx) + _30;
    _30 = (unity_ObjectToWorld[2].xyz * _32.zzz) + _30;
    _30 += unity_ObjectToWorld[3].xyz;
    _75 = _30.y * unity_MatrixV[1].z;
    _75 = (unity_MatrixV[0].z * _30.x) + _75;
    _75 = (unity_MatrixV[2].z * _30.z) + _75;
    _75 += unity_MatrixV[3].z;
    vs_TEXCOORD1 = _75;
    _111 = _30.yyyy * unity_MatrixVP[1];
    _111 = (unity_MatrixVP[0] * _30.xxxx) + _111;
    _111 = (unity_MatrixVP[2] * _30.zzzz) + _111;
    gl_Position = _111 + unity_MatrixVP[3];
    vs_TEXCOORD2 = _30;
    _30 = (-_30) + _WorldSpaceCameraPos;
    _111.x = dot(_151, unity_WorldToObject[0].xyz);
    _111.y = dot(_151, unity_WorldToObject[1].xyz);
    _111.z = dot(_151, unity_WorldToObject[2].xyz);
    _75 = dot(_111.xyz, _111.xyz);
    _75 = max(_75, 1.1754943508222875079687365372222e-38f);
    _75 = rsqrt(_75);
    float3 _184 = _75.xxx * _111.xyz;
    _111 = float4(_184.x, _184.y, _184.z, _111.w);
    vs_TEXCOORD3 = _111.xyz;
    _192 = unity_OrthoParams.w == 0.0f;
    _111.x = unity_MatrixV[0].z;
    _111.y = unity_MatrixV[1].z;
    _111.z = unity_MatrixV[2].z;
    float3 _209;
    if (_192)
    {
        _209 = _30;
    }
    else
    {
        _209 = _111.xyz;
    }
    _30 = _209;
    vs_TEXCOORD4 = _30;
    
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    _11 = stage_input._11;
    _32 = stage_input._32;
    _151 = stage_input._151;
    vert_main();
    SPIRV_Cross_Output stage_output;
    stage_output.gl_Position = gl_Position;
    stage_output.vs_TEXCOORD0 = vs_TEXCOORD0;
    stage_output.vs_TEXCOORD1 = vs_TEXCOORD1;
    stage_output.vs_TEXCOORD2 = vs_TEXCOORD2;
    stage_output.vs_TEXCOORD3 = vs_TEXCOORD3;
    stage_output.vs_TEXCOORD4 = vs_TEXCOORD4;
    return stage_output;
}
