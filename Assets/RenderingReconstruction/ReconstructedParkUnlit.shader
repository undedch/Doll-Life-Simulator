Shader "DollLife/Reconstructed Park ToonLitUnlit" {
Properties {
 _RecoveredNightMix("Night mix",Range(0,1))=0
 _NightBaseMap("Night BaseMap",2D)="white"{}
 _NightMaskMap("Night MaskMap",2D)="black"{}
 _NightShadeMap("Night ShadeMap",2D)="gray"{}
 _NightBumpMap("Night BumpMap",2D)="bump"{}
 _NightEmissionMap("Night EmissionMap",2D)="white"{}

		[SelectionGrid(4, off)] _VirtualLightIndex ("Use Virtual Dir.Light", Float) = 0
		_BaseMap ("Texture", 2D) = "white" {}
		_BaseColor ("Color", Color) = (1,1,1,1)
		_Saturation ("Saturation", Range(-100, 100)) = 0
		[RangeExtBoth(0.0, 1.0)] _ShadeThreshold ("Shade Threshold", Float) = 0.5
		[Min(1.0)] _ShadeSharpness ("Shade Sharpness", Float) = 20
		_ShadeColor ("Shade Tint (RGB)", Color) = (1,1,1,1)
		[NoScaleOffset] _ShadeMap ("Shade Map (RGB)", 2D) = "grey" {}
		[NoScaleOffset] _MaskMap ("Mask Map (R:metal), (G:shade), (B:spec)", 2D) = "black" {}
		[ToggleUI] _FogEnable ("Fog Enable", Float) = 1
		_Cutoff ("AlphaCutout", Range(0, 1)) = 0.5
		_Surface ("__surface", Float) = 0
		_Blend ("__mode", Float) = 0
		_Cull ("__cull", Float) = 2
		[ToggleUI] _AlphaClip ("__clip", Float) = 0
		[HideInInspector] _BlendOp ("__blendop", Float) = 0
		[HideInInspector] _SrcBlend ("__src", Float) = 1
		[HideInInspector] _DstBlend ("__dst", Float) = 0
		[HideInInspector] _SrcBlendAlpha ("__srcA", Float) = 1
		[HideInInspector] _DstBlendAlpha ("__dstA", Float) = 0
		[HideInInspector] _ZWrite ("__zw", Float) = 1
		[HideInInspector] _AlphaToMask ("__alphaToMask", Float) = 0
		[HideInInspector] _AddPrecomputedVelocity ("_AddPrecomputedVelocity", Float) = 0
		_QueueOffset ("Queue offset", Float) = 0
		[HideInInspector] _MainTex ("BaseMap", 2D) = "white" {}
		[HideInInspector] _Color ("Base Color", Color) = (0.5,0.5,0.5,1)
		[HideInInspector] _SampleGI ("SampleGI", Float) = 0
	}
	
	SubShader { Tags { "RenderType"="Opaque" } Cull [_Cull] ZWrite [_ZWrite] Blend [_SrcBlend] [_DstBlend]
 Pass {
 HLSLPROGRAM
 #pragma target 5.0
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 #include "ParkUnlit0.hlsl"
 #include "ParkUnlitVertex.hlsl"
 ENDHLSL
 } } }
