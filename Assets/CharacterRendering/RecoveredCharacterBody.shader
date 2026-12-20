Shader "DollLife/Recovered Character Body"{
Properties {
_RecoveredOutlineColor("Outline",Color)=(.2,.18,.22,1)
_RecoveredOutlineWidth("Outline pixels",Float)=.65
_DollContourStrength("Blender contour strength",Range(0,1))=0.68
_DollContourColor("Blender contour tint",Color)=(.19,.17,.23,1)

		[SelectionGrid(8, 1)] _LayerIndex ("Select Layer Index", Float) = 0
		[Enum(UnityEngine.Rendering.BlendMode)] _SrcBlend ("Src Blend", Float) = 1
		[Enum(UnityEngine.Rendering.BlendMode)] _DstBlend ("Dst Blend", Float) = 0
		[Enum(Off, 0, On, 1)] _ZWrite ("Z Write", Float) = 1
		[Enum(UnityEngine.Rendering.CullMode)] _Cull ("Cull", Float) = 2
		[KeywordEnum(None, Biped_001, Biped_Pelvis, Biped_Head)] _RIG ("Rigged Root Bone", Float) = 0
		[NoScaleOffset] _BaseMap ("Base Map (RGBA)", 2D) = "white" {}
		_BaseColor ("Base Tint (RGBA)", Color) = (1,1,1,1)
		_BackFaceColor ("BackFace Tint (RGBA)", Color) = (1,1,1,1)
		[Toggle(_NORMALMAP)] _ToggleBumpMap ("Use Normal Map", Float) = 0
		_BumpScale ("Bump Scale", Range(0, 1)) = 1
		[NoScaleOffset] [Normal] _BumpMap ("Normal Map", 2D) = "bump" {}
		_NormalUnmapVec0 ("Normal Unmap 0", Vector) = (0,0,0,0)
		_NormalUnmapVec1 ("Normal Unmap 1", Vector) = (0,0,0,0)
		[Vec(3)] _NormalUnmapCenterOffset ("Normal Unmap Center", Vector) = (0,0,0,1)
		[Toggle(_USE_SMOOTHNORMAL)] _UseSmoothNormal ("Use Smooth Normal (UV3)", Float) = 0
		[NoScaleOffset] _ShadeMap ("Shade Map (RGB)", 2D) = "grey" {}
		_ShadeColor0 ("Shade Tint 0", Color) = (1,1,1,1)
		_ShadeColor1 ("Shade Tint 1", Color) = (1,1,1,1)
		_ShadeColor2 ("Shade Tint 2", Color) = (1,1,1,1)
		_ShadeColor3 ("Shade Tint 3", Color) = (1,1,1,1)
		_ShadeColor4 ("Shade Tint 4", Color) = (1,1,1,1)
		_ShadeColor5 ("Shade Tint 5", Color) = (1,1,1,1)
		_ShadeColor6 ("Shade Tint 6", Color) = (1,1,1,1)
		_ShadeColor7 ("Shade Tint 7", Color) = (1,1,1,1)
		_ShadeThresholdVec0 ("Shade Threshold 0", Vector) = (0.5,0.5,0.5,0.5)
		_ShadeThresholdVec1 ("Shade Threshold 1", Vector) = (0.5,0.5,0.5,0.5)
		_ShadeSharpnessVec0 ("Shade Sharpness 0", Vector) = (20,20,20,20)
		_ShadeSharpnessVec1 ("Shade Sharpness 1", Vector) = (20,20,20,20)
		[NoScaleOffset] _MaskMap ("Mask Map (R:rim), (G:shade), (B:spec), (A:layer)", 2D) = "black" {}
		_RimWidthVec0 ("Rim Width 0", Vector) = (0.5,0.5,0.5,0.5)
		_RimWidthVec1 ("Rim Width 1", Vector) = (0.5,0.5,0.5,0.5)
		_RimEdgeSoftnessVec0 ("Rim Edge Softness 0", Vector) = (1,1,1,1)
		_RimEdgeSoftnessVec1 ("Rim Edge Softness 1", Vector) = (1,1,1,1)
		_RimIntensityVec0 ("Rim Intensity 0 (Front Face)", Vector) = (0.5,0.5,0.5,0.5)
		_RimIntensityVec1 ("Rim Intensity 1 (Front Face)", Vector) = (0.5,0.5,0.5,0.5)
		_RimLitThresholdVec0 ("Rim Lit Threshold 0", Vector) = (0.2,0.2,0.2,0.2)
		_RimLitThresholdVec1 ("Rim Lit Threshold 1", Vector) = (0.2,0.2,0.2,0.2)
		_RimLitColor0 ("Rim Lit Color 0", Color) = (1,1,1,1)
		_RimLitColor1 ("Rim Lit Color 1", Color) = (1,1,1,1)
		_RimLitColor2 ("Rim Lit Color 2", Color) = (1,1,1,1)
		_RimLitColor3 ("Rim Lit Color 3", Color) = (1,1,1,1)
		_RimLitColor4 ("Rim Lit Color 4", Color) = (1,1,1,1)
		_RimLitColor5 ("Rim Lit Color 5", Color) = (1,1,1,1)
		_RimLitColor6 ("Rim Lit Color 6", Color) = (1,1,1,1)
		_RimLitColor7 ("Rim Lit Color 7", Color) = (1,1,1,1)
		_RimLitStrengthVec0 ("Rim Lit Strength 0", Vector) = (1,1,1,1)
		_RimLitStrengthVec1 ("Rim Lit Strength 0", Vector) = (1,1,1,1)
		_RimShadeThresholdVec0 ("Rim Shade Threshold 0", Vector) = (0.2,0.2,0.2,0.2)
		_RimShadeThresholdVec1 ("Rim Shade Threshold 1", Vector) = (0.2,0.2,0.2,0.2)
		_RimShadeColor0 ("Rim Shade Color 0", Color) = (1,1,1,1)
		_RimShadeColor1 ("Rim Shade Color 1", Color) = (1,1,1,1)
		_RimShadeColor2 ("Rim Shade Color 2", Color) = (1,1,1,1)
		_RimShadeColor3 ("Rim Shade Color 3", Color) = (1,1,1,1)
		_RimShadeColor4 ("Rim Shade Color 4", Color) = (1,1,1,1)
		_RimShadeColor5 ("Rim Shade Color 5", Color) = (1,1,1,1)
		_RimShadeColor6 ("Rim Shade Color 6", Color) = (1,1,1,1)
		_RimShadeColor7 ("Rim Shade Color 7", Color) = (1,1,1,1)
		_RimShadeStrengthVec0 ("Rim Shade Strength 0", Vector) = (1,1,1,1)
		_RimShadeStrengthVec1 ("Rim Shade Strength 1", Vector) = (1,1,1,1)
		[ToggleUI] _ToggleIgnoreMainLightInRim ("Ignore Main Light In Rim", Float) = 0
		[ToggleUI] _ToggleIgnoreNormalUnmapInRim ("Ignore NormalUnmap (Rim)", Float) = 0
		[Min(1.0)] _RimBlendSharpness ("Rim Color Blend Sharpness", Float) = 20
		[ToggleUI] _ToggleSpecular ("Use Specular", Float) = 0
		_SpecColor0 ("Spec Tint 0", Color) = (1,1,1,1)
		_SpecColor1 ("Spec Tint 1", Color) = (1,1,1,1)
		_SpecColor2 ("Spec Tint 2", Color) = (1,1,1,1)
		_SpecColor3 ("Spec Tint 3", Color) = (1,1,1,1)
		_SpecColor4 ("Spec Tint 4", Color) = (1,1,1,1)
		_SpecColor5 ("Spec Tint 5", Color) = (1,1,1,1)
		_SpecColor6 ("Spec Tint 6", Color) = (1,1,1,1)
		_SpecColor7 ("Spec Tint 7", Color) = (1,1,1,1)
		[VecSymRange(3, 5.0)] _SpecDirAdj ("Spec Dir. Adjust", Vector) = (0,0,0,1)
		_SpecExpVec0 ("Spec Area Exponent 0", Vector) = (4,4,4,4)
		_SpecExpVec1 ("Spec Area Exponent 1", Vector) = (4,4,4,4)
		_SpecThresholdVec0 ("Spec Threshold 0", Vector) = (0.2,0.2,0.2,0.2)
		_SpecThresholdVec1 ("Spec Threshold 1", Vector) = (0.2,0.2,0.2,0.2)
		_SpecSharpnessVec0 ("Spec Sharpness 0", Vector) = (20,20,20,20)
		_SpecSharpnessVec1 ("Spec Sharpness 1", Vector) = (20,20,20,20)
		_SpecStrengthVec0 ("Spec Strength 0", Vector) = (1,1,1,1)
		_SpecStrengthVec1 ("Spec Strength 1", Vector) = (1,1,1,1)
		[ToggleUI] _ToggleIgnoreSpecularInShadow ("Ignore Specular In Shadow", Float) = 1
		[ToggleUI] _ToggleInvSpecular ("Use Inv.Specular", Float) = 0
		_InvSpecColor0 ("Inv.Spec Tint 0", Color) = (1,1,1,1)
		_InvSpecColor1 ("Inv.Spec Tint 1", Color) = (1,1,1,1)
		_InvSpecColor2 ("Inv.Spec Tint 2", Color) = (1,1,1,1)
		_InvSpecColor3 ("Inv.Spec Tint 3", Color) = (1,1,1,1)
		_InvSpecColor4 ("Inv.Spec Tint 4", Color) = (1,1,1,1)
		_InvSpecColor5 ("Inv.Spec Tint 5", Color) = (1,1,1,1)
		_InvSpecColor6 ("Inv.Spec Tint 6", Color) = (1,1,1,1)
		_InvSpecColor7 ("Inv.Spec Tint 7", Color) = (1,1,1,1)
		_InvSpecExpVec0 ("Inv.Spec Area Exponent 0", Vector) = (4,4,4,4)
		_InvSpecExpVec1 ("Inv.Spec Area Exponent 1", Vector) = (4,4,4,4)
		_InvSpecThresholdVec0 ("Inv.Spec Threshold 0", Vector) = (0.2,0.2,0.2,0.2)
		_InvSpecThresholdVec1 ("Inv.Spec Threshold 1", Vector) = (0.2,0.2,0.2,0.2)
		_InvSpecSharpnessVec0 ("Inv.Spec Sharpness 0", Vector) = (20,20,20,20)
		_InvSpecSharpnessVec1 ("Inv.Spec Sharpness 1", Vector) = (20,20,20,20)
		_InvSpecStrengthVec0 ("Inv.Spec Strength 0", Vector) = (1,1,1,1)
		_InvSpecStrengthVec1 ("Inv.Spec Strength 0", Vector) = (1,1,1,1)
		[Toggle(_EMISSION)] _ToggleEmission ("Use Emission", Float) = 1
		_EmissionMap ("Emission Map (RGB)", 2D) = "white" {}
		[Toggle] _UseEmissionScreenUV ("Use Screen-Space UV for Emission Map", Float) = 0
		[Toggle] _UseEmissionMapAlpha ("Use Alpha Channel of Emission Map", Float) = 0
		[Enum(AT.Shader.EmissionBlendType)] _EmissionBlendType ("Emission Blend Type", Float) = 0
		_EmissionColor0 ("Emission Tint 0", Color) = (0,0,0,0)
		_EmissionColor1 ("Emission Tint 1", Color) = (0,0,0,0)
		_EmissionColor2 ("Emission Tint 2", Color) = (0,0,0,0)
		_EmissionColor3 ("Emission Tint 3", Color) = (0,0,0,0)
		_EmissionColor4 ("Emission Tint 4", Color) = (0,0,0,0)
		_EmissionColor5 ("Emission Tint 5", Color) = (0,0,0,0)
		_EmissionColor6 ("Emission Tint 6", Color) = (0,0,0,0)
		_EmissionColor7 ("Emission Tint 7", Color) = (0,0,0,0)
		_EmissionStrengthVec0 ("Emission Strength 0", Vector) = (0,0,0,0)
		_EmissionStrengthVec1 ("Emission Strength 1", Vector) = (0,0,0,0)
		[Toggle(_MATCAP)] _ToogleMatCap ("MatCap", Float) = 0
		[Enum(AT.Shader.LayerType)] _MatCapIdx0 ("MatCap Layer Index", Float) = 0
		[Enum(AT.Shader.LayerType)] _MatCapIdx1 ("MatCap Layer Index", Float) = 0
		[NoScaleOffset] _MatCapMap0 ("MatCap Map (Default:Black)", 2D) = "black" {}
		[NoScaleOffset] _MatCapMap1 ("MatCap Map (Default:Black)", 2D) = "black" {}
		_MatCapColor0 ("MatCapColor", Color) = (1,1,1,1)
		_MatCapColor1 ("MatCapColor", Color) = (1,1,1,1)
		_BlurLevelMatcap0 ("Blur Level of MatCap_Sampler", Range(0, 10)) = 0
		_BlurLevelMatcap1 ("Blur Level of MatCap_Sampler", Range(0, 10)) = 0
		[Enum(AT.Shader.ColorBlendType)] _BlendAddToMatCap0 ("BlendAddToMatCap", Float) = 0
		[Enum(AT.Shader.ColorBlendType)] _BlendAddToMatCap1 ("BlendAddToMatCap", Float) = 0
		_TweakMatCapUV0 ("Scale MatCapUV", Range(-0.5, 0.5)) = 0
		_TweakMatCapUV1 ("Scale MatCapUV", Range(-0.5, 0.5)) = 0
		_RotateMatCapUV0 ("Rotate MatCapUV", Range(-1, 1)) = 0
		_RotateMatCapUV1 ("Rotate MatCapUV", Range(-1, 1)) = 0
		[RangeExtMax(0.0, 1.0)] _MatcapStrength0 ("Matcap Strength", Float) = 1
		[RangeExtMax(0.0, 1.0)] _MatcapStrength1 ("Matcap Strength", Float) = 1
		[RangeExtMax(0.0, 64.0)] _MatcapExp0 ("Matcap Area Exponent", Float) = 1
		[RangeExtMax(0.0, 64.0)] _MatcapExp1 ("Matcap Area Exponent", Float) = 1
		_MatcapThreshold0 ("Matcap Threshold", Range(0, 1)) = 0
		_MatcapThreshold1 ("Matcap Threshold", Range(0, 1)) = 0
		[Min(1.0)] _MatcapSharpness0 ("Matcap Sharpness", Float) = 1
		[Min(1.0)] _MatcapSharpness1 ("Matcap Sharpness", Float) = 1
		[NoScaleOffset] _MatCapMaskMap ("MatCapMask Map (B:Mask)(Default:White)", 2D) = "white" {}
		[Toggle(_)] _MatcapBlendOnShadow ("Matcap Blend On Shadow", Float) = 0
		_MatcapOnShadowLevel ("Matcap Blend Level", Range(0, 1)) = 1
		[Toggle(_STOCKING)] _ToogleSTOCKING ("Stocking Map (B:Pattern)", Float) = 0
		[Enum(AT.Shader.LayerType)] _StockingIdx ("Stocking Layer Index", Float) = 0
		_StockingMap ("Stocking Texture", 2D) = "black" {}
		_StockingColor ("Stockings Color", Color) = (1,1,1,1)
		_StockingColorDark ("Dark Rim Color", Color) = (1,1,1,1)
		_StockingDarkWidth ("Dark Rim Width", Range(0, 0.96)) = 0.5
		[Enum(AT.Shader.ColorBlendType)] _StockingDarkColorType ("Dark Color Type", Float) = 0
		_StockingPower ("Stockings Power", Range(0.04, 1)) = 1
		_StockingLightedWidth ("Lighted Width", Range(1, 32)) = 1
		_StockingLightedIntensity ("Lighted Intensity", Range(0, 1)) = 0.25
		_StockingRoughness ("Roughness", Range(0, 1)) = 1
		[SelectionGrid(4, off)] _VirtualLightIndex ("Use Virtual Dir.Light", Float) = 1
		[Toggle()] _ToggleIgnoreLightColor ("Ignore Dir.Light Color", Float) = 0
		_EnvLightStrength ("Env Light Strength", Range(0, 1)) = 0
		_AdditionalLightIntensityVec0 ("_AdditionalLight Intensity 0", Vector) = (1,1,1,1)
		_AdditionalLightIntensityVec1 ("_AdditionalLight Intensity 1", Vector) = (1,1,1,1)
		_AdditionalLightThreshold ("Add.Light Threshold", Range(0, 1)) = 0.3
		[Min(1.0)] _AdditionalLightSharpness ("Add.Light Sharpness", Float) = 50
		[RangeExtMax(0.0, 1.0)] _AdditionalLightStrength ("Add.Light Strength", Float) = 0.2
		[RangeExtMax(0.0, 1.0)] _AdditionalLightSumLimit ("Add.Light Sum Limit (0 = No Limit)", Float) = 0
		_AdditionalLightApplyToSpec ("Add.Light → Spec", Range(0, 1)) = 0.75
		[Min(0.0)] _AdditionalLightSpecSpread ("Add.Light Spec Area", Float) = 1
		_AdditionalRimLightThreshold ("Add.Light Rim Threshold", Range(0, 1)) = 1
		_AdditionalRimLightMultply ("Add.Light Rim Multiply", Range(1, 10)) = 1
		[HideInInspector] _ToggleAdditionalLightCurve ("Use Add.Light Curve (Contour)", Float) = 0
		[HideInInspector] [NoScaleOffset] _AdditionalLightCurveLUT ("Add.Light Curve LUT", 2D) = "white" {}
		[NoScaleOffset] _ShadowMap ("ShadowMask (R:Neck, G:Skirt, B:Leg)", 2D) = "black" {}
		[Toggle(_RECEIVE_SHADOWS_OFF)] _ToggleReceiveShadows ("Receive Shadows Off", Float) = 0
		_ReceiveShadowThresholdVec0 ("_ReceiveShadowThreshold 0", Vector) = (0.6,0.6,0.6,0.6)
		_ReceiveShadowThresholdVec1 ("_ReceiveShadowThreshold 1", Vector) = (0.6,0.6,0.6,0.6)
		[Min(1.0)] _ReceiveShadowSharpness ("Receive Shadow Sharpness 0", Float) = 20
		_FaceShadowParm ("Face Shadow Param ", Vector) = (0.2,1,-0.02,0)
		_SkirtShadowParam ("Skirt Shadow Param ", Vector) = (1,1,-0.02,0)
		[TogglePass(Outline)] _ToggleOutlinePass ("Draw Outline", Float) = 1
		[Toggle(_OUTLINE_MINUS_AVAILABLE)] _ToggleOutlineMinusAvailable ("Don't Draw Vertex Alpha 0", Float) = 1
		[ToggleUI] _ToggleOutlineVertexColor ("Use Vertex Color For Outline", Float) = 1
		[HDR] _OutlineColor ("Outline Tint", Color) = (0,0,0,1)
		[HideInInspector] [HDR] _OutlineEdgeColor ("Outline Edge Tint", Color) = (0,0,0,1)
		_NormalEdgeAngle ("Normal Edge Angle", Range(1, 179)) = 50
		_Outline2DWidth ("Width", Range(0, 10)) = 0.6
		_OutlineZMinRefine ("Z Min Refine", Range(0, 1)) = 0.3
		[Toggle(_DEPTH_OFFSET)] _ToggleDepthOffset ("Use Depth Offset", Float) = 0
		_DepthOffset ("Depth Offset (meters)", Float) = 0
		[KeywordEnum(None, Cutoff, FadeAll)] _AlphaTest ("Use Alpha Clip", Float) = 0
		_Cutoff ("Alpha Clip Threshold", Range(0, 1)) = 0.5
		[Enum(AT.Shader.DitherSourceType)] _DitherSource ("Dither Source (None=Procedural IGN)", Float) = 0
		_DitherAlpha ("Dither Fade", Range(-0.0001, 1.0001)) = 0
		_DitherMap ("Dither Noise Map (A)", 2D) = "white" {}
		[Enum(AT.Shader.DitherDirectionType)] _DitherDirection ("Dither Direction (Only FadeAll)", Float) = 0
		_DitherDirectionWeight ("Dither Direction Weight (Only FadeAll)", Range(0.5, 2)) = 1
		[ToggleUI] _FogEnable ("Fog Enable", Float) = 0
		[Header(OuterGlow)] _OuterGlowStrength ("OuterGlow Strength", Range(0, 1)) = 0
		[HideInInspector] _OuterGlowColorMask ("(OuterGlow ColorMask)", Float) = 0
		[HideInInspector] _OuterGlowSourceGroupId ("(OuterGlow Source GroupId)", Float) = 0
		[HideInInspector] _HeadBoneForward ("", Vector) = (0,0,1,0)
		[HideInInspector] _HeadBoneUp ("", Vector) = (0,1,0,0)
		[HideInInspector] _HeadBoneRight ("", Vector) = (1,0,0,0)
		_ModelScale ("Model Scale (Default 1)", Float) = 1
		[HideInInspector] _PerObjShadowCasterId ("Per Object Shadow Caster Id", Float) = -1
	}
	
	SubShader{Tags {"RenderType"="Opaque"} Cull [_Cull] ZWrite [_ZWrite] Blend [_SrcBlend] [_DstBlend]
Pass {Name "Reconstructed outline" Cull Front ZWrite On
 CGPROGRAM
 #pragma vertex vertOutline
 #pragma fragment fragOutline
 #include "UnityCG.cginc"
 sampler2D _BaseMap;float4 _RecoveredOutlineColor;float _RecoveredOutlineWidth,_AlphaTest,_Cutoff;
 struct O{float4 pos:SV_POSITION;float2 uv:TEXCOORD0;};
 O vertOutline(appdata_base v){O o;o.pos=UnityObjectToClipPos(v.vertex);float3 n=mul((float3x3)UNITY_MATRIX_IT_MV,v.normal);float2 d=normalize(n.xy+float2(.00001,.00001));o.pos.xy+=d*(2*_RecoveredOutlineWidth*clamp(min(_ScreenParams.x/480.0,_ScreenParams.y/854.0),.75,3.0)/_ScreenParams.xy)*o.pos.w;o.uv=v.texcoord;return o;}
 float4 fragOutline(O i):SV_Target{if(_AlphaTest>.5)clip(tex2D(_BaseMap,i.uv).a-_Cutoff);return _RecoveredOutlineColor;}
 ENDCG
 }
Pass{HLSLPROGRAM
#pragma target 5.0
#pragma vertex vert
#pragma fragment frag
#include "UnityCG.cginc"
#include "BodyRuntime.hlsl"
ENDHLSL
}Pass {Name "ShadowCaster" Tags {"LightMode"="ShadowCaster"} ZWrite On
 CGPROGRAM
 #pragma vertex depthVert
 #pragma fragment depthFrag
 #pragma multi_compile_shadowcaster
 #include "UnityCG.cginc"
 sampler2D _BaseMap;float _AlphaTest,_Cutoff;
 struct D {V2F_SHADOW_CASTER;float2 uv:TEXCOORD1;};
 D depthVert(appdata_base v){D o;o.uv=v.texcoord;TRANSFER_SHADOW_CASTER_NORMALOFFSET(o) return o;}
 float4 depthFrag(D i):SV_Target{if(_AlphaTest>.5)clip(tex2D(_BaseMap,i.uv).a-_Cutoff);SHADOW_CASTER_FRAGMENT(i)}
 ENDCG}
}}
