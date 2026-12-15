Shader "XIXI/Refractian_URP"
{
    Properties
    {
        _node_819 ("Refraction Map (RG 偏移)", 2D) = "black" {}
        _softparticle ("soft-particle", Float) = 0
        [MaterialToggle] _soft ("soft-", Float) = 0
        _RefractionStrength ("Refraction Strength", Range(0, 4)) = 1
        [HideInInspector]_Cutoff ("Alpha cutoff", Range(0,1)) = 0.5
    }

    SubShader
    {
        Tags
        {
            "IgnoreProjector" = "True"
            "Queue" = "Transparent-50"
            "RenderType" = "Transparent"
            "RenderPipeline" = "UniversalPipeline"
        }

        Blend SrcAlpha OneMinusSrcAlpha
        Cull Off
        ZWrite Off

        Pass
        {
            Name "UniversalForward"
            Tags { "LightMode" = "UniversalForward" }

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareOpaqueTexture.hlsl"

            TEXTURE2D(_node_819);      SAMPLER(sampler_node_819);

            CBUFFER_START(UnityPerMaterial)
                float4 _node_819_ST;
                float _softparticle;
                float _soft;
                float _RefractionStrength;
            CBUFFER_END

            struct Attributes
            {
                float4 vertex   : POSITION;
                float2 texcoord : TEXCOORD0;
                half4  color    : COLOR;
            };

            struct Varyings
            {
                float4 pos         : SV_POSITION;
                float2 uv          : TEXCOORD0;
                float4 projPos     : TEXCOORD1;
                half4  vertexColor : COLOR;
            };

            Varyings vert(Attributes v)
            {
                Varyings o = (Varyings)0;
                o.uv = v.texcoord;
                o.vertexColor = v.color;

                VertexPositionInputs posInputs = GetVertexPositionInputs(v.vertex.xyz);
                o.pos = posInputs.positionCS;
                o.projPos = ComputeScreenPos(posInputs.positionCS);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half4 refrTex = SAMPLE_TEXTURE2D(_node_819, sampler_node_819, i.uv * _node_819_ST.xy + _node_819_ST.zw);

                float2 screenUV = i.projPos.xy / max(i.projPos.w, 1e-5);

                float radialFade = 1.0 - saturate(length(i.uv * 2.0 - 1.0));

                // 恢复原公式的偏移，乘以强度
                float2 offset = float2(refrTex.r, refrTex.g) * i.vertexColor.a * radialFade * _RefractionStrength;

                float2 sceneUVs = screenUV + offset;
                half4 sceneColor = SAMPLE_TEXTURE2D(_CameraOpaqueTexture, sampler_CameraOpaqueTexture, sceneUVs);

                // alpha：用偏移图亮度 + 径向衰减 + 顶点色 alpha 控制
                float refrLum = dot(refrTex.rgb, float3(0.333, 0.333, 0.333));
                half alpha = saturate(refrLum * radialFade * i.vertexColor.a * 4.0);

                return half4(sceneColor.rgb, alpha);
            }
            ENDHLSL
        }
    }

    FallBack Off
}