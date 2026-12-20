Shader "DollLife/Reconstructed Park ToonLitCutoutEmission" {
Properties {
 _RecoveredNightMix("Night mix",Range(0,1))=0
 _NightBaseMap("Night BaseMap",2D)="white"{}
 _NightMaskMap("Night MaskMap",2D)="black"{}
 _NightShadeMap("Night ShadeMap",2D)="gray"{}
 _NightBumpMap("Night BumpMap",2D)="bump"{}
 _NightEmissionMap("Night EmissionMap",2D)="white"{}

		_WorkflowMode ("WorkflowMode", Float) = 1
		[SelectionGrid(4, off)] _VirtualLightIndex ("Use Virtual Dir.Light", Float) = 0
		[Toggle()] _ToggleIgnoreLightColor ("Ignore Dir.Light Color", Float) = 0
		_EnvLightStrength ("Env Light Strength", Range(0, 1)) = 1
		[NoScaleOffset] _BaseMap ("Albedo", 2D) = "white" {}
		_BaseColor ("Color", Color) = (1,1,1,1)
		_Saturation ("Saturation", Range(-100, 100)) = 0
		_Smoothness ("Smoothness", Range(0, 1)) = 0.5
		_SmoothnessTextureChannel ("Smoothness texture channel", Float) = 0
		_Metallic ("Metallic", Range(0, 1)) = 0
		_SpecColor ("Specular", Color) = (0.2,0.2,0.2,1)
		[Toggle(_NORMALMAP)] _ToggleBumpMap ("Use Normal Map", Float) = 0
		_BumpScale ("Scale", Float) = 1
		[NoScaleOffset] _BumpMap ("Normal Map", 2D) = "bump" {}
		[RangeExtBoth(0.0, 1.0)] _ShadeThreshold ("Shade Threshold", Float) = 0.5
		[Min(1.0)] _ShadeSharpness ("Shade Sharpness", Float) = 20
		_ShadeColor ("Shade Tint (RGB)", Color) = (1,1,1,1)
		[NoScaleOffset] _ShadeMap ("Shade Map (RGB)", 2D) = "grey" {}
		[NoScaleOffset] _MaskMap ("Mask Map (R:metal), (G:shade), (B:spec), (A:shadow)", 2D) = "black" {}
		[ToggleUI] _ToggleReceiveShadowGMask ("Receive Shadow A Mask", Float) = 0
		[ToggleUI] _ToggleSpecular ("Use Specular", Float) = 0
		_SpecTintColor ("Spec Tint(RGB)", Color) = (1,1,1,1)
		[VecSymRange(3, 5.0)] _SpecDirAdj ("Spec Dir. Adjust", Vector) = (0,0,0,1)
		[PowerSlider(4)] _SpecExp ("Spec Area Exponent", Range(1, 64)) = 4
		_SpecThreshold ("Spec Threshold", Range(0, 1)) = 0.2
		[Min(1.0)] _SpecSharpness ("Spec Sharpness", Float) = 20
		[RangeExtMax(0.0, 1.0)] _SpecStrength ("Spec Strength", Float) = 1
		[ToggleUI] _ToggleInvSpecular ("Use Inv.Specular", Float) = 0
		[VecSymRange(3, 5.0)] _InvSpecDirAdj ("Inv.Spec Dir. Adjust", Vector) = (0,0,0,1)
		_InvSpecColor ("Inv.Spec Tint (RGB)", Color) = (1,1,1,1)
		[PowerSlider(2)] _InvSpecExp ("Inv.Spec Area Exponent", Range(1, 16)) = 4
		_InvSpecThreshold ("Inv.Spec Threshold", Range(0, 1)) = 0.2
		[Min(1.0)] _InvSpecSharpness ("Inv.Spec Sharpness", Float) = 20
		[RangeExtMax(0.0, 1.0)] _InvSpecStrength ("Inv.Spec Strength", Float) = 1
		_AdditionalLightThreshold ("Add.Light Threshold", Range(0, 1)) = 0.2
		[Min(1.0)] _AdditionalLightSharpness ("Add.Light Sharpness", Float) = 50
		[RangeExtMax(0.0, 1.0)] _AdditionalLightStrength ("Add.Light Strength", Float) = 1
		_BakeSmoothness ("(for bake) Smoothness", Range(0, 1)) = 0.5
		[Toggle(_EMISSION)] _ToggleEmission ("Use Emission", Float) = 0
		_EmissionColor ("Emission Color", Color) = (0,0,0,1)
		_EmissionMap ("Emission", 2D) = "white" {}
		[RangeExtMax(0.0, 1.0)] _EmissionStrength ("Emission Strength", Float) = 1
		[KeywordEnum(None, Cutoff)] _AlphaTest ("Use Alpha Clip", Float) = 0
		_Cutoff ("Alpha Clip Threshold", Range(0, 1)) = 0.5
		_DitherAlpha ("Dither Fade", Range(-0.0001, 1.0001)) = 0
		_DitherScale ("Dither Scale", Float) = 1
		[Toggle] _DirectionalFresnel ("Directional Fresnel", Float) = 0
		_FresnelThreshold ("Fresnel Threshold", Range(0, 1)) = 0.5
		_FresnelSmooth ("Fresnel Smooth", Range(0, 0.5)) = 0.5
		_FresnelIntensity ("Fresnel Intensity", Float) = 1
		_ReflProbeIntensity ("Non Metal Reflection Probe Intensity", Float) = 1
		_MetalReflProbeIntensity ("Metal Reflection Probe Intensity", Float) = 1
		[ToggleUI] _CustomShadow ("Custome Shadow", Float) = 0
		_CustomShadowBlendWeight ("Custom Shadow Blend Weight", Range(0, 1)) = 0.5
		_CustomShadowColor ("Custom Shadow Color (RGB))", Color) = (0,0,0,1)
		[ToggleUI] _FogEnable ("Fog Enable", Float) = 1
		_Surface ("__surface", Float) = 0
		_Blend ("__blend", Float) = 0
		_Cull ("__cull", Float) = 2
		[ToggleUI] _AlphaClip ("__clip", Float) = 0
		[HideInInspector] _SrcBlend ("__src", Float) = 1
		[HideInInspector] _DstBlend ("__dst", Float) = 0
		[HideInInspector] _SrcBlendAlpha ("__srcA", Float) = 1
		[HideInInspector] _DstBlendAlpha ("__dstA", Float) = 0
		[HideInInspector] _ZWrite ("__zw", Float) = 1
		[Enum(UnityEngine.Rendering.CompareFunction)] [HideInInspector] _ZTest ("Z Test", Float) = 4
		[HideInInspector] _BlendModePreserveSpecular ("_BlendModePreserveSpecular", Float) = 1
		[HideInInspector] _AlphaToMask ("__alphaToMask", Float) = 0
		[HideInInspector] _AddPrecomputedVelocity ("_AddPrecomputedVelocity", Float) = 0
		[ToggleUI] _ReceiveShadows ("Receive Shadows", Float) = 1
		[HideInInspector] _QueueOffset ("Queue offset", Float) = 0
		[ToggleOff] _SpecularHighlights ("Specular Highlights", Float) = 1
		[ToggleOff] _EnvironmentReflections ("Environment Reflections", Float) = 1
		[HideInInspector] _ClearCoatMask ("_ClearCoatMask", Float) = 0
		[HideInInspector] _ClearCoatSmoothness ("_ClearCoatSmoothness", Float) = 0
	}
	
	SubShader { Tags { "RenderType"="Opaque" } Cull [_Cull] ZWrite [_ZWrite] Blend [_SrcBlend] [_DstBlend]
 Pass {
 HLSLPROGRAM
 #pragma target 5.0
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 #include "ParkCutoutEmission0.hlsl"
 #include "ParkCutoutEmissionVertex.hlsl"
 ENDHLSL
 } } }
