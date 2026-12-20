Shader "DollLife/Recovered Character Face"{
Properties {
_RecoveredOutlineColor("Outline",Color)=(.2,.18,.22,1)
_RecoveredOutlineWidth("Outline pixels",Float)=.65

		[HeaderFoldout(Shader Option)] [Enum(UnityEngine.Rendering.BlendMode)] _SrcBlend ("Src Blend", Float) = 1
		[Enum(UnityEngine.Rendering.BlendMode)] _DstBlend ("Dst Blend", Float) = 0
		[Enum(Off, 0, On, 1)] _ZWrite ("Z Write", Float) = 1
		[Enum(UnityEngine.Rendering.CullMode)] _Cull ("Cull", Float) = 2
		[Header(Root Bone)] [KeywordEnum(None, Biped_001, Biped_Pelvis, Biped_Head)] _RIG ("Rigged Root Bone", Float) = 3
		[HeaderFoldout(Base)] _BaseColor ("Base Tint (RGBA)", Color) = (1,1,1,1)
		[NoScaleOffset] _BaseMap ("Base Map (RGBA)", 2D) = "white" {}
		_BackFaceColor ("BackFace Tint (RGBA)", Color) = (1,1,1,1)
		[HeaderFoldout(Normal)] [Toggle(_NORMALMAP)] _ToggleBumpMap ("Use Normal Map", Float) = 0
		[NoScaleOffset] [Normal] _BumpMap ("Normal Map", 2D) = "bump" {}
		[HeaderFoldout(Normal Unmap)] _NormalUnmap ("Normal Unmap", Range(0, 1)) = 0
		[Vec(3)] _NormalUnmapCenterOffset ("Normal Unmap Center", Vector) = (0,0,0,1)
		[Toggle(_USE_SMOOTHNORMAL)] _UseSmoothNormal ("Use Smooth Normal (UV3)", Float) = 0
		[HeaderFoldout(Toon Shade)] [RangeExtBoth(0.0, 1.0)] _ShadeThreshold ("Shade Threshold", Float) = 0.5
		[Min(1.0)] _ShadeSharpness ("Shade Sharpness", Float) = 20
		_ShadeColor ("Shade Tint (RGB)", Color) = (1,1,1,1)
		[NoScaleOffset] _ShadeMap ("Shade Map (RGB)", 2D) = "grey" {}
		[NoScaleOffset] _MaskMap ("Mask Map (R:rim), (G:shade), (B:spec)", 2D) = "black" {}
		[HeaderFoldout(SDF)] [KeywordEnum(Off, On)] _SDF ("Use SDF", Float) = 0
		[NoScaleOffset] _SDFMap ("SDF Map (R:SDF, G:Ignore Shadow)", 2D) = "white" {}
		_SDFBrightnessOffset ("SDF Brightness Offset", Range(-0.5, 0.5)) = 0
		_SDFFeather ("SDF Feather", Range(0, 0.5)) = 0.05
		_SDFViewDirAmount ("SDF uses Camera Dir", Range(0, 1)) = 0
		_SDFPitch ("SDF Light Pitch Blend", Range(0, 1)) = 1
		_SDFBackLightLimit ("SDF Back Light Limit (0 = Off)", Range(0, 0.5)) = 0.3
		[Toggle(_IGNORE_SDF_LIGHT)] _ToggleIgnoreSDFLight ("Ignore SDF Light", Float) = 1
		[HeaderFoldout(Face)] [NoScaleOffset] _FaceMap ("Face Map (R:Neck Shadow Mask, G:Hair Transparent Mask, B:Hair Shadow Mask, Default black)", 2D) = "black" {}
		[NoScaleOffset] _ExpressionMap ("Expression Map (R:Cheek, G:Shy, B:Face Shadow, Default white)", 2D) = "white" {}
		_MaxEyeHairDistance ("Max Eye Hair Distance (Default 0.1)", Float) = 0.125
		[HideInInspector] _ExCheekColor ("Cheek Color (Default white)", Color) = (1,1,1,1)
		[HideInInspector] _ExCheekIntensity ("Cheek Intensity (Default 0)", Range(0, 1)) = 0
		[HideInInspector] _ExShyColor ("Shy Color (Default white)", Color) = (1,1,1,1)
		[HideInInspector] _ExShyIntensity ("Shy Intensity (Default 0)", Range(0, 1)) = 0
		[HideInInspector] _ExShadowColor ("Face Shadow Color (Default white)", Color) = (1,1,1,1)
		[HideInInspector] _ExShadowIntensity ("Face Shadow Intensity (Default 0)", Range(0, 1)) = 0
		[HeaderFoldout(Rim)] _RimWidth ("Rim Width", Float) = 0.5
		_RimEdgeSoftness ("Rim Edge Softness", Float) = 1
		_RimIntensity ("Rim Intensity", Float) = 0.5
		[ToggleUI] _ToggleIgnoreMainLightInRim ("Ignore Main Light(Rim)", Float) = 0
		[ToggleUI] _ToggleIgnoreNormalUnmapInRim ("Ignore NormalUnmap (Rim)", Float) = 0
		[Min(1.0)] _RimBlendSharpness ("Rim Color Blend Sharpness", Float) = 20
		_ModelScale ("Model Scale (Default 1)", Float) = 1
		[Header(Rim Toon Shade)] _RimLitThreshold ("Rim Lit Threshold", Range(0, 1)) = 0.2
		_RimLitColor ("Rim Lit Color (RGB)", Color) = (1,1,1,1)
		[RangeExtMax(0.0, 1.0)] _RimLitStrength ("Rim Lit Strength", Float) = 1
		_RimShadeThreshold ("Rim Shade Threshold", Range(0, 1)) = 0.2
		_RimShadeColor ("Rim Shade Color (RGB)", Color) = (1,1,1,1)
		[RangeExtMax(0.0, 1.0)] _RimShadeStrength ("Rim Shade Strength", Float) = 1
		[HeaderFoldout(Specular)] [ToggleUI] _ToggleSpecular ("Use Specular", Float) = 0
		_SpecColor ("Spec Tint (RGB)", Color) = (1,1,1,1)
		[VecSymRange(3, 5.0)] _SpecDirAdj ("Spec Dir. Adjust", Vector) = (0,0,0,1)
		[PowerSlider(4)] _SpecExp ("Spec Area Exponent", Range(1, 64)) = 4
		_SpecThreshold ("Spec Threshold", Range(0, 1)) = 0.2
		[Min(1.0)] _SpecSharpness ("Spec Sharpness", Float) = 20
		[RangeExtMax(0.0, 1.0)] _SpecStrength ("Spec Strength", Float) = 1
		[ToggleUI] _ToggleIgnoreSpecularInShadow ("Ignore Specular In Shadow", Float) = 1
		[HeaderFoldout(Inv Specular)] [ToggleUI] _ToggleInvSpecular ("Use Inv.Specular", Float) = 0
		_InvSpecColor ("Inv.Spec Tint (RGB)", Color) = (1,1,1,1)
		[PowerSlider(2)] _InvSpecExp ("Inv.Spec Area Exponent", Range(1, 16)) = 4
		_InvSpecThreshold ("Inv.Spec Threshold", Range(0, 1)) = 0.2
		[Min(1.0)] _InvSpecSharpness ("Inv.Spec Sharpness", Float) = 20
		[RangeExtMax(0.0, 1.0)] _InvSpecStrength ("Inv.Spec Strength", Float) = 1
		[HeaderFoldout(Emission)] [Toggle(_EMISSION)] _ToggleEmission ("Use Emission", Float) = 1
		_EmissionMap ("Emission Map (RGB)", 2D) = "white" {}
		[Toggle] _UseEmissionScreenUV ("Use Screen-Space UV for Emission Map", Float) = 0
		[Toggle] _UseEmissionMapAlpha ("Use Alpha Channel of Emission Map", Float) = 0
		[Enum(AT.Shader.EmissionBlendType)] _EmissionBlendType ("Emission Blend Type", Float) = 0
		_EmissionColor ("Emission Tint", Color) = (0,0,0,1)
		[RangeExtMax(0.0, 1.0)] _EmissionStrength ("Emission Strength", Float) = 1
		[HeaderFoldout(Light)] [Header(Main Light)] [SelectionGrid(4, off)] _VirtualLightIndex ("Use Virtual Dir.Light", Float) = 1
		[Toggle()] _ToggleIgnoreLightColor ("Ignore Dir.Light Color", Float) = 0
		_EnvLightStrength ("Env Light Strength", Range(0, 1)) = 0
		[Header(Add Light)] _AdditionalLightIntensity ("Add.Light Intensity", Range(0, 10)) = 1
		_AdditionalLightThreshold ("Add.Light Threshold", Range(0, 1)) = 0.3
		[Min(1.0)] _AdditionalLightSharpness ("Add.Light Sharpness", Float) = 50
		[RangeExtMax(0.0, 1.0)] _AdditionalLightStrength ("Add.Light Strength", Float) = 0.2
		[RangeExtMax(0.0, 1.0)] _AdditionalLightSumLimit ("Add.Light Sum Limit (0 = No Limit)", Float) = 0
		[Header(Add Light Specular)] _AdditionalLightApplyToSpec ("Add.Light → Spec", Range(0, 1)) = 0.75
		[Min(0.0)] _AdditionalLightSpecSpread ("Add.Light Spec Area", Float) = 1
		[Header(Add Rim Light)] _AdditionalRimLightThreshold ("Add.Light Rim Threshold", Range(0, 1)) = 1
		_AdditionalRimLightMultply ("Add.Light Rim Multiply", Range(1, 10)) = 1
		[HideInInspector] _ToggleAdditionalLightCurve ("Use Add.Light Curve (Contour)", Float) = 0
		[HideInInspector] [NoScaleOffset] _AdditionalLightCurveLUT ("Add.Light Curve LUT", 2D) = "white" {}
		[HeaderFoldout(Shadow)] [Toggle(_RECEIVE_SHADOWS_OFF)] _ToggleReceiveShadows ("Receive Shadows Off", Float) = 0
		[RangeExtBoth(0.0, 1.0)] _ReceiveShadowThreshold ("Receive Shadow Threshold", Float) = 0.6
		[Min(1.0)] _ReceiveShadowSharpness ("Receive Shadow Sharpness 0", Float) = 20
		[HeaderFoldout(Custom Shadow)] _HairShadowParam ("Hair Shadow Param (x:Distance, y:Strength, z:DepthOffset)", Vector) = (0.2,1,0,0)
		_SkirtShadowParam ("Skirt Shadow Param (x:Distance, y:Strength, z:DepthOffset)", Vector) = (0,0,0,0)
		[HeaderFoldout(Outline)] [TogglePass(Outline)] _ToggleOutlinePass ("Draw Outline", Float) = 1
		[Toggle(_OUTLINE_MINUS_AVAILABLE)] _ToggleOutlineMinusAvailable ("Don't Draw Vertex Alpha 0", Float) = 1
		[ToggleUI] _ToggleOutlineVertexColor ("Use Vertex Color For Outline", Float) = 1
		[HDR] _OutlineColor ("Outline Tint", Color) = (0,0,0,1)
		[HideInInspector] [HDR] _OutlineEdgeColor ("Outline Edge Tint", Color) = (0,0,0,1)
		_NormalEdgeAngle ("Normal Edge Angle", Range(1, 179)) = 50
		_Outline2DWidth ("Width", Range(0, 10)) = 0.6
		_OutlineZMinRefine ("Z Min Refine", Range(0, 1)) = 0.3
		[HeaderFoldout(Depth Offset)] [Toggle(_DEPTH_OFFSET)] _ToggleDepthOffset ("Use Depth Offset", Float) = 0
		_DepthOffset ("Depth Offset (meters)", Float) = 0
		[HeaderFoldout(Alpha Cufoff)] [KeywordEnum(None, Cutoff, FadeAll)] _AlphaTest ("Use Alpha Clip", Float) = 0
		_Cutoff ("Alpha Clip Threshold", Range(0, 1)) = 0.5
		[HeaderFoldout(Dither)] _DitherAlpha ("Dither Fade", Range(-0.0001, 1.0001)) = 0
		_DitherMap ("Dither Noise Map (A)", 2D) = "white" {}
		[Enum(AT.Shader.DitherDirectionType)] _DitherDirection ("Dither Direction (Only FadeAll)", Float) = 0
		_DitherDirectionWeight ("Dither Direction Weight (Only FadeAll)", Range(0.5, 2)) = 1
		[Enum(AT.Shader.DitherSourceType)] _DitherSource ("Dither Source (None=Procedural IGN)", Float) = 0
		[HeaderFoldout(Fog)] [ToggleUI] _FogEnable ("Fog Enable", Float) = 0
		[HeaderFoldout(OuterGlow)] _OuterGlowStrength ("OuterGlow Strength", Range(0, 1)) = 0
		[HideInInspector] _OuterGlowColorMask ("(OuterGlow ColorMask)", Float) = 0
		[HideInInspector] _OuterGlowSourceGroupId ("(OuterGlow Source GroupId)", Float) = 0
		[HideInInspector] _HeadBoneForward ("", Vector) = (0,0,1,0)
		[HideInInspector] _HeadBoneUp ("", Vector) = (0,1,0,0)
		[HideInInspector] _HeadBoneRight ("", Vector) = (1,0,0,0)
		[HideInInspector] _PerObjShadowCasterId ("Per Object Shadow Caster Id", Float) = -1
	}
	
	SubShader{Tags {"RenderType"="Opaque"} Cull [_Cull] ZWrite [_ZWrite] Blend [_SrcBlend] [_DstBlend]

Pass{HLSLPROGRAM
#pragma target 5.0
#pragma vertex vert
#pragma fragment frag
#include "UnityCG.cginc"
#include "FaceRuntime.hlsl"
ENDHLSL
}Pass {Name "Recovered eye color and stencil" ZWrite Off ZTest LEqual
Stencil {Ref 2 ReadMask 2 WriteMask 2 Comp Always Pass Replace}
HLSLPROGRAM
#pragma target 5.0
#pragma vertex vert
#pragma fragment frag
#include "UnityCG.cginc"
#include "FaceEyeRuntime.hlsl"
ENDHLSL
}
Pass {Name "ShadowCaster" Tags {"LightMode"="ShadowCaster"} ZWrite On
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