Shader "XIXI/Alpha_URP"
{
    Properties
    {
        _Textures ("Textures", 2D) = "white" {}
        [HDR] _Color ("Color", Color) = (0.5, 0.5, 0.5, 1)
        [MaterialToggle] _TextureAlpha ("TextureAlpha", Float) = 0
        [MaterialToggle] _SoftParticle ("SoftParticle", Float) = 1
        _USpeed ("U Speed", Float) = 0
        _VSpeed ("V Speed", Float) = 0
        [MaterialToggle] _MaskTex ("Mask Tex", Float) = 0
        _OpacityTextures ("Opacity Textures", 2D) = "white" {}
        _FresnelPower ("Fresnel Power", Float) = 0
        [MaterialToggle] _FresnelOp ("Fresnel Op", Float) = 1
        _DissolveTex ("Dissolve Tex", 2D) = "white" {}
        [MaterialToggle] _Dissolve ("Dissolve", Float) = 1
        _UVDis ("UV Dis", 2D) = "white" {}
        _UVDisPower ("UV Dis Power", Float) = 0
        [MaterialToggle] _PanUV ("PanUV", Float) = 0
        _MaskUspeed ("MaskU speed", Float) = 0
        _MaskVspped ("MaskV spped", Float) = 0
        _ ("旋转角度", Float) = 0
        _UVDiss_USpeed ("UVDiss_USpeed", Float) = 0
        _UVDiss_V_Speed ("UVDiss_V_Speed", Float) = 0
        _VertexOffset ("VertexOffset", 2D) = "white" {}
        _VertexPower ("VertexPower", Float) = 0
        [MaterialToggle] _dissloveorPower ("disslove or Power", Float) = 1
        _DisslovePower ("Disslove Power", Float) = 0
        _Smooth ("Smooth", Float) = 0
        [HideInInspector] _Cutoff ("Alpha cutoff", Range(0, 1)) = 0.5
    }

    SubShader
    {
        Tags
        {
            "RenderPipeline" = "UniversalPipeline"
            "Queue" = "Transparent"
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
            half _SoftParticle;
            float _USpeed;
            float _VSpeed;
            half _MaskTex;
            float4 _OpacityTextures_ST;
            float _FresnelPower;
            half _FresnelOp;
            float4 _DissolveTex_ST;
            half _Dissolve;
            float4 _UVDis_ST;
            float _UVDisPower;
            half _PanUV;
            float _MaskUspeed;
            float _MaskVspped;
            float _;
            float _UVDiss_USpeed;
            float _UVDiss_V_Speed;
            float4 _VertexOffset_ST;
            float _VertexPower;
            half _dissloveorPower;
            float _DisslovePower;
            float _Smooth;
            half _Cutoff;
        CBUFFER_END

        TEXTURE2D(_Textures);        SAMPLER(sampler_Textures);
        TEXTURE2D(_OpacityTextures); SAMPLER(sampler_OpacityTextures);
        TEXTURE2D(_DissolveTex);     SAMPLER(sampler_DissolveTex);
        TEXTURE2D(_UVDis);           SAMPLER(sampler_UVDis);
        TEXTURE2D(_VertexOffset);    SAMPLER(sampler_VertexOffset);

        float2 RotateUVCenter(float2 uv, float angleDeg)
        {
            float rad = radians(angleDeg);
            float s = sin(rad);
            float c = cos(rad);
            float2 pivot = float2(0.5, 0.5);
            float2 centered = uv - pivot;
            return float2(centered.x * c - centered.y * s, centered.x * s + centered.y * c) + pivot;
        }

        float3 ApplyVertexOffset(float3 posOS, float2 uv0)
        {
            float2 sampleUV = TRANSFORM_TEX(uv0, _VertexOffset);
            float3 texSample = SAMPLE_TEXTURE2D_LOD(_VertexOffset, sampler_VertexOffset, sampleUV, 0).rgb;
            return posOS + texSample * _VertexPower;
        }
        ENDHLSL

        Pass
        {
            Name "UniversalForward"
            Tags { "LightMode" = "UniversalForward" }

            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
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
                float fogCoord     : TEXCOORD5;
            };

            Varyings vert(Attributes IN)
            {
                Varyings OUT = (Varyings)0;

                float3 displacedOS = ApplyVertexOffset(IN.positionOS.xyz, IN.texcoord0);
                VertexPositionInputs posInputs = GetVertexPositionInputs(displacedOS);
                VertexNormalInputs normInputs = GetVertexNormalInputs(IN.normalOS);

                OUT.positionHCS = posInputs.positionCS;
                OUT.positionWS = posInputs.positionWS;
                OUT.normalWS = normInputs.normalWS;
                OUT.uv0 = IN.texcoord0;
                OUT.uv1 = IN.texcoord1;
                OUT.color = IN.color;
                OUT.screenPos = ComputeScreenPos(posInputs.positionCS);
                OUT.fogCoord = ComputeFogFactor(posInputs.positionCS.z);
                return OUT;
            }

            half4 frag(Varyings IN) : SV_Target
            {
                float t = _Time.y;
                float3 normalWS = normalize(IN.normalWS);
                float3 viewDirWS = normalize(GetWorldSpaceViewDir(IN.positionWS));

                // 1. UV 流动、UV 扭曲与旋转
                float2 uvDisScroll = float2(IN.uv0.x + _UVDiss_USpeed * t, IN.uv0.y + _UVDiss_V_Speed * t);
                half uvDisR = SAMPLE_TEXTURE2D(_UVDis, sampler_UVDis, TRANSFORM_TEX(uvDisScroll, _UVDis)).r;

                float2 panScrollUV = float2(IN.uv0.x + _USpeed * t, IN.uv0.y + _VSpeed * t);
                float2 panCustomUV = IN.uv0 + IN.uv1.zw;
                float2 baseUV = lerp(panScrollUV, panCustomUV, _PanUV) + (_UVDisPower * uvDisR);
                float2 finalMainUV = RotateUVCenter(baseUV, _);

                half4 mainTex = SAMPLE_TEXTURE2D(_Textures, sampler_Textures, TRANSFORM_TEX(finalMainUV, _Textures));
                half3 finalRGB = _Color.rgb * mainTex.rgb * IN.color.rgb;

                // 2. 遮罩贴图
                half texAlphaChannel = lerp(mainTex.r, mainTex.a, _TextureAlpha);
                float2 maskScrollUV = float2(IN.uv0.x + _MaskUspeed * t, IN.uv0.y + _MaskVspped * t);
                half maskR = SAMPLE_TEXTURE2D(_OpacityTextures, sampler_OpacityTextures, TRANSFORM_TEX(maskScrollUV, _OpacityTextures)).r;
                half maskAlpha = lerp(texAlphaChannel, texAlphaChannel * maskR, _MaskTex);

                // 3. 软粒子（需在 URP Renderer 勾选 Depth Texture）
                float2 screenUV = IN.screenPos.xy / max(IN.screenPos.w, 1e-6);
                float rawDepth = SampleSceneDepth(screenUV);
                float sceneEyeDepth = LinearEyeDepth(rawDepth, _ZBufferParams);
                #if defined(UNITY_REVERSED_Z)
                    float fragEyeDepth = LinearEyeDepth(IN.positionHCS.z, _ZBufferParams);
                #else
                    float fragEyeDepth = LinearEyeDepth(IN.positionHCS.z * 0.5 + 0.5, _ZBufferParams);
                #endif
                half softFactor = lerp(1.0h, saturate(sceneEyeDepth - fragEyeDepth), _SoftParticle);

                // 4. 菲涅尔
                float ndotv = saturate(dot(normalWS, viewDirWS));
                float fresnel = pow(1.0 - ndotv, _FresnelPower);
                half fresnelFactor = lerp(1.0h, 1.0 - fresnel, _FresnelOp);

                // 5. 溶解
                float dissThreshold = lerp(1.0 - IN.uv1.x, _DisslovePower, _dissloveorPower);
                half dissTexR = SAMPLE_TEXTURE2D(_DissolveTex, sampler_DissolveTex, TRANSFORM_TEX(IN.uv0, _DissolveTex)).r;
                half dissFactor = lerp(1.0h, smoothstep(dissThreshold, dissThreshold + _Smooth, dissTexR), _Dissolve);

                // 6. 最终 Alpha 与雾效
                half finalAlpha = _Color.a * (maskAlpha * IN.color.a * softFactor * fresnelFactor * dissFactor);
                half4 col = half4(finalRGB, finalAlpha);
                col.rgb = MixFog(col.rgb, IN.fogCoord);
                return col;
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
            Cull Back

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
            };

            struct ShadowVaryings
            {
                float4 positionCS : SV_POSITION;
            };

            float3 _LightDirection;

            ShadowVaryings ShadowVert(ShadowAttributes IN)
            {
                ShadowVaryings OUT;
                float3 displacedOS = ApplyVertexOffset(IN.positionOS.xyz, IN.texcoord0);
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
}