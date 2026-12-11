Shader "XIXI/Add_URP"
{
    Properties
    {
        _Textures ("Textures", 2D) = "white" {}
        [MaterialToggle] _TextureAlpha ("TextureAlpha", Float) = 0
        [HDR] _Color ("Color", Color) = (1, 1, 1, 1)
        [MaterialToggle] _PanUV ("PanUV", Float) = 0
        _USpeed ("U Speed", Float) = 0
        _VSpeed ("V Speed", Float) = 0

        _OpacityTextures ("Mask Textures", 2D) = "white" {}
        [MaterialToggle] _MaskTex ("Mask Tex", Float) = 1
        _Mask_U_Speed ("Mask_U_Speed", Float) = 0
        _Mask_V_Speed ("Mask_V_Speed", Float) = 0

        _Disslove ("Disslove", 2D) = "white" {}
        [MaterialToggle] _DissloveOff ("Disslove Off", Float) = 1
        _DissU_Speed ("DissU_Speed", Float) = 0
        _DissV_Speed ("DissV_Speed", Float) = 0
        _Smooth ("Smooth", Float) = 0
        [MaterialToggle] _DissloveUVorPower ("Disslove UV or Power", Float) = 1
        _DisslovePower ("DisslovePower", Float) = 0

        [MaterialToggle] _SoftParticle ("SoftParticle", Float) = 1
        _SoftPower ("SoftPower", Float) = 1

        [MaterialToggle] _FresnelOp ("Fresnel Op", Float) = 1
        [MaterialToggle] _Fresnel_Oneminus ("Fresnel_Oneminus", Float) = 1
        _FresnelOpPower ("Fresnel Op Power", Float) = 1
        _fn_v ("fn_v", Range(0, 1)) = 0

        _NiuQu ("Distortion", 2D) = "white" {}
        [MaterialToggle] _ONQff ("Distortion OFF", Float) = 0
        [MaterialToggle] _Intorcurve ("Int or curve", Float) = 0
        _NiuQuPower ("NiuQuPower", Float) = 0
        _UspeedNiuqu ("U speed Niuqu", Float) = 0
        _VSpeedNiuqu ("V Speed Niuqu", Float) = 0

        _RamColor ("RamColor", 2D) = "white" {}
        _Rotator ("Rotator", Float) = 0
        [MaterialToggle] _Rotator_off ("Rotator_off", Float) = 0

        _VertexT ("VertexT", 2D) = "white" {}
        [MaterialToggle] _VerTexOffest ("VerTexOffest", Float) = 0
        _VertexPower ("VertexPower", Vector) = (1, 1, 1, 0)
        _VPan_U ("VPan_U", Float) = 0
        _VPan_V ("VPan_V", Float) = 0
        
    }

    SubShader
    {
        Tags
        {
            "RenderPipeline" = "UniversalPipeline"
            // [修改] 队列提升至 3990 (Overlay 最高渲染级别)，确保在所有半透明物体之后渲染
            "Queue" = "Transparent+100" 
            "RenderType" = "Transparent"
            "IgnoreProjector" = "True"
        }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"

        CBUFFER_START(UnityPerMaterial)
            float4 _Textures_ST;
            half4 _Color;
            half _TextureAlpha;
            half _PanUV;
            float _USpeed;
            float _VSpeed;

            float4 _OpacityTextures_ST;
            half _MaskTex;
            float _Mask_U_Speed;
            float _Mask_V_Speed;

            float4 _Disslove_ST;
            half _DissloveOff;
            float _DissU_Speed;
            float _DissV_Speed;
            float _Smooth;
            half _DissloveUVorPower;
            float _DisslovePower;

            half _SoftParticle;
            float _SoftPower;

            half _FresnelOp;
            half _Fresnel_Oneminus;
            float _FresnelOpPower;
            half _fn_v;

            float4 _NiuQu_ST;
            half _NQOff;
            half _Intorcurve;
            float _NiuQuPower;
            float _UspeedNiuqu;
            float _VSpeedNiuqu;

            float4 _RamColor_ST;
            float _Rotator;
            half _Rotator_off;

            float4 _VertexT_ST;
            half _VerTexOffest;
            float4 _VertexPower;
            float _VPan_U;
            float _VPan_V;
            
        CBUFFER_END

        TEXTURE2D(_Textures);        SAMPLER(sampler_Textures);
        TEXTURE2D(_OpacityTextures); SAMPLER(sampler_OpacityTextures);
        TEXTURE2D(_Disslove);        SAMPLER(sampler_Disslove);
        TEXTURE2D(_NiuQu);           SAMPLER(sampler_NiuQu);
        TEXTURE2D(_RamColor);        SAMPLER(sampler_RamColor);
        TEXTURE2D(_VertexT);         SAMPLER(sampler_VertexT);

        // 顶点动画计算
        float3 ApplyVertexOffset(float3 posOS, float3 normalOS, float2 uv0, float4 uv1)
        {
            float t = _Time.y;
            float2 panUV = float2(uv0.x + _VPan_U * t, uv0.y + _VPan_V * t);
            float2 sampleUV = TRANSFORM_TEX(panUV, _VertexT);
            float3 texSample = SAMPLE_TEXTURE2D_LOD(_VertexT, sampler_VertexT, sampleUV, 0).rgb;
            float3 offset = texSample * _VertexPower.xyz * normalOS * uv1.y;
            return posOS + lerp(float3(0, 0, 0), offset, _VerTexOffest);
        }
        ENDHLSL

        Pass
        {
            Name "UniversalForward"
            Tags { "LightMode" = "UniversalForward" }

            Blend One One
            Cull Off
            ZWrite Off
            

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS   : NORMAL;
                float2 texcoord0  : TEXCOORD0;
                float4 texcoord1  : TEXCOORD1;
                half4 color       : COLOR;
            };

            struct Varyings
            {
                float4 positionHCS : SV_POSITION;
                float2 uv0         : TEXCOORD0;
                float4 uv1         : TEXCOORD1;
                float3 positionWS  : TEXCOORD2;
                float3 normalWS    : TEXCOORD3;
                float4 screenPos   : TEXCOORD4;
                half4 color        : COLOR;
            };

            Varyings vert(Attributes IN)
            {
                Varyings OUT = (Varyings)0;

                float3 displacedOS = ApplyVertexOffset(IN.positionOS.xyz, IN.normalOS, IN.texcoord0, IN.texcoord1);
                VertexPositionInputs posInputs = GetVertexPositionInputs(displacedOS);
                VertexNormalInputs normInputs = GetVertexNormalInputs(IN.normalOS);

                OUT.positionHCS = posInputs.positionCS;
                OUT.positionWS = posInputs.positionWS;
                OUT.normalWS = normInputs.normalWS;
                OUT.uv0 = IN.texcoord0;
                OUT.uv1 = IN.texcoord1;
                OUT.color = IN.color;
                OUT.screenPos = ComputeScreenPos(posInputs.positionCS);
                return OUT;
            }

            half4 frag(Varyings IN, half facing : VFACE) : SV_Target
            {
                float t = _Time.y;
                half faceSign = (facing >= 0.0) ? 1.0 : -1.0;
                float3 normalWS = normalize(IN.normalWS) * faceSign;
                float3 viewDirWS = normalize(GetWorldSpaceViewDir(IN.positionWS));

                // 1. RamColor 采样
                half3 ramColor = SAMPLE_TEXTURE2D(_RamColor, sampler_RamColor, TRANSFORM_TEX(IN.uv0, _RamColor)).rgb;

                // 2. 主贴图 UV 流动、扭曲与旋转
                float2 niuquUV = float2(IN.uv0.x + _UspeedNiuqu * t, IN.uv0.y + _VSpeedNiuqu * t);
                half niuquR = SAMPLE_TEXTURE2D(_NiuQu, sampler_NiuQu, TRANSFORM_TEX(niuquUV, _NiuQu)).r;

                float2 panScrollUV = float2(IN.uv0.x + _USpeed * t, IN.uv0.y + _VSpeed * t);
                float2 panCustomUV = IN.uv0 + IN.uv1.zw;
                float2 baseMainUV = lerp(panScrollUV, panCustomUV, _PanUV);

                float niuquStrength = lerp(_NiuQuPower, IN.uv1.y, _Intorcurve);
                float2 mainUVWithDistort = baseMainUV + lerp(float2(0, 0), niuquStrength * niuquR, _NQOff);

                float rad = radians(_Rotator);
                float s = sin(rad);
                float c = cos(rad);
                float2 centered = mainUVWithDistort - 0.5;
                float2 finalMainUV = float2(centered.x * c - centered.y * s, centered.x * s + centered.y * c) + 0.5;
                
                finalMainUV = lerp(mainUVWithDistort, finalMainUV, _Rotator_off);

                half4 mainTex = SAMPLE_TEXTURE2D(_Textures, sampler_Textures, TRANSFORM_TEX(finalMainUV, _Textures));
                half mainAlpha = lerp(mainTex.r, mainTex.a, _TextureAlpha);

                // 3. 遮罩贴图
                float2 maskScrollUV = float2(IN.uv0.x + _Mask_U_Speed * t, IN.uv0.y + _Mask_V_Speed * t);
                half maskR = SAMPLE_TEXTURE2D(_OpacityTextures, sampler_OpacityTextures, TRANSFORM_TEX(maskScrollUV, _OpacityTextures)).r;
                half maskFactor = lerp(1.0h, maskR, _MaskTex);

                // 4. 软粒子 (纯净计算版)
                float2 screenUV = IN.screenPos.xy / max(IN.screenPos.w, 1e-6);
                float sceneEyeDepth = LinearEyeDepth(SampleSceneDepth(screenUV), _ZBufferParams);

                #if defined(UNITY_REVERSED_Z)
                    float fragEyeDepth = LinearEyeDepth(IN.positionHCS.z, _ZBufferParams);
                #else
                    float fragEyeDepth = LinearEyeDepth(IN.positionHCS.z * 0.5 + 0.5, _ZBufferParams);
                #endif

                float safeSoftPower = max(_SoftPower, 1e-4);
                half softFactor = saturate((sceneEyeDepth - fragEyeDepth) / safeSoftPower);

                softFactor = lerp(1.0h, softFactor, _SoftParticle);

                // 5. 菲涅尔
                float ndotv = saturate(dot(normalWS, viewDirWS));
                float fresnel = pow(1.0 - ndotv, _FresnelOpPower);
                half fresnelDir = lerp(fresnel, 1.0 - fresnel, _Fresnel_Oneminus); 
                half fresnelFactor = lerp(1.0h, fresnelDir * _fn_v, _FresnelOp);

                // 6. 溶解
                float2 dissScrollUV = float2(IN.uv0.x + _DissU_Speed * t, IN.uv0.y + _DissV_Speed * t);
                half dissR = SAMPLE_TEXTURE2D(_Disslove, sampler_Disslove, TRANSFORM_TEX(dissScrollUV, _Disslove)).r;
                
                //float dissThreshold = lerp(1.0 - IN.uv1.x, _DisslovePower, _DissloveUVorPower);
                //half dissFactor = lerp(1.0h, smoothstep(dissThreshold, dissThreshold + _Smooth, dissR), _DissloveOff);

                // 直接使用 Custom1.X，彻底抛弃 Disslove UV or Power 开关
                float dissThreshold = 1.0 - IN.uv1.x; 
                // 强制使用 0.1 的平滑度，彻底抛弃 Disslove Off 开关
                half dissFactor = smoothstep(dissThreshold, dissThreshold + 0.1, dissR); 

                // 7. 最终合成 (Additive: Blend One One)
                half3 baseTerm = _Color.rgb * mainTex.rgb * mainAlpha * maskFactor * IN.color.rgb * IN.color.a;
                half3 finalRGB = ramColor * baseTerm * softFactor * fresnelFactor * dissFactor;

                //return half4(finalRGB, 1.0h);
                return half4(finalRGB, 1.0h);
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode" = "ShadowCaster" }

            ZWrite On
            ZTest LEqual
            ColorMask 0
            Cull Off

            HLSLPROGRAM
            #pragma vertex ShadowVert
            #pragma fragment ShadowFrag
            #pragma target 3.0

            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/CommonMaterial.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"

            struct ShadowAttributes
            {
                float4 positionOS : POSITION;
                float3 normalOS   : NORMAL;
                float2 texcoord0  : TEXCOORD0;
                float4 texcoord1  : TEXCOORD1;
            };

            struct ShadowVaryings
            {
                float4 positionCS : SV_POSITION;
            };

            float3 _LightDirection;

            ShadowVaryings ShadowVert(ShadowAttributes IN)
            {
                ShadowVaryings OUT;
                float3 displacedOS = ApplyVertexOffset(IN.positionOS.xyz, IN.normalOS, IN.texcoord0, IN.texcoord1);
                float3 positionWS = TransformObjectToWorld(displacedOS);
                float3 normalWS = TransformObjectToWorldNormal(IN.normalOS);

                #if _CASTING_PUNCTUAL_LIGHT_SHADOW
                    float3 lightDirectionWS = normalize(_LightPosition.xyz - positionWS);
                #else
                    float3 lightDirectionWS = _LightDirection;
                #endif

                OUT.positionCS = TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS));
                #if UNITY_REVERSED_Z
                    OUT.positionCS.z = min(OUT.positionCS.z, UNITY_NEAR_CLIP_VALUE);
                #else
                    OUT.positionCS.z = max(OUT.positionCS.z, UNITY_NEAR_CLIP_VALUE);
                #endif
                return OUT;
            }

            half4 ShadowFrag(ShadowVaryings IN) : SV_Target
            {
                return 0;
            }
            ENDHLSL
        }
    }
    FallBack "Diffuse"
    //CustomEditor "ShaderForgeMaterialInspector"
}