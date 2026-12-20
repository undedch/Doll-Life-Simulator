Shader "DollLife/Reconstructed Park ToonLitSplat" {
Properties {
 _RecoveredNightMix("Night mix",Range(0,1))=0
 _NightBaseMap("Night BaseMap",2D)="white"{}
 _NightMaskMap("Night MaskMap",2D)="black"{}
 _NightShadeMap("Night ShadeMap",2D)="gray"{}
 _NightBumpMap("Night BumpMap",2D)="bump"{}
 _NightEmissionMap("Night EmissionMap",2D)="white"{}
 _NightSplatMap0("Night SplatMap0",2D)="white"{}
 _NightSplatMap1("Night SplatMap1",2D)="white"{}
 _NightSplatMap2("Night SplatMap2",2D)="white"{}
 _NightSplatMap3("Night SplatMap3",2D)="white"{}

		[SelectionGrid(4, off)] _VirtualLightIndex ("Use Virtual Dir.Light", Float) = 0
		[Space] [Toggle()] _ToggleIgnoreLightColor ("Ignore Dir.Light Color", Float) = 0
		_WorkflowMode ("WorkflowMode", Float) = 1
		_ControlMap ("Control (RGBA)", 2D) = "red" {}
		[VecSymRange(3, 5.0)] _SpecDirAdj ("Spec Dir. Adjust", Vector) = (0,0,0,1)
		_SplatMap0 ("Splat Texture 0", 2D) = "white" {}
		_SplatColor0 ("Color", Color) = (1,1,1,1)
		_Saturation0 ("Saturation", Range(-100, 100)) = 0
		[NoScaleOffset] _BumpMap0 ("Normal Map", 2D) = "bump" {}
		_BumpScale0 ("Scale", Float) = 1
		_Smoothness0 ("Smoothness", Range(0, 1)) = 0.5
		_Metallic0 ("Metallic", Range(0, 1)) = 0
		_MetallicGlossMap0 ("Metallic", 2D) = "white" {}
		_SpecColor0 ("Specular", Color) = (0.2,0.2,0.2,1)
		_SpecGlossMap0 ("Specular", 2D) = "white" {}
		[HDR] _EmissionColor0 ("Color", Color) = (0,0,0,1)
		_EmissionMap0 ("Emission", 2D) = "white" {}
		_SplatMap1 ("Splat Texture 1", 2D) = "white" {}
		_SplatColor1 ("Color", Color) = (1,1,1,1)
		_Saturation1 ("Saturation", Range(-100, 100)) = 0
		[NoScaleOffset] _BumpMap1 ("Normal Map", 2D) = "bump" {}
		_BumpScale1 ("Scale", Float) = 1
		_Smoothness1 ("Smoothness", Range(0, 1)) = 0.5
		_Metallic1 ("Metallic", Range(0, 1)) = 0
		_MetallicGlossMap1 ("Metallic", 2D) = "white" {}
		_SpecColor1 ("Specular", Color) = (0.2,0.2,0.2,1)
		_SpecGlossMap1 ("Specular", 2D) = "white" {}
		[HDR] _EmissionColor1 ("Color", Color) = (0,0,0,1)
		_EmissionMap1 ("Emission", 2D) = "white" {}
		_SplatMap2 ("Splat Texture 2", 2D) = "white" {}
		_SplatColor2 ("Color", Color) = (1,1,1,1)
		_Saturation2 ("Saturation", Range(-100, 100)) = 0
		[NoScaleOffset] _BumpMap2 ("Normal Map", 2D) = "bump" {}
		_BumpScale2 ("Scale", Float) = 1
		_Smoothness2 ("Smoothness", Range(0, 1)) = 0.5
		_Metallic2 ("Metallic", Range(0, 1)) = 0
		_MetallicGlossMap2 ("Metallic", 2D) = "white" {}
		_SpecColor2 ("Specular", Color) = (0.2,0.2,0.2,1)
		_SpecGlossMap2 ("Specular", 2D) = "white" {}
		[HDR] _EmissionColor2 ("Color", Color) = (0,0,0,1)
		_EmissionMap2 ("Emission", 2D) = "white" {}
		_SplatMap3 ("Splat Texture 3", 2D) = "white" {}
		_SplatColor3 ("Color", Color) = (1,1,1,1)
		_Saturation3 ("Saturation", Range(-100, 100)) = 0
		[NoScaleOffset] _BumpMap3 ("Normal Map", 2D) = "bump" {}
		_BumpScale3 ("Scale", Float) = 1
		_Smoothness3 ("Smoothness", Range(0, 1)) = 0.5
		_Metallic3 ("Metallic", Range(0, 1)) = 0
		_MetallicGlossMap3 ("Metallic", 2D) = "white" {}
		_SpecColor3 ("Specular", Color) = (0.2,0.2,0.2,1)
		_SpecGlossMap3 ("Specular", 2D) = "white" {}
		[HDR] _EmissionColor3 ("Color", Color) = (0,0,0,1)
		_EmissionMap3 ("Emission", 2D) = "white" {}
		[ToggleUI] _CustomShadow ("Custome Shadow", Float) = 0
		_CustomShadowColor ("Custom Shadow Color (RGB))", Color) = (0,0,0,1)
		[ToggleUI] _FogEnable ("Fog Enable", Float) = 1
		_SmoothnessTextureChannel ("Smoothness texture channel", Float) = 0
		[ToggleOff] _SpecularHighlights ("Specular Highlights", Float) = 1
		[ToggleOff] _EnvironmentReflections ("Environment Reflections", Float) = 1
		[HideInInspector] _Surface ("__surface", Float) = 0
		[HideInInspector] _Blend ("__blend", Float) = 0
		[HideInInspector] _Cull ("__cull", Float) = 2
		[ToggleUI] [HideInInspector] _AlphaClip ("__clip", Float) = 0
		[HideInInspector] _SrcBlend ("__src", Float) = 1
		[HideInInspector] _DstBlend ("__dst", Float) = 0
		[HideInInspector] _SrcBlendAlpha ("__srcA", Float) = 1
		[HideInInspector] _DstBlendAlpha ("__dstA", Float) = 0
		[HideInInspector] _ZWrite ("__zw", Float) = 1
		[HideInInspector] _BlendModePreserveSpecular ("_BlendModePreserveSpecular", Float) = 1
		[HideInInspector] _AlphaToMask ("__alphaToMask", Float) = 0
		[HideInInspector] _AddPrecomputedVelocity ("_AddPrecomputedVelocity", Float) = 0
		[ToggleUI] _ReceiveShadows ("Receive Shadows", Float) = 1
		_QueueOffset ("Queue offset", Float) = 0
	}
	
	SubShader { Tags { "RenderType"="Opaque" } Cull [_Cull] ZWrite [_ZWrite] Blend [_SrcBlend] [_DstBlend]
 Pass {
 HLSLPROGRAM
 #pragma target 5.0
 #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 #include "ParkSplat0.hlsl"
 #include "ParkSplatVertex.hlsl"
 ENDHLSL
 } } }
