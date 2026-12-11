Shader "VFX/AruiShader1.0"
{
    Properties
    {
        _MainTex ("主帖图 / 黑白形体", 2D) = "white" {}
        _SubTex ("副帖图 / 黑白细节", 2D) = "gray" {}
        _MaskTex ("遮罩贴图 / 黑白遮罩", 2D) = "white" {}
        _AuxMaskTex ("辅助遮罩贴图", 2D) = "white" {}
        _RampTex ("Ramp渐变贴图", 2D) = "white" {}
        _EdgeRampTex ("边缘Ramp贴图", 2D) = "white" {}
        _FresnelRampTex ("菲尼尔Ramp贴图", 2D) = "white" {}
        _DistortTex ("扭曲黑白图", 2D) = "gray" {}
        _ParallaxTex ("视差黑白/法线图", 2D) = "gray" {}
        _FlowMapTex ("FlowMap流向图 RG", 2D) = "gray" {}
        _VertexTex ("顶点偏移黑白贴图", 2D) = "gray" {}
        _DissolveTex ("溶解噪波 / 黑白图", 2D) = "white" {}

        [HideInInspector]_SrcBlend ("SrcBlend", Float) = 5
        [HideInInspector]_DstBlend ("DstBlend", Float) = 10
        [HideInInspector]_ZWrite ("ZWrite", Float) = 0
        [HideInInspector]_CullMode ("Cull", Float) = 0
        _RenderQueueValue ("Render Queue", Range(2500,5000)) = 3000
        [HideInInspector]_ZTestMode ("ZTest 深度测试", Float) = 4
        [Toggle]_ZTestToggle ("启用ZTest深度测试", Float) = 1

        _BlendMode ("混合模式", Float) = 0
        _OutputMode ("输出模式", Float) = 0
        _DebugMode ("调试显示模式", Float) = 0
        _MaterialType ("材质类型", Float) = 0
        _PerformanceMode ("性能标准", Float) = 0
        _RandomMode ("随机范围", Float) = 0
        _PanelMode ("面板模式", Float) = 1

        [Toggle]_DoubleSided ("双面显示", Float) = 1
        [Toggle]_ZWriteToggle ("写入深度", Float) = 0
        [Toggle]_UseStencil ("启用模板测试", Float) = 0
        _StencilRef ("模板Ref", Range(0,255)) = 0
        _StencilComp ("模板比较", Float) = 8
        _StencilPass ("模板通过操作", Float) = 0
        _StencilFail ("模板失败操作", Float) = 0
        _StencilZFail ("模板深度失败操作", Float) = 0
        _StencilReadMask ("模板读取Mask", Range(0,255)) = 255
        _StencilWriteMask ("模板写入Mask", Range(0,255)) = 255

        [Toggle]_UseMainLayer ("启用主帖图层", Float) = 1
        [Toggle]_UseSubLayer ("启用副帖图层", Float) = 0
        [Toggle]_UseMaskLayer ("启用遮罩层", Float) = 0
        [Toggle]_UseAuxMaskLayer ("启用辅助遮罩", Float) = 0
        [Toggle]_UseRampModule ("启用Ramp渐变", Float) = 0
        [Toggle]_UseAlphaModule ("启用Alpha/模式", Float) = 1
        [Toggle]_UseUVModule ("启用UV变形", Float) = 0
        [Toggle]_UseDissolveModule ("启用溶解", Float) = 0
        [Toggle]_UseDirectionDissolve ("启用方向溶解", Float) = 0
        [Toggle]_UseLayerDissolve ("启用三层溶解", Float) = 0
        [Toggle]_UseEdgeModule ("启用边缘亮边", Float) = 0
        [Toggle]_UseFresnelModule ("启用菲尼尔", Float) = 0
        [Toggle]_UseDistortModule ("启用扭曲/热浪", Float) = 0
        [Toggle]_UseFlowMap ("启用FlowMap", Float) = 0
        [Toggle]_UseVertexModule ("启用顶点动画", Float) = 0
        [Toggle]_UseSoftParticles ("启用软粒子", Float) = 0
        [Toggle]_UseCameraDistanceFade ("启用摄像机距离淡出", Float) = 0
        _CameraNearFadeStart ("近距离淡出开始", Range(0,100)) = 0
        _CameraNearFadeEnd ("近距离淡出结束", Range(0,100)) = 0
        _CameraFarFadeStart ("远距离淡出开始", Range(0,500)) = 100
        _CameraFarFadeEnd ("远距离淡出结束", Range(0,500)) = 120
        [Toggle]_UseDepthIntersectionFade ("启用深度交界软化", Float) = 0
        _DepthIntersectionDistance ("深度交界软化距离", Range(0.001,10)) = 1

        [Toggle]_UseCDMainOffset ("Custom1 XY控制主帖图Offset", Float) = 0
        [Toggle]_UseCDMaskOffset ("Custom2 XY控制遮罩Offset", Float) = 0
        [Toggle]_UseCDDissolve ("Custom2 Z控制溶解进度", Float) = 0
        [Toggle]_UseCDTrailDissolve ("Custom2 Z同时控制Trails拖尾", Float) = 0
        [Toggle]_UseCDDistort ("Custom1 Z控制扭曲强度", Float) = 0
        [HideInInspector]_UseCDFresnel ("Custom1 W控制菲尼尔强度", Float) = 0
        [Toggle]_UseCDDissolveOffset ("Custom1 W控制溶解Offset", Float) = 0
        _CDDissolveOffsetAxis ("Custom1W控制轴", Float) = 0
        [Toggle]_UseCDVertex ("Custom2 W控制顶点偏移强度", Float) = 0

        [Toggle]_MainUseFlow ("主帖图自流动", Float) = 0
        _MainFlowX ("主帖图流动方向X", Range(-5,5)) = 0
        _MainFlowY ("主帖图流动方向Y", Range(-5,5)) = 0
        _MainFlowSpeed ("主帖图流动倍数", Range(0,10)) = 1
        _MainWrapModeX ("主贴图Wrap X轴", Float) = 0
        _MainWrapModeY ("主贴图Wrap Y轴", Float) = 0
        [Toggle]_MainUsePolar ("主贴图极坐标", Float) = 0
        [Toggle]_MainUseRotate ("主帖图自旋转", Float) = 0
        _MainRotateAngle ("主帖图旋转角度", Range(-360,360)) = 0
        _MainRotateSpeed ("主帖图旋转速度", Range(-720,720)) = 0
        _MainUVCenterX ("主帖图UV中心X", Range(0,1)) = 0.5
        _MainUVCenterY ("主帖图UV中心Y", Range(0,1)) = 0.5
        _MainContrast ("主帖图对比度", Range(0.1,8)) = 1
        _MainPower ("主帖图明暗强度", Range(0.1,8)) = 1
        _MainShapeSource ("主帖图形体来源", Float) = 2
        _MainColorMix ("主帖图颜色混合", Range(0,1)) = 0
        [Toggle]_MainUseFlipbook ("主贴图Flipbook序列图", Float) = 0
        _MainFlipbookColumns ("Flipbook横向帧数", Range(1,16)) = 4
        _MainFlipbookRows ("Flipbook纵向帧数", Range(1,16)) = 4
        _MainFlipbookSpeed ("Flipbook播放速度", Range(-60,60)) = 12
        _MainFlipbookFrame ("Flipbook当前帧", Range(0,255)) = 0
        [Toggle]_MainFlipbookLoop ("Flipbook循环", Float) = 1
        [Toggle]_MainUseHueSplit ("主贴图色相分离", Float) = 0
        _MainHueSplitAmount ("主贴图分离强度", Range(0,0.1)) = 0
        _MainHueSplitAngle ("主贴图分离角度", Range(-360,360)) = 0
        _MainHueSplitSpeed ("主贴图分离旋转速度", Range(-720,720)) = 0

        [Toggle]_SubUseFlow ("副帖图自流动", Float) = 0
        _SubFlowX ("副帖图流动方向X", Range(-5,5)) = 0
        _SubFlowY ("副帖图流动方向Y", Range(-5,5)) = 0
        _SubFlowSpeed ("副帖图流动倍数", Range(0,10)) = 1
        _SubWrapModeX ("副贴图Wrap X轴", Float) = 0
        _SubWrapModeY ("副贴图Wrap Y轴", Float) = 0
        [Toggle]_SubUsePolar ("副贴图极坐标", Float) = 0
        [Toggle]_SubUseRotate ("副帖图自旋转", Float) = 0
        _SubRotateAngle ("副贴图旋转角度", Range(-360,360)) = 0
        _SubRotateSpeed ("副帖图旋转速度", Range(-720,720)) = 0
        _SubUVCenterX ("副贴图UV中心X", Range(0,1)) = 0.5
        _SubUVCenterY ("副贴图UV中心Y", Range(0,1)) = 0.5
        _SubBlendMode ("副帖图混合模式", Float) = 0
        _SubContrast ("副帖图对比度", Range(0.1,8)) = 1
        _SubPower ("副帖图明暗强度", Range(0.1,8)) = 1
        _SubStrength ("副帖图强度", Range(0,3)) = 1
        [Toggle]_SubRemoveBlack ("副帖图去黑底", Float) = 0
        [HDR]_SubColor ("副帖图颜色 HDR", Color) = (1,1,1,1)
        _SubColorStrength ("副帖图颜色强度", Range(0,5)) = 0
        _SubColorIntensity ("副帖图HDR增强", Range(0,10)) = 0
        [Toggle]_SubUseHueSplit ("副贴图色相分离", Float) = 0
        _SubHueSplitAmount ("副贴图分离强度", Range(0,0.1)) = 0
        _SubHueSplitAngle ("副贴图分离角度", Range(-360,360)) = 0
        _SubHueSplitSpeed ("副贴图分离旋转速度", Range(-720,720)) = 0

        [Toggle]_MaskUseFlow ("遮罩自流动", Float) = 0
        _MaskFlowX ("遮罩流动方向X", Range(-5,5)) = 0
        _MaskFlowY ("遮罩流动方向Y", Range(-5,5)) = 0
        _MaskFlowSpeed ("遮罩流动倍数", Range(0,10)) = 1
        _MaskWrapModeX ("遮罩Wrap X轴", Float) = 0
        _MaskWrapModeY ("遮罩Wrap Y轴", Float) = 0
        [Toggle]_MaskUsePolar ("遮罩极坐标", Float) = 0
        [Toggle]_MaskUseRotate ("遮罩自旋转", Float) = 0
        _MaskRotateAngle ("遮罩旋转角度", Range(-360,360)) = 0
        _MaskRotateSpeed ("遮罩旋转速度", Range(-720,720)) = 0
        _MaskUVCenterX ("遮罩UV中心X", Range(0,1)) = 0.5
        _MaskUVCenterY ("遮罩UV中心Y", Range(0,1)) = 0.5
        [Toggle]_MaskInvert ("遮罩反转", Float) = 0
        _MaskContrast ("遮罩对比度", Range(0.1,8)) = 1
        _MaskPower ("遮罩明暗强度", Range(0.1,8)) = 1
        _MaskAffectAlpha ("遮罩影响Alpha", Range(0,1)) = 1
        _MaskAffectColor ("遮罩影响颜色", Range(0,1)) = 0
        _MaskAffectDissolve ("遮罩影响溶解", Range(0,1)) = 0
        _MaskAffectDistort ("遮罩影响扭曲", Range(0,1)) = 0
        _MaskAffectFresnel ("遮罩影响菲尼尔", Range(0,1)) = 0

        _AuxMaskWrapModeX ("辅助遮罩Wrap X轴", Float) = 0
        _AuxMaskWrapModeY ("辅助遮罩Wrap Y轴", Float) = 0
        [Toggle]_AuxMaskUsePolar ("辅助遮罩极坐标", Float) = 0
        [Toggle]_AuxMaskUseRotate ("辅助遮罩自旋转", Float) = 0
        _AuxMaskRotateAngle ("辅助遮罩旋转角度", Range(-360,360)) = 0
        _AuxMaskRotateSpeed ("辅助遮罩旋转速度", Range(-720,720)) = 0
        _AuxMaskUVCenterX ("辅助遮罩UV中心X", Range(0,1)) = 0.5
        _AuxMaskUVCenterY ("辅助遮罩UV中心Y", Range(0,1)) = 0.5
        [Toggle]_AuxMaskUseFlow ("辅助遮罩自流动", Float) = 0
        _AuxMaskFlowX ("辅助遮罩流动方向X", Range(-5,5)) = 0
        _AuxMaskFlowY ("辅助遮罩流动方向Y", Range(-5,5)) = 0
        _AuxMaskFlowSpeed ("辅助遮罩流动倍数", Range(0,10)) = 1
        _AuxMaskChannel ("辅助遮罩通道", Float) = 0
        [Toggle]_AuxMaskInvert ("辅助遮罩反转", Float) = 0
        _AuxMaskContrast ("辅助遮罩对比度", Range(0.1,8)) = 1
        _AuxMaskPower ("辅助遮罩明暗强度", Range(0.1,8)) = 1
        _AuxMaskAffectAlpha ("辅助遮罩影响Alpha", Range(0,1)) = 1
        _AuxMaskAffectColor ("辅助遮罩影响颜色", Range(0,1)) = 0
        _AuxMaskAffectDissolve ("辅助遮罩影响溶解", Range(0,1)) = 0
        _AuxMaskAffectDistort ("辅助遮罩影响扭曲", Range(0,1)) = 0
        _AuxMaskAffectFresnel ("辅助遮罩影响菲尼尔", Range(0,1)) = 0

        [Toggle]_UseThreeColor ("启用三段色", Float) = 0
        [HDR]_SingleColor ("单色板颜色 HDR", Color) = (1,1,1,1)
        [HDR]_ColorA ("三段色A / 暗部", Color) = (1,1,1,1)
        [HDR]_ColorB ("三段色B / 主体", Color) = (1,1,1,1)
        [HDR]_ColorC ("三段色C / 高亮", Color) = (1,1,1,1)
        [HDR]_FresnelColor ("菲尼尔颜色 HDR", Color) = (1,1,1,1)
        _Opacity ("整体透明度", Range(0,1)) = 1
        _EmissionIntensity ("颜色强度", Range(0,10)) = 0
        [Toggle]_UseColorAdjust ("启用颜色后处理", Float) = 0
        _HueShift ("色相偏移", Range(-1,1)) = 0
        _Saturation ("饱和度", Range(0,3)) = 1
        _Value ("明度", Range(0,3)) = 1
        _ColorContrast ("颜色对比度", Range(0,3)) = 1
        [Toggle]_InvertColor ("反相颜色", Float) = 0
        [Toggle]_UseBlackWhiteFlash ("黑白闪", Float) = 0
        _BlackWhiteFlashValue ("黑白闪强度", Range(0,1)) = 0
        _OverExposureClamp ("过曝保护", Range(0,20)) = 10
        [HideInInspector]_UseParticleColor ("粒子控制颜色", Float) = 1
        [HideInInspector]_ParticleColorStrength ("粒子颜色强度", Float) = 1
        [HideInInspector]_UseParticleAlpha ("粒子控制透明度", Float) = 1
        [HideInInspector]_ParticleAlphaStrength ("粒子透明度强度", Float) = 1
        [HideInInspector]_ParticleColorAffectEdge ("粒子颜色影响边缘", Float) = 0
        [HideInInspector]_ParticleColorAffectFresnel ("粒子颜色影响菲尼尔", Float) = 0
        _ColorSplit1 ("三段色分层1", Range(0,1)) = 0.35
        _ColorSplit2 ("三段色分层2", Range(0,1)) = 0.68
        _ColorSoftness ("颜色过渡软度", Range(0.001,0.4)) = 0.06
        [HideInInspector]_RampSource ("Ramp来源", Float) = 0
        _RampBlendMode ("Ramp叠加模式", Float) = 0
        [Toggle]_RampUseFlow ("Ramp自流动", Float) = 0
        _RampFlowX ("Ramp流动方向X", Range(-5,5)) = 0
        _RampFlowY ("Ramp流动方向Y", Range(-5,5)) = 0
        _RampFlowSpeed ("Ramp流动倍数", Range(0,10)) = 1
        _RampWrapModeX ("RampWrap X轴", Float) = 0
        _RampWrapModeY ("RampWrap Y轴", Float) = 0
        [Toggle]_RampUsePolar ("Ramp极坐标", Float) = 0
        [Toggle]_RampUseRotate ("Ramp自旋转", Float) = 0
        _RampRotateAngle ("Ramp旋转角度", Range(-360,360)) = 0
        _RampRotateSpeed ("Ramp旋转速度", Range(-720,720)) = 0
        _RampUVCenterX ("RampUV中心X", Range(0,1)) = 0.5
        _RampUVCenterY ("RampUV中心Y", Range(0,1)) = 0.5
        _RampOffset ("Ramp偏移", Range(-1,1)) = 0
        _RampContrast ("Ramp对比度", Range(0.1,8)) = 1
        _RampStrength ("Ramp强度", Range(0,1)) = 1
        [Toggle]_UseEdgeRamp ("启用边缘Ramp", Float) = 0
        _EdgeRampStrength ("边缘Ramp强度", Range(0,1)) = 0
        _EdgeRampWrapModeX ("边缘RampWrap X轴", Float) = 0
        _EdgeRampWrapModeY ("边缘RampWrap Y轴", Float) = 0
        [Toggle]_EdgeRampUsePolar ("边缘Ramp极坐标", Float) = 0
        [Toggle]_EdgeRampUseRotate ("边缘Ramp自旋转", Float) = 0
        _EdgeRampRotateAngle ("边缘Ramp旋转角度", Range(-360,360)) = 0
        _EdgeRampRotateSpeed ("边缘Ramp旋转速度", Range(-720,720)) = 0
        _EdgeRampUVCenterX ("边缘RampUV中心X", Range(0,1)) = 0.5
        _EdgeRampUVCenterY ("边缘RampUV中心Y", Range(0,1)) = 0.5
        [Toggle]_UseFresnelRamp ("启用菲尼尔Ramp", Float) = 0
        _FresnelRampStrength ("菲尼尔Ramp强度", Range(0,1)) = 0
        _FresnelRampWrapModeX ("菲尼尔RampWrap X轴", Float) = 0
        _FresnelRampWrapModeY ("菲尼尔RampWrap Y轴", Float) = 0
        [Toggle]_FresnelRampUsePolar ("菲尼尔Ramp极坐标", Float) = 0
        [Toggle]_FresnelRampUseRotate ("菲尼尔Ramp自旋转", Float) = 0
        _FresnelRampRotateAngle ("菲尼尔Ramp旋转角度", Range(-360,360)) = 0
        _FresnelRampRotateSpeed ("菲尼尔Ramp旋转速度", Range(-720,720)) = 0
        _FresnelRampUVCenterX ("菲尼尔RampUV中心X", Range(0,1)) = 0.5
        _FresnelRampUVCenterY ("菲尼尔RampUV中心Y", Range(0,1)) = 0.5

        [HideInInspector]_ShapeMode ("使用模式", Float) = 1
        _UseMainAlpha ("使用主帖图Alpha", Range(0,1)) = 1
        _AlphaPower ("Alpha强度", Range(0.1,8)) = 1
        [Toggle]_AlphaClipEnable ("开启Alpha硬裁剪", Float) = 0
        _AlphaClip ("Alpha硬裁剪", Range(0,0.5)) = 0.01
        _QuadMaskRadius ("面片圆形遮罩半径", Range(0.05,1.5)) = 0.72
        _QuadMaskSoftness ("面片圆形遮罩软边", Range(0.001,0.5)) = 0.08
        _QuadMaskScaleX ("面片遮罩宽度比例", Range(0.1,3)) = 1
        _QuadMaskScaleY ("面片遮罩高度比例", Range(0.1,3)) = 1

        _UVSwirlStrength ("UV漩涡强度", Range(-10,10)) = 0
        _UVWaveStrength ("UV波浪强度", Range(0,2)) = 0
        _UVWaveScale ("UV波浪密度", Range(0.1,80)) = 10
        _UVWaveSpeed ("UV波浪速度", Range(-10,10)) = 1
        _UVRadialStrength ("UV径向扩散", Range(-5,5)) = 0
        _UVKaleidoscope ("UV万花筒数量", Range(0,12)) = 0
        _UVCenterX ("UV中心X", Range(0,1)) = 0.5
        _UVCenterY ("UV中心Y", Range(0,1)) = 0.5
        _ModelUVMode ("模型UV选择", Float) = 0

        _DissolveAmount ("溶解进度", Range(0,1)) = 0
        [Toggle]_DissolveUseFlow ("溶解自流动", Float) = 0
        _DissolveFlowX ("溶解流动方向X", Range(-5,5)) = 0
        _DissolveFlowY ("溶解流动方向Y", Range(-5,5)) = 0
        _DissolveFlowSpeed ("溶解流动倍数", Range(0,10)) = 1
        _DissolveWrapModeX ("溶解Wrap X轴", Float) = 0
        _DissolveWrapModeY ("溶解Wrap Y轴", Float) = 0
        [Toggle]_DissolveUsePolar ("溶解极坐标", Float) = 0
        [Toggle]_DissolveUseRotate ("溶解自旋转", Float) = 0
        _DissolveRotateAngle ("溶解旋转角度", Range(-360,360)) = 0
        _DissolveRotateSpeed ("溶解旋转速度", Range(-720,720)) = 0
        _DissolveUVCenterX ("溶解UV中心X", Range(0,1)) = 0.5
        _DissolveUVCenterY ("溶解UV中心Y", Range(0,1)) = 0.5
        [Toggle]_DissolveHardEdge ("溶解硬边模式", Float) = 0
        _DissolveSoftness ("溶解软边", Range(0.001,0.4)) = 0.08
        _DissolveContrast ("溶解对比度", Range(0.1,8)) = 1.4
        _DissolveEdgeWidth ("溶解边缘宽度", Range(0,0.5)) = 0.08
        [HDR]_DissolveEdgeColor ("溶解边缘颜色 HDR", Color) = (1,1,1,1)
        _DissolveEdgeIntensity ("溶解内边缘强度", Range(0,10)) = 2.2
        [HDR]_DissolveOuterEdgeColor ("溶解外边缘颜色 HDR", Color) = (1,1,1,1)
        _DissolveOuterEdgeWidth ("溶解外边缘宽度", Range(0,0.8)) = 0.16
        _DissolveOuterEdgeIntensity ("溶解外边缘强度", Range(0,10)) = 0
        _DissolveEdgeAffectAlpha ("溶解边缘影响Alpha", Range(0,1)) = 0
        _DirectionMode ("方向溶解模式", Float) = 0
        _DirectionStrength ("方向溶解强度", Range(0,1)) = 0.45
        _DirectionNoiseBlend ("方向与噪波融合", Range(0,1)) = 0.75
        _DirectionPower ("方向硬度", Range(0.1,5)) = 1
        _Layer1End ("高亮层结束", Range(0,1)) = 0.32
        _Layer2End ("主体层结束", Range(0,1)) = 0.58
        _Layer3Start ("暗部层开始", Range(0,1)) = 0.55
        _LayerDissolveSoftness ("三层溶解边缘软化", Range(0.001,0.5)) = 0.08
        _DissolveCurveMode ("溶解曲线模式", Float) = 0
        _DissolveCurvePower ("溶解曲线幂次", Range(0.1,5)) = 1
        _DissolveDelay ("溶解前段延迟", Range(0,0.9)) = 0
        _DissolveEndBoost ("溶解后段加速", Range(0,1)) = 0

        [HDR]_EdgeOnlyColor ("边缘亮边颜色 HDR", Color) = (1,1,1,1)
        _EdgeWidth ("边缘宽度", Range(0,1)) = 0.08
        _EdgeBrightness ("边缘亮度", Range(0,10)) = 1.2
        _EdgeIntensity ("边缘强度", Range(0,10)) = 1.2
        _EdgeSoftness ("边缘柔度", Range(0.001,0.4)) = 0.08
        _EdgeAffectAlpha ("边缘影响Alpha", Range(0,1)) = 0.15

        [Toggle]_FresnelInvert ("反向菲尼尔", Float) = 0
        [Toggle]_DissolveDistortAffectFresnel ("溶解/扭曲影响菲尼尔", Float) = 0
        _FresnelThickness ("菲尼尔厚度", Range(0.01,1)) = 0.55
        _FresnelIntensity ("菲尼尔强度", Range(0,8)) = 1.2
        _FresnelBrightness ("菲尼尔亮度", Range(0,10)) = 1.0
        _FresnelPower ("菲尼尔锐度", Range(0.1,10)) = 3.0
        _FresnelBias ("菲尼尔底值", Range(0,1)) = 0.02
        _FresnelAffectAlpha ("菲尼尔影响Alpha", Range(0,1)) = 0.45
        _FresnelOutlineExpand ("菲尼尔外轮廓扩张", Range(0,0.5)) = 0
        [Toggle]_FresnelForceHollow ("菲尼尔强制掏空中心", Float) = 1
        _FresnelHollowPower ("菲尼尔掏空锐度", Range(0.1,8)) = 1
        _FresnelHollowMin ("菲尼尔中心透明阈值", Range(0,1)) = 0
        [Toggle]_FresnelHideBackface ("菲尼尔外壳隐藏背面", Float) = 1
        [Toggle]_UseSecondFresnel ("启用双层菲尼尔", Float) = 0
        [HDR]_FresnelSecondColor ("第二层菲尼尔颜色 HDR", Color) = (1,1,1,1)
        _FresnelSecondThickness ("第二层菲尼尔厚度", Range(0.01,1)) = 0.25
        _FresnelSecondIntensity ("第二层菲尼尔强度", Range(0,8)) = 0
        _FresnelSecondBrightness ("第二层菲尼尔亮度", Range(0,10)) = 1
        _FresnelSecondPower ("第二层菲尼尔锐度", Range(0.1,10)) = 2
        _FresnelSecondAffectAlpha ("第二层菲尼尔影响Alpha", Range(0,1)) = 0
        [Toggle]_FresnelUseNoise ("菲尼尔噪波扰动", Float) = 0
        _FresnelNoiseStrength ("菲尼尔噪波强度", Range(0,2)) = 0
        _FresnelNoiseScale ("菲尼尔噪波密度", Range(0.1,80)) = 12
        _FresnelNoiseSpeed ("菲尼尔噪波速度", Range(-10,10)) = 1

        [Toggle]_DistortAffectMain ("扭曲影响主贴图", Float) = 1
        [Toggle]_DistortAffectMask ("扭曲影响遮罩", Float) = 0
        [Toggle]_DistortAffectDissolve ("扭曲影响溶解", Float) = 1
        [Toggle]_DistortAffectFresnel ("扭曲影响菲尼尔", Float) = 0
        [Toggle]_DistortUseFlow ("扭曲自流动", Float) = 0
        _DistortFlowX ("扭曲流动方向X", Range(-5,5)) = 0
        _DistortFlowY ("扭曲流动方向Y", Range(-5,5)) = 0
        _DistortFlowSpeed ("扭曲流动倍数", Range(0,10)) = 1
        _DistortWrapModeX ("扭曲Wrap X轴", Float) = 0
        _DistortWrapModeY ("扭曲Wrap Y轴", Float) = 0
        [Toggle]_DistortUsePolar ("扭曲极坐标", Float) = 0
        [Toggle]_DistortUseRotate ("扭曲自旋转", Float) = 0
        _DistortRotateAngle ("扭曲旋转角度", Range(-360,360)) = 0
        _DistortRotateSpeed ("扭曲旋转速度", Range(-720,720)) = 0
        _DistortUVCenterX ("扭曲UV中心X", Range(0,1)) = 0.5
        _DistortUVCenterY ("扭曲UV中心Y", Range(0,1)) = 0.5
        _DistortStrength ("扭曲强度", Range(0,2)) = 0.12
        _FlowMapStrength ("FlowMap强度", Range(0,1)) = 0.1
        _FlowMapSpeed ("FlowMap速度", Range(-10,10)) = 1
        _FlowMapTiling ("FlowMap平铺", Range(0.01,20)) = 1
        _FlowMapAffectMain ("FlowMap影响主贴图", Range(0,1)) = 1
        _FlowMapAffectSub ("FlowMap影响副贴图", Range(0,1)) = 1
        _FlowMapAffectDissolve ("FlowMap影响溶解", Range(0,1)) = 1
        _FlowMapAffectDistort ("FlowMap影响扭曲", Range(0,1)) = 1
        _DistortGradientStep ("黑白扭曲采样间距", Range(0.0005,0.05)) = 0.01
        [Toggle]_UseParallax ("启用视差偏移", Float) = 0
        [Toggle]_UseSpeedLine ("启用屏幕速度线", Float) = 0
        _ParallaxMode ("视差模式", Float) = 0
        _ParallaxStrength ("视差强度", Range(-0.2,0.2)) = 0.02
        _ParallaxCenter ("视差黑白中心", Range(0,1)) = 0.5
        _ParallaxAffectMain ("视差影响主贴图", Range(0,1)) = 1
        _ParallaxAffectSub ("视差影响副贴图", Range(0,1)) = 1
        _ParallaxAffectMask ("视差影响遮罩", Range(0,1)) = 0
        _ParallaxAffectDissolve ("视差影响溶解", Range(0,1)) = 1
        [Toggle]_UseEdgeHeat ("启用热浪", Float) = 0
        _HeatAffectMain ("热浪影响主贴图", Range(0,1)) = 1
        _EdgeHeatStrength ("边缘热浪强度", Range(0,3)) = 0.35
        _EdgeHeatScale ("边缘热浪密度", Range(1,80)) = 26
        _EdgeHeatSpeed ("边缘热浪速度", Range(0,10)) = 2
        [Toggle]_UseRadialWave ("启用径向波纹/冲击波", Float) = 0
        _RadialWaveCenterX ("波纹中心X", Range(0,1)) = 0.5
        _RadialWaveCenterY ("波纹中心Y", Range(0,1)) = 0.5
        _RadialWaveRadius ("波纹半径", Range(0,2)) = 0.25
        _RadialWaveWidth ("波纹宽度", Range(0.001,1)) = 0.08
        _RadialWaveSoftness ("波纹软边", Range(0.001,1)) = 0.08
        _RadialWaveSpeed ("波纹速度", Range(-5,5)) = 0
        [Toggle]_RadialWaveLoop ("波纹循环", Float) = 0
        [HDR]_RadialWaveColor ("波纹颜色 HDR", Color) = (1,1,1,1)
        _RadialWaveIntensity ("波纹颜色强度", Range(0,10)) = 0
        _RadialWaveAffectAlpha ("波纹影响Alpha", Range(0,1)) = 0
        _RadialWaveDistortStrength ("波纹影响扭曲", Range(0,1)) = 0
        _SpeedLineMode ("速度线UV模式", Float) = 1
        [HDR]_SpeedLineColor ("速度线颜色 HDR", Color) = (1,1,1,1)
        _SpeedLineIntensity ("速度线颜色强度", Range(0,10)) = 0
        _SpeedLineAlpha ("速度线Alpha增强", Range(0,1)) = 0
        _SpeedLineCenterX ("速度线中心X", Range(0,1)) = 0.5
        _SpeedLineCenterY ("速度线中心Y", Range(0,1)) = 0.5
        _SpeedLineFlowX ("速度线流动X", Range(-5,5)) = 0
        _SpeedLineFlowY ("速度线流动Y", Range(-5,5)) = -1
        _SpeedLineSpeed ("速度线速度", Range(-20,20)) = 4
        _SpeedLineRotate ("速度线旋转角度", Range(-360,360)) = 0
        _SpeedLineRotateSpeed ("速度线旋转速度", Range(-720,720)) = 0
        _SpeedLineEdgeStart ("速度线边缘起点", Range(0,1.5)) = 0.35
        _SpeedLineEdgeSoftness ("速度线边缘软度", Range(0.001,1)) = 0.25
        _SpeedLinePower ("速度线明暗强度", Range(0.1,8)) = 1
        [Toggle]_SpeedLineInvert ("速度线反转", Float) = 0
        _SpeedLineAngleTiling ("速度线角向密度", Range(0.1,20)) = 6
        _SpeedLineRadialTiling ("速度线径向密度", Range(0.1,20)) = 3
        _SpeedLineLength ("速度线拉伸长度", Range(0.05,5)) = 1.6
        _SpeedLineCenterClear ("中心留白半径", Range(0,1)) = 0.22
        _SpeedLineCenterSoftness ("中心留白软度", Range(0.001,1)) = 0.25
        _SpeedLineAspectFix ("屏幕比例修正", Range(0,1)) = 1
        _SpeedLineVignette ("边缘压暗/聚焦", Range(0,1)) = 0.35
        [Toggle]_SpeedLineOneClickStyle ("使用冲锋速度线增强", Float) = 1
        [Toggle]_SpeedLineAffectDistort ("速度线受扭曲影响", Float) = 0
        [Toggle]_SpeedLineAffectDissolve ("速度线受溶解影响", Float) = 0
        _SpeedLineHoleShape ("速度线掏空形状", Float) = 0
        _SpeedLineHoleScaleX ("掏空形状宽度", Range(0.1,3)) = 1
        _SpeedLineHoleScaleY ("掏空形状高度", Range(0.1,3)) = 1
        [Toggle]_VertexUseAnimMode ("顶点使用动画模式", Float) = 1
        [Toggle]_VertexUseFlow ("顶点偏移自流动", Float) = 0
        _VertexFlowX ("顶点流动方向X", Range(-5,5)) = 0
        _VertexFlowY ("顶点流动方向Y", Range(-5,5)) = 0
        _VertexFlowSpeed ("顶点流动倍数", Range(0,10)) = 1
        _VertexMode ("顶点动画模式", Float) = 0
        _VertexStrength ("顶点偏移强度", Range(-3,3)) = 0.2
        _VertexSpeed ("顶点动画速度", Range(-10,10)) = 1
        _VertexScale ("顶点动画密度", Range(0.1,40)) = 4
        _VertexDirectionX ("顶点方向X", Range(-1,1)) = 0
        _VertexDirectionY ("顶点方向Y", Range(-1,1)) = 1
        _VertexDirectionZ ("顶点方向Z", Range(-1,1)) = 0
        _VertexTexContrast ("顶点贴图对比度", Range(0.1,8)) = 1
        _VertexTexOffset ("顶点贴图黑白中心", Range(0,1)) = 0.5
        _VertexTexPower ("顶点贴图影响强度", Range(0.1,8)) = 1
        _VertexWrapModeX ("顶点贴图Wrap X轴", Float) = 0
        _VertexWrapModeY ("顶点贴图Wrap Y轴", Float) = 0
        [Toggle]_VertexUsePolar ("顶点贴图极坐标", Float) = 0
        [Toggle]_VertexUseRotate ("顶点贴图自旋转", Float) = 0
        _VertexRotateAngle ("顶点贴图旋转角度", Range(-360,360)) = 0
        _VertexRotateSpeed ("顶点贴图旋转速度", Range(-720,720)) = 0
        _VertexUVCenterX ("顶点贴图UV中心X", Range(0,1)) = 0.5
        _VertexUVCenterY ("顶点贴图UV中心Y", Range(0,1)) = 0.5

        _SoftParticleDistance ("软粒子距离", Range(0.01,10)) = 1
    }

    SubShader
    {
        Tags
        {
            "Queue" = "Transparent"
            "IgnoreProjector" = "True"
            "RenderType" = "Transparent"
            "RenderPipeline" = "UniversalPipeline"
        }

        Blend [_SrcBlend] [_DstBlend]
        Cull [_CullMode]
        ZWrite [_ZWrite]
        ZTest [_ZTestMode]

        Stencil
        {
            Ref [_StencilRef]
            ReadMask [_StencilReadMask]
            WriteMask [_StencilWriteMask]
            Comp [_StencilComp]
            Pass [_StencilPass]
            Fail [_StencilFail]
            ZFail [_StencilZFail]
        }

        Pass
        {
            Name "UniversalForward"
            Tags { "LightMode" = "UniversalForward" }

            HLSLPROGRAM
            #pragma target 3.0
            #pragma vertex vert
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"

            TEXTURE2D(_MainTex);         SAMPLER(sampler_MainTex);
            TEXTURE2D(_SubTex);          SAMPLER(sampler_SubTex);
            TEXTURE2D(_MaskTex);         SAMPLER(sampler_MaskTex);
            TEXTURE2D(_AuxMaskTex);      SAMPLER(sampler_AuxMaskTex);
            TEXTURE2D(_RampTex);         SAMPLER(sampler_RampTex);
            TEXTURE2D(_EdgeRampTex);     SAMPLER(sampler_EdgeRampTex);
            TEXTURE2D(_FresnelRampTex);  SAMPLER(sampler_FresnelRampTex);
            TEXTURE2D(_DistortTex);      SAMPLER(sampler_DistortTex);
            TEXTURE2D(_ParallaxTex);     SAMPLER(sampler_ParallaxTex);
            TEXTURE2D(_FlowMapTex);      SAMPLER(sampler_FlowMapTex);
            TEXTURE2D(_VertexTex);       SAMPLER(sampler_VertexTex);
            TEXTURE2D(_DissolveTex);     SAMPLER(sampler_DissolveTex);

            CBUFFER_START(UnityPerMaterial)
                float4 _MainTex_ST;
                float4 _SubTex_ST;
                float4 _MaskTex_ST;
                float4 _AuxMaskTex_ST;
                float4 _RampTex_ST;
                float4 _EdgeRampTex_ST;
                float4 _FresnelRampTex_ST;
                float4 _DistortTex_ST;
                float4 _ParallaxTex_ST;
                float4 _FlowMapTex_ST;
                float4 _VertexTex_ST;
                float4 _DissolveTex_ST;

                float _BlendMode, _OutputMode, _DebugMode, _MaterialType, _PerformanceMode, _RandomMode, _PanelMode;
                float _DoubleSided, _ZWriteToggle, _UseStencil, _RenderQueueValue, _ZTestMode;
                float _UseMainLayer, _UseSubLayer, _UseMaskLayer, _UseAuxMaskLayer, _UseRampModule, _UseAlphaModule, _UseUVModule, _UseDissolveModule;
                float _UseDirectionDissolve, _UseLayerDissolve, _UseEdgeModule, _UseFresnelModule, _UseDistortModule, _UseFlowMap, _UseRadialWave, _UseParallax, _UseSpeedLine, _UseVertexModule, _UseSoftParticles;
                float _UseCDMainOffset, _UseCDMaskOffset, _UseCDDissolve, _UseCDTrailDissolve, _UseCDDistort, _UseCDFresnel, _UseCDDissolveOffset, _CDDissolveOffsetAxis, _UseCDVertex;

                float _MainUseFlow, _MainFlowX, _MainFlowY, _MainFlowSpeed, _MainContrast, _MainPower, _MainShapeSource, _MainColorMix;
                float _MainUseFlipbook, _MainFlipbookColumns, _MainFlipbookRows, _MainFlipbookSpeed, _MainFlipbookFrame, _MainFlipbookLoop;
                float _MainUseHueSplit, _MainHueSplitAmount, _MainHueSplitAngle, _MainHueSplitSpeed;
                float _SubUseFlow, _SubFlowX, _SubFlowY, _SubFlowSpeed, _SubBlendMode, _SubContrast, _SubPower, _SubStrength, _SubRemoveBlack, _SubColorStrength, _SubColorIntensity;
                float _SubUseHueSplit, _SubHueSplitAmount, _SubHueSplitAngle, _SubHueSplitSpeed;
                float _MaskUseFlow, _MaskFlowX, _MaskFlowY, _MaskFlowSpeed, _MaskInvert, _MaskContrast, _MaskPower, _MaskAffectAlpha, _MaskAffectColor, _MaskAffectDissolve, _MaskAffectDistort, _MaskAffectFresnel;
                float _AuxMaskUseFlow, _AuxMaskFlowX, _AuxMaskFlowY, _AuxMaskFlowSpeed, _AuxMaskChannel, _AuxMaskInvert, _AuxMaskContrast, _AuxMaskPower, _AuxMaskAffectAlpha, _AuxMaskAffectColor, _AuxMaskAffectDissolve, _AuxMaskAffectDistort, _AuxMaskAffectFresnel;

                float _UseThreeColor;
                half4 _SingleColor, _ColorA, _ColorB, _ColorC, _SubColor, _FresnelColor, _DissolveEdgeColor, _DissolveOuterEdgeColor, _EdgeOnlyColor, _FresnelSecondColor, _RadialWaveColor, _SpeedLineColor;
                float _Opacity, _EmissionIntensity, _UseParticleColor, _ParticleColorStrength, _UseParticleAlpha, _ParticleAlphaStrength, _ParticleColorAffectEdge, _ParticleColorAffectFresnel;
                float _UseColorAdjust, _HueShift, _Saturation, _Value, _ColorContrast, _InvertColor, _UseBlackWhiteFlash, _BlackWhiteFlashValue, _OverExposureClamp;
                float _ColorSplit1, _ColorSplit2, _ColorSoftness, _RampBlendMode, _RampUseFlow, _RampFlowX, _RampFlowY, _RampFlowSpeed, _RampOffset, _RampContrast, _RampStrength;
                float _UseEdgeRamp, _EdgeRampStrength, _UseFresnelRamp, _FresnelRampStrength;

                float _ShapeMode, _UseMainAlpha, _AlphaPower, _AlphaClipEnable, _AlphaClip, _QuadMaskRadius, _QuadMaskSoftness, _QuadMaskScaleX, _QuadMaskScaleY;
                float _UVSwirlStrength, _UVWaveStrength, _UVWaveScale, _UVWaveSpeed, _UVRadialStrength, _UVKaleidoscope, _UVCenterX, _UVCenterY, _ModelUVMode;
                float _DissolveAmount, _DissolveUseFlow, _DissolveFlowX, _DissolveFlowY, _DissolveFlowSpeed, _DissolveHardEdge, _DissolveSoftness, _DissolveContrast, _DissolveEdgeWidth, _DissolveEdgeIntensity;
                float _DissolveOuterEdgeWidth, _DissolveOuterEdgeIntensity, _DissolveEdgeAffectAlpha;
                float _DirectionMode, _DirectionStrength, _DirectionNoiseBlend, _DirectionPower;
                float _Layer1End, _Layer2End, _Layer3Start, _LayerDissolveSoftness, _DissolveCurveMode, _DissolveCurvePower, _DissolveDelay, _DissolveEndBoost;
                float _EdgeWidth, _EdgeBrightness, _EdgeIntensity, _EdgeSoftness, _EdgeAffectAlpha;
                float _FresnelInvert, _DissolveDistortAffectFresnel, _FresnelThickness, _FresnelIntensity, _FresnelBrightness, _FresnelPower, _FresnelBias, _FresnelAffectAlpha, _FresnelOutlineExpand, _FresnelForceHollow, _FresnelHollowPower, _FresnelHollowMin, _FresnelHideBackface;
                float _UseSecondFresnel, _FresnelSecondThickness, _FresnelSecondIntensity, _FresnelSecondBrightness, _FresnelSecondPower, _FresnelSecondAffectAlpha;
                float _FresnelUseNoise, _FresnelNoiseStrength, _FresnelNoiseScale, _FresnelNoiseSpeed;
                float _DistortAffectMain, _DistortAffectMask, _DistortAffectDissolve, _DistortAffectFresnel;
                float _DistortUseFlow, _DistortFlowX, _DistortFlowY, _DistortFlowSpeed, _DistortStrength, _DistortGradientStep;
                float _FlowMapStrength, _FlowMapSpeed, _FlowMapTiling, _FlowMapAffectMain, _FlowMapAffectSub, _FlowMapAffectDissolve, _FlowMapAffectDistort;
                float _ParallaxMode, _ParallaxStrength, _ParallaxCenter, _ParallaxAffectMain, _ParallaxAffectSub, _ParallaxAffectMask, _ParallaxAffectDissolve;
                float _RadialWaveCenterX, _RadialWaveCenterY, _RadialWaveRadius, _RadialWaveWidth, _RadialWaveSoftness, _RadialWaveSpeed, _RadialWaveLoop, _RadialWaveIntensity, _RadialWaveAffectAlpha, _RadialWaveDistortStrength;
                float _SpeedLineMode, _SpeedLineIntensity, _SpeedLineAlpha, _SpeedLineCenterX, _SpeedLineCenterY, _SpeedLineFlowX, _SpeedLineFlowY, _SpeedLineSpeed, _SpeedLineRotate, _SpeedLineRotateSpeed, _SpeedLineEdgeStart, _SpeedLineEdgeSoftness, _SpeedLinePower, _SpeedLineInvert;
                float _SpeedLineAngleTiling, _SpeedLineRadialTiling, _SpeedLineLength, _SpeedLineCenterClear, _SpeedLineCenterSoftness, _SpeedLineAspectFix, _SpeedLineVignette, _SpeedLineOneClickStyle, _SpeedLineHoleShape, _SpeedLineHoleScaleX, _SpeedLineHoleScaleY, _SpeedLineAffectDistort, _SpeedLineAffectDissolve;
                float _UseEdgeHeat, _HeatAffectMain, _EdgeHeatStrength, _EdgeHeatScale, _EdgeHeatSpeed;
                float _VertexUseAnimMode, _VertexUseFlow, _VertexFlowX, _VertexFlowY, _VertexFlowSpeed, _VertexMode, _VertexStrength, _VertexSpeed, _VertexScale, _VertexDirectionX, _VertexDirectionY, _VertexDirectionZ, _VertexTexContrast, _VertexTexOffset, _VertexTexPower;
                float _SoftParticleDistance;
                float _UseCameraDistanceFade, _CameraNearFadeStart, _CameraNearFadeEnd, _CameraFarFadeStart, _CameraFarFadeEnd;
                float _UseDepthIntersectionFade, _DepthIntersectionDistance;

                float _MainWrapModeX, _MainWrapModeY, _MainUsePolar, _MainUseRotate, _MainRotateAngle, _MainRotateSpeed, _MainUVCenterX, _MainUVCenterY;
                float _SubWrapModeX, _SubWrapModeY, _SubUsePolar, _SubUseRotate, _SubRotateAngle, _SubRotateSpeed, _SubUVCenterX, _SubUVCenterY;
                float _MaskWrapModeX, _MaskWrapModeY, _MaskUsePolar, _MaskUseRotate, _MaskRotateAngle, _MaskRotateSpeed, _MaskUVCenterX, _MaskUVCenterY;
                float _AuxMaskWrapModeX, _AuxMaskWrapModeY, _AuxMaskUsePolar, _AuxMaskUseRotate, _AuxMaskRotateAngle, _AuxMaskRotateSpeed, _AuxMaskUVCenterX, _AuxMaskUVCenterY;
                float _RampWrapModeX, _RampWrapModeY, _RampUsePolar, _RampUseRotate, _RampRotateAngle, _RampRotateSpeed, _RampUVCenterX, _RampUVCenterY;
                float _EdgeRampWrapModeX, _EdgeRampWrapModeY, _EdgeRampUsePolar, _EdgeRampUseRotate, _EdgeRampRotateAngle, _EdgeRampRotateSpeed, _EdgeRampUVCenterX, _EdgeRampUVCenterY;
                float _FresnelRampWrapModeX, _FresnelRampWrapModeY, _FresnelRampUsePolar, _FresnelRampUseRotate, _FresnelRampRotateAngle, _FresnelRampRotateSpeed, _FresnelRampUVCenterX, _FresnelRampUVCenterY;
                float _DissolveWrapModeX, _DissolveWrapModeY, _DissolveUsePolar, _DissolveUseRotate, _DissolveRotateAngle, _DissolveRotateSpeed, _DissolveUVCenterX, _DissolveUVCenterY;
                float _DistortWrapModeX, _DistortWrapModeY, _DistortUsePolar, _DistortUseRotate, _DistortRotateAngle, _DistortRotateSpeed, _DistortUVCenterX, _DistortUVCenterY;
                float _VertexWrapModeX, _VertexWrapModeY, _VertexUsePolar, _VertexUseRotate, _VertexRotateAngle, _VertexRotateSpeed, _VertexUVCenterX, _VertexUVCenterY;
            CBUFFER_END

            #define SAMPLE_TEX2D_URP(tex, samp, uv) SAMPLE_TEXTURE2D(tex, samp, uv)
            #define SAMPLE_TEX2D_LOD_URP(tex, samp, uv, lod) SAMPLE_TEXTURE2D_LOD(tex, samp, uv, lod)

            struct Attributes
            {
                float4 vertex   : POSITION;
                float3 normal   : NORMAL;
                float4 texcoord : TEXCOORD0;
                float4 texcoord1 : TEXCOORD1;
                float4 texcoord2 : TEXCOORD2;
                half4 color     : COLOR;
            };

            struct Varyings
            {
                float4 pos         : SV_POSITION;
                float2 uv          : TEXCOORD0;
                float3 worldNormal : TEXCOORD1;
                float3 worldPos    : TEXCOORD2;
                half4 color        : COLOR;
                float4 custom1     : TEXCOORD3;
                float4 custom2     : TEXCOORD4;
                float4 projPos     : TEXCOORD5;
                float3 localPos    : TEXCOORD6;
                float eyeDepth     : TEXCOORD7;
            };

            float hash21(float2 p)
            {
                p = frac(p * float2(123.34, 456.21));
                p += dot(p, p + 45.32);
                return frac(p.x * p.y);
            }

            float noise2d(float2 p)
            {
                float2 i = floor(p);
                float2 f = frac(p);
                float a = hash21(i);
                float b = hash21(i + float2(1, 0));
                float c = hash21(i + float2(0, 1));
                float d = hash21(i + float2(1, 1));
                float2 u = f * f * (3.0 - 2.0 * f);
                return lerp(lerp(a, b, u.x), lerp(c, d, u.x), u.y);
            }

            float fbm2d(float2 p)
            {
                float v = 0.0;
                float a = 0.5;
                v += noise2d(p) * a; p *= 2.03; a *= 0.5;
                v += noise2d(p) * a; p *= 2.01; a *= 0.5;
                v += noise2d(p) * a;
                return saturate(v / 0.875);
            }

            float contrast01(float v, float c)
            {
                return saturate((v - 0.5) * c + 0.5);
            }

            float sampleBW_URP(TEXTURE2D_PARAM(tex, samp), float2 uv)
            {
                half4 c = SAMPLE_TEX2D_URP(tex, samp, uv);
                return dot(c.rgb, float3(0.333333, 0.333333, 0.333333));
            }

            float sampleBWLod_URP(TEXTURE2D_PARAM(tex, samp), float2 uv)
            {
                half4 c = SAMPLE_TEX2D_LOD_URP(tex, samp, uv, 0);
                return dot(c.rgb, float3(0.333333, 0.333333, 0.333333));
            }

            float2 rotateTextureUV(float2 uv, float angleDeg, float2 center)
            {
                float rad = radians(angleDeg);
                float s = sin(rad);
                float c = cos(rad);
                float2 p = uv - center;
                return center + float2(p.x * c - p.y * s, p.x * s + p.y * c);
            }

            float2 polarTextureUV(float2 uv, float2 center)
            {
                float2 p = uv - center;
                float radius = length(p) * 2.0;
                float angle = atan2(p.y, p.x) / 6.2831853 + 0.5;
                return float2(angle, radius);
            }

            float wrapAxisUV(float v, float mode)
            {
                if (mode < 0.5) return v;
                if (mode < 1.5) return frac(v);
                if (mode < 2.5) return saturate(v);
                return 1.0 - abs(frac(v * 0.5) * 2.0 - 1.0);
            }

            float2 wrapTextureUV(float2 uv, float modeX, float modeY)
            {
                return float2(wrapAxisUV(uv.x, modeX), wrapAxisUV(uv.y, modeY));
            }

            float2 buildTextureUV(float2 uv, float4 st, float usePolar, float useRotate, float rotateAngle, float rotateSpeed, float centerX, float centerY, float t)
            {
                float2 center = float2(centerX, centerY);
                if (useRotate > 0.5)
                {
                    uv = rotateTextureUV(uv, rotateAngle + rotateSpeed * t, center);
                }
                if (usePolar > 0.5)
                {
                    uv = polarTextureUV(uv, center);
                }
                return uv * st.xy + st.zw;
            }

            float2 applyFlipbookUV(float2 uv, float enable, float columns, float rows, float speed, float frame, float loopEnable, float t)
            {
                if (enable < 0.5) return uv;

                columns = max(floor(columns + 0.5), 1.0);
                rows = max(floor(rows + 0.5), 1.0);
                float total = max(columns * rows, 1.0);

                float current = frame + t * speed;
                current = (loopEnable > 0.5) ? fmod(current, total) : clamp(current, 0.0, total - 1.0);
                current = floor(current);
                if (current < 0.0) current += total;

                float col = fmod(current, columns);
                float row = floor(current / columns);

                float2 localUV = frac(uv);
                localUV.x = (localUV.x + col) / columns;
                localUV.y = (localUV.y + (rows - 1.0 - row)) / rows;
                return localUV;
            }

            float2 hueSplitOffset(float amount, float angleDeg, float speed, float t)
            {
                float rad = radians(angleDeg + speed * t);
                return float2(cos(rad), sin(rad)) * amount;
            }

            float channelValue(half4 c, float mode)
            {
                if (mode < 0.5) return dot(c.rgb, float3(0.333333, 0.333333, 0.333333));
                if (mode < 1.5) return c.r;
                if (mode < 2.5) return c.g;
                if (mode < 3.5) return c.b;
                if (mode < 4.5) return c.a;
                return max(max(c.r, c.g), c.b);
            }

            float3 rgb2hsv(float3 c)
            {
                float4 K = float4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
                float4 p = lerp(float4(c.bg, K.wz), float4(c.gb, K.xy), step(c.b, c.g));
                float4 q = lerp(float4(p.xyw, c.r), float4(c.r, p.yzx), step(p.x, c.r));
                float d = q.x - min(q.w, q.y);
                float e = 1.0e-6;
                return float3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
            }

            float3 hsv2rgb(float3 c)
            {
                float4 K = float4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
                float3 p = abs(frac(c.xxx + K.xyz) * 6.0 - K.www);
                return c.z * lerp(K.xxx, saturate(p - K.xxx), c.y);
            }

            float3 applyColorAdjust(float3 col, float t)
            {
                if (_UseColorAdjust < 0.5) return col;

                float3 hsv = rgb2hsv(max(col, 0));
                hsv.x = frac(hsv.x + _HueShift);
                hsv.y *= _Saturation;
                hsv.z *= _Value;
                col = hsv2rgb(hsv);

                col = (col - 0.5) * _ColorContrast + 0.5;
                col = lerp(col, 1.0 - col, _InvertColor);

                if (_UseBlackWhiteFlash > 0.5)
                {
                    float gray = dot(col, float3(0.333333, 0.333333, 0.333333));
                    col = lerp(col, gray.xxx, _BlackWhiteFlashValue);
                }

                if (_OverExposureClamp > 0.001)
                    col = min(col, _OverExposureClamp.xxx);

                return max(col, 0);
            }

            float radialWaveValue(float2 uv, float t)
            {
                if (_UseRadialWave < 0.5) return 0.0;
                float radius = _RadialWaveRadius + t * _RadialWaveSpeed;
                radius = (_RadialWaveLoop > 0.5) ? frac(radius) : radius;
                float d = distance(uv, float2(_RadialWaveCenterX, _RadialWaveCenterY));
                float delta = abs(d - radius);
                return 1.0 - smoothstep(max(_RadialWaveWidth, 0.0001), max(_RadialWaveWidth + _RadialWaveSoftness, 0.0002), delta);
            }

            float2 parallaxOffset(float2 uv)
            {
                if (_UseParallax < 0.5) return float2(0, 0);
                float2 puv = uv * _ParallaxTex_ST.xy + _ParallaxTex_ST.zw;
                half4 p = SAMPLE_TEX2D_URP(_ParallaxTex, sampler_ParallaxTex, puv);

                if (_ParallaxMode < 0.5)
                {
                    float height = dot(p.rgb, float3(0.333333, 0.333333, 0.333333));
                    float2 dir = normalize(uv - float2(0.5, 0.5) + 0.0001);
                    return dir * (height - _ParallaxCenter) * _ParallaxStrength;
                }
                else
                {
                    return (p.rg * 2.0 - 1.0) * _ParallaxStrength;
                }
            }

            float speedLineHoleDistance(float2 ap)
            {
                float2 hp = ap / max(float2(_SpeedLineHoleScaleX, _SpeedLineHoleScaleY), float2(0.0001, 0.0001));

                if (_SpeedLineHoleShape < 0.5)
                    return length(hp);
                else if (_SpeedLineHoleShape < 1.5)
                    return max(abs(hp.y), length(float2(hp.x * 0.65, hp.y)));
                else if (_SpeedLineHoleShape < 2.5)
                    return max(abs(hp.x), length(float2(hp.x, hp.y * 0.65)));
                else if (_SpeedLineHoleShape < 3.5)
                    return max(abs(hp.x), abs(hp.y));
                else
                    return abs(hp.x) + abs(hp.y);
            }

            float speedLineValue(float2 screenUV, float t)
            {
                if (_UseSpeedLine < 0.5) return 0.0;

                float2 center = float2(_SpeedLineCenterX, _SpeedLineCenterY);
                float2 p = screenUV - center;

                float aspect = _ScreenParams.x / max(_ScreenParams.y, 0.0001);
                float2 ap = lerp(p, float2(p.x * aspect, p.y), saturate(_SpeedLineAspectFix));

                float radius = length(ap);
                float angle = atan2(ap.y, ap.x) / 6.2831853 + 0.5;

                float outerMask = smoothstep(_SpeedLineEdgeStart, _SpeedLineEdgeStart + max(_SpeedLineEdgeSoftness, 0.0001), radius);
                float holeD = speedLineHoleDistance(ap);
                float centerMask = smoothstep(_SpeedLineCenterClear, _SpeedLineCenterClear + max(_SpeedLineCenterSoftness, 0.0001), holeD);

                float screenMask = saturate(outerMask * centerMask);
                screenMask = lerp(screenMask, 1.0 - screenMask, _SpeedLineInvert);

                float2 lineUV = screenUV;
                if (_SpeedLineMode > 0.5)
                {
                    float radial = radius / max(_SpeedLineLength, 0.0001);
                    lineUV = float2(angle * _SpeedLineAngleTiling, radial * _SpeedLineRadialTiling);
                }

                lineUV = rotateTextureUV(lineUV, _SpeedLineRotate + _SpeedLineRotateSpeed * t, float2(0.5, 0.5));
                lineUV = lineUV * _MainTex_ST.xy + _MainTex_ST.zw;
                lineUV += float2(_SpeedLineFlowX, _SpeedLineFlowY) * _SpeedLineSpeed * t * 0.1;

                float lineValue = channelValue(SAMPLE_TEX2D_URP(_MainTex, sampler_MainTex, lineUV), 0);
                lineValue = pow(saturate(lineValue), max(_SpeedLinePower, 0.0001));

                float vignetteBoost = lerp(1.0, saturate(radius * 1.35), _SpeedLineVignette);
                return saturate(lineValue * screenMask * vignetteBoost);
            }

            half4 speedLineMainTex(float2 screenUV, float t)
            {
                float2 center = float2(_SpeedLineCenterX, _SpeedLineCenterY);
                float2 p = screenUV - center;
                float aspect = _ScreenParams.x / max(_ScreenParams.y, 0.0001);
                float2 ap = lerp(p, float2(p.x * aspect, p.y), saturate(_SpeedLineAspectFix));

                float radius = length(ap);
                float angle = atan2(ap.y, ap.x) / 6.2831853 + 0.5;

                float2 lineUV = screenUV;
                if (_SpeedLineMode > 0.5)
                {
                    float radial = radius / max(_SpeedLineLength, 0.0001);
                    lineUV = float2(angle * _SpeedLineAngleTiling, radial * _SpeedLineRadialTiling);
                }

                lineUV = rotateTextureUV(lineUV, _SpeedLineRotate + _SpeedLineRotateSpeed * t, float2(0.5, 0.5));
                lineUV = lineUV * _MainTex_ST.xy + _MainTex_ST.zw;
                lineUV += float2(_SpeedLineFlowX, _SpeedLineFlowY) * _SpeedLineSpeed * t * 0.1;
                return SAMPLE_TEX2D_URP(_MainTex, sampler_MainTex, lineUV);
            }

            half3 applyVFXColorSystemToSpeedLine(half4 tex, float lineMask)
            {
                float lum = channelValue(tex, 0);
                half3 result = tex.rgb;

                if (_UseThreeColor > 0.5)
                {
                    float mid = smoothstep(_ColorSplit1 - _ColorSoftness, _ColorSplit1 + _ColorSoftness, lum);
                    float hot = smoothstep(_ColorSplit2 - _ColorSoftness, _ColorSplit2 + _ColorSoftness, lum);
                    result = lerp(_ColorA.rgb, _ColorB.rgb, mid);
                    result = lerp(result, _ColorC.rgb, hot);
                }
                else
                {
                    result *= _SingleColor.rgb;
                }

                if (_UseRampModule > 0.5)
                {
                    float2 rampUV = buildTextureUV(float2(saturate(lum), 0.5), _RampTex_ST, _RampUsePolar, _RampUseRotate, _RampRotateAngle, _RampRotateSpeed, _RampUVCenterX, _RampUVCenterY, _Time.y);
                    if (_RampUseFlow > 0.5) rampUV += float2(_RampFlowX, _RampFlowY) * _RampFlowSpeed * _Time.y;
                    rampUV = wrapTextureUV(rampUV, _RampWrapModeX, _RampWrapModeY);
                    half3 rampCol = SAMPLE_TEX2D_URP(_RampTex, sampler_RampTex, rampUV).rgb;

                    if (_RampBlendMode < 0.5) result = lerp(result, rampCol, _RampStrength);
                    else if (_RampBlendMode < 1.5) result = lerp(result, result + rampCol, _RampStrength);
                    else if (_RampBlendMode < 2.5) result = lerp(result, result * rampCol, _RampStrength);
                    else result = lerp(result, max(result, rampCol), _RampStrength);
                }

                return result;
            }

            float2 modelUVSelect(float2 uv)
            {
                if (_ModelUVMode > 0.5 && _ModelUVMode < 1.5) return uv.yx;
                if (_ModelUVMode > 1.5 && _ModelUVMode < 2.5) return float2(1.0 - uv.x, uv.y);
                if (_ModelUVMode > 2.5 && _ModelUVMode < 3.5) return float2(uv.x, 1.0 - uv.y);
                if (_ModelUVMode > 3.5 && _ModelUVMode < 4.5) return 1.0 - uv;
                if (_ModelUVMode > 4.5 && _ModelUVMode < 5.5) return float2(uv.x, uv.x);
                if (_ModelUVMode > 5.5 && _ModelUVMode < 6.5) return float2(uv.y, uv.y);
                return uv;
            }

            float2 baseUVDeform(float2 uv)
            {
                if (_UseUVModule < 0.5) return uv;
                float2 center = float2(_UVCenterX, _UVCenterY);
                float2 p = uv - center;
                float r = length(p);
                float a = atan2(p.y, p.x);

                if (_UVKaleidoscope > 1.0)
                {
                    float kCount = max(floor(_UVKaleidoscope + 0.5), 2.0);
                    float seg = 6.2831853 / kCount;
                    float aa = fmod(a + 6.2831853 + seg * 0.5, seg) - seg * 0.5;
                    a = abs(aa);
                }

                a += _UVSwirlStrength * r;
                r *= max(0.0001, 1.0 + _UVRadialStrength * 0.2);
                uv = center + float2(cos(a), sin(a)) * r;

                float wave = sin((uv.x + uv.y) * _UVWaveScale + _Time.y * _UVWaveSpeed) * _UVWaveStrength * 0.01;
                uv += float2(wave, wave);
                return uv;
            }

            float2 distortBWOffset(float2 uv)
            {
                float st = max(_DistortGradientStep, 0.0001);
                float dx = sampleBW_URP(TEXTURE2D_ARGS(_DistortTex, sampler_DistortTex), uv + float2(st, 0)) - sampleBW_URP(TEXTURE2D_ARGS(_DistortTex, sampler_DistortTex), uv - float2(st, 0));
                float dy = sampleBW_URP(TEXTURE2D_ARGS(_DistortTex, sampler_DistortTex), uv + float2(0, st)) - sampleBW_URP(TEXTURE2D_ARGS(_DistortTex, sampler_DistortTex), uv - float2(0, st));
                return float2(dx, dy);
            }

            float2 flowMapOffset(float2 uv, float t)
            {
                if (_UseFlowMap < 0.5) return float2(0, 0);
                float2 fuv = uv * _FlowMapTiling + _FlowMapTex_ST.zw + t * _FlowMapSpeed * 0.05;
                float2 flow = SAMPLE_TEX2D_URP(_FlowMapTex, sampler_FlowMapTex, fuv).rg * 2.0 - 1.0;
                return flow * _FlowMapStrength;
            }

            float2 heatWaveOffset(float2 uv, float t)
            {
                float s = max(_EdgeHeatScale, 0.001);
                float h1 = fbm2d(uv * s + float2(t * _EdgeHeatSpeed, -t * _EdgeHeatSpeed * 0.31));
                float h2 = fbm2d(uv * s + float2(-t * _EdgeHeatSpeed * 0.43 + 19.3, t * _EdgeHeatSpeed * 0.27 + 7.1));
                return (float2(h1, h2) - 0.5) * _EdgeHeatStrength * 0.035;
            }

            float quadMask(float2 uv)
            {
                float2 p = uv - 0.5;
                p.x /= max(_QuadMaskScaleX, 0.0001);
                p.y /= max(_QuadMaskScaleY, 0.0001);
                return 1.0 - smoothstep(_QuadMaskRadius, _QuadMaskRadius + max(_QuadMaskSoftness, 0.0001), length(p));
            }

            float directionValue(float2 uv)
            {
                float v = 0.5;
                if (_DirectionMode < 0.5) v = uv.y;
                else if (_DirectionMode < 1.5) v = 1.0 - uv.y;
                else if (_DirectionMode < 2.5) v = uv.x;
                else if (_DirectionMode < 3.5) v = 1.0 - uv.x;
                else if (_DirectionMode < 4.5) v = saturate(length(uv - 0.5) * 1.4142);
                else v = 1.0 - saturate(length(uv - 0.5) * 1.4142);
                return saturate(pow(max(v, 0.0001), max(_DirectionPower, 0.0001)));
            }

            float applyDissolveCurve(float t)
            {
                t = saturate((t - _DissolveDelay) / max(1.0 - _DissolveDelay, 0.001));
                if (_DissolveCurveMode > 0.5 && _DissolveCurveMode < 1.5) t = t * t * (3.0 - 2.0 * t);
                else if (_DissolveCurveMode > 1.5 && _DissolveCurveMode < 2.5) t = 1.0 - pow(1.0 - t, 2.0);
                else if (_DissolveCurveMode > 2.5 && _DissolveCurveMode < 3.5) t = t * t;
                else if (_DissolveCurveMode > 3.5) t = lerp(t * 0.35, t, smoothstep(0.2, 0.75, t));
                t = pow(max(t, 0.0001), max(_DissolveCurvePower, 0.0001));
                return saturate(lerp(t, 1.0 - pow(1.0 - t, 2.0), _DissolveEndBoost));
            }

            float sourceShape(float rgb, float a)
            {
                if (_MainShapeSource < 0.5) return rgb;
                if (_MainShapeSource < 1.5) return a;
                if (_MainShapeSource < 2.5) return rgb * a;
                return max(rgb, a);
            }

            Varyings vert(Attributes v)
            {
                Varyings o = (Varyings)0;
                float vertexCustom = lerp(1.0, v.texcoord2.w, _UseCDVertex);
                float3 pos = v.vertex.xyz;

                if (_UseFresnelModule > 0.5 && _FresnelInvert < 0.5 && _FresnelOutlineExpand > 0.0001)
                {
                    pos += normalize(v.normal) * _FresnelOutlineExpand;
                }

                if (_UseVertexModule > 0.5)
                {
                    float t = _Time.y * _VertexSpeed;
                    float strength = _VertexStrength * vertexCustom;
                    float3 dir = normalize(float3(_VertexDirectionX, _VertexDirectionY, _VertexDirectionZ) + 0.0001);

                    if (_VertexUseAnimMode < 0.5)
                    {
                        float2 vertexBaseUV = v.texcoord.xy + ((_VertexUseFlow > 0.5) ? float2(_VertexFlowX, _VertexFlowY) * _VertexFlowSpeed * _Time.y : float2(0, 0));
                        float2 vuv = buildTextureUV(vertexBaseUV, _VertexTex_ST, _VertexUsePolar, _VertexUseRotate, _VertexRotateAngle, _VertexRotateSpeed, _VertexUVCenterX, _VertexUVCenterY, _Time.y);
                        vuv = wrapTextureUV(vuv, _VertexWrapModeX, _VertexWrapModeY);
                        float texBW = sampleBWLod_URP(TEXTURE2D_ARGS(_VertexTex, sampler_VertexTex), vuv);
                        texBW = contrast01(texBW, _VertexTexContrast);
                        texBW = pow(max(texBW, 0.0001), max(_VertexTexPower, 0.0001));
                        float texOffset = texBW - _VertexTexOffset;
                        pos += normalize(v.normal) * texOffset * strength;
                    }
                    else if (_VertexMode > 0.5)
                    {
                        float2 vertexAnimUV = v.texcoord.xy + ((_VertexUseFlow > 0.5) ? float2(_VertexFlowX, _VertexFlowY) * _VertexFlowSpeed * _Time.y : float2(0, 0));
                        float n = fbm2d(vertexAnimUV * _VertexScale + t) * 2.0 - 1.0;

                        float wave01 = sin(t) * 0.5 + 0.5;
                        float wave11 = sin(t);
                        float pulse = 1.0 - smoothstep(0.25, 1.0, frac(t));
                        float3 radial = normalize(pos + 0.0001);

                        if (_VertexMode < 1.5) pos += normalize(v.normal) * strength * wave01;
                        else if (_VertexMode < 2.5) pos += dir * strength * wave11;
                        else if (_VertexMode < 3.5) pos += radial * strength * wave01;
                        else if (_VertexMode < 4.5) pos += normalize(v.normal) * n * strength;
                        else if (_VertexMode < 5.5) pos *= 1.0 + wave11 * strength * 0.1;
                        else pos += radial * pulse * strength;
                    }
                }

                VertexPositionInputs posInputs = GetVertexPositionInputs(pos);
                VertexNormalInputs normInputs = GetVertexNormalInputs(v.normal);

                o.pos = posInputs.positionCS;
                o.uv = v.texcoord.xy;
                o.worldNormal = normInputs.normalWS;
                o.worldPos = posInputs.positionWS;
                o.color = v.color;
                o.custom1 = v.texcoord1;
                o.custom2 = v.texcoord2;
                o.projPos = ComputeScreenPos(posInputs.positionCS);
                o.localPos = pos;
                o.eyeDepth = -posInputs.positionVS.z;
                return o;
            }

            half4 frag(Varyings i, half facing : VFACE) : SV_Target
            {
                float2 uv = baseUVDeform(modelUVSelect(i.uv));
                float time01 = _Time.y;
                float2 flowOffset = flowMapOffset(uv, time01);
                float2 parallaxOff = parallaxOffset(uv);
                float radialWave = radialWaveValue(uv, time01);
                float2 radialDir = normalize(uv - float2(_RadialWaveCenterX, _RadialWaveCenterY) + 0.0001);
                float2 radialWaveOffset = radialDir * radialWave * _RadialWaveDistortStrength;
                float2 screenUV = i.projPos.xy / max(i.projPos.w, 0.0001);
                float speedLine = 0.0;

                float2 distortOffset = 0;
                float distortCustom = lerp(1.0, i.custom1.z, _UseCDDistort);
                if (_UseDistortModule > 0.5)
                {
                    float2 duv = buildTextureUV(uv + flowOffset * _FlowMapAffectDistort, _DistortTex_ST, _DistortUsePolar, _DistortUseRotate, _DistortRotateAngle, _DistortRotateSpeed, _DistortUVCenterX, _DistortUVCenterY, time01);
                    if (_DistortUseFlow > 0.5) duv += float2(_DistortFlowX, _DistortFlowY) * _DistortFlowSpeed * time01;
                    duv = wrapTextureUV(duv, _DistortWrapModeX, _DistortWrapModeY);

                    float2 baseDistort = distortBWOffset(duv) * _DistortStrength * distortCustom * 2.0;
                    float2 heatOffset = 0;
                    if (_UseEdgeHeat > 0.5)
                    {
                        heatOffset = heatWaveOffset(uv, time01) * _HeatAffectMain;
                    }

                    distortOffset = baseDistort + heatOffset + radialWaveOffset;
                }

                float2 speedLineUV = screenUV + distortOffset * _SpeedLineAffectDistort;
                speedLine = speedLineValue(speedLineUV, time01);
                half4 speedLineTex = speedLineMainTex(speedLineUV, time01);
                half3 speedLineColorFromMain = applyVFXColorSystemToSpeedLine(speedLineTex, speedLine);

                float2 mainUV = buildTextureUV(uv + flowOffset * _FlowMapAffectMain + parallaxOff * _ParallaxAffectMain, _MainTex_ST, _MainUsePolar, _MainUseRotate, _MainRotateAngle, _MainRotateSpeed, _MainUVCenterX, _MainUVCenterY, time01) + distortOffset * _DistortAffectMain;
                if (_MainUseFlow > 0.5) mainUV += float2(_MainFlowX, _MainFlowY) * _MainFlowSpeed * time01;
                mainUV += lerp(float2(0, 0), i.custom1.xy, _UseCDMainOffset);
                mainUV = wrapTextureUV(mainUV, _MainWrapModeX, _MainWrapModeY);
                float2 mainUVBaseBeforeFlipbook = mainUV;
                mainUV = applyFlipbookUV(mainUV, _MainUseFlipbook, _MainFlipbookColumns, _MainFlipbookRows, _MainFlipbookSpeed, _MainFlipbookFrame, _MainFlipbookLoop, time01);
                half4 mainTex = SAMPLE_TEX2D_URP(_MainTex, sampler_MainTex, mainUV);
                if (_MainUseHueSplit > 0.5 && _MainHueSplitAmount > 0.00001)
                {
                    float2 splitDir = hueSplitOffset(_MainHueSplitAmount, _MainHueSplitAngle, _MainHueSplitSpeed, time01);
                    float2 mainUVR = wrapTextureUV(mainUVBaseBeforeFlipbook + splitDir, _MainWrapModeX, _MainWrapModeY);
                    float2 mainUVB = wrapTextureUV(mainUVBaseBeforeFlipbook - splitDir, _MainWrapModeX, _MainWrapModeY);
                    mainUVR = applyFlipbookUV(mainUVR, _MainUseFlipbook, _MainFlipbookColumns, _MainFlipbookRows, _MainFlipbookSpeed, _MainFlipbookFrame, _MainFlipbookLoop, time01);
                    mainUVB = applyFlipbookUV(mainUVB, _MainUseFlipbook, _MainFlipbookColumns, _MainFlipbookRows, _MainFlipbookSpeed, _MainFlipbookFrame, _MainFlipbookLoop, time01);
                    mainTex.r = SAMPLE_TEX2D_URP(_MainTex, sampler_MainTex, mainUVR).r;
                    mainTex.b = SAMPLE_TEX2D_URP(_MainTex, sampler_MainTex, mainUVB).b;
                }

                float mainRGB = dot(mainTex.rgb, float3(0.333333, 0.333333, 0.333333));
                float mainA = saturate(pow(saturate(mainTex.a), max(_AlphaPower, 0.0001)));
                float mainBW = sourceShape(mainRGB, mainA);
                mainBW = pow(saturate(contrast01(mainBW, _MainContrast)), max(_MainPower, 0.0001));
                float shape = lerp(1.0, mainBW, _UseMainLayer);

                half3 subColorAdd = 0;
                float subDebug = 0;
                if (_UseSubLayer > 0.5)
                {
                    float2 suv = buildTextureUV(uv + flowOffset * _FlowMapAffectSub + parallaxOff * _ParallaxAffectSub, _SubTex_ST, _SubUsePolar, _SubUseRotate, _SubRotateAngle, _SubRotateSpeed, _SubUVCenterX, _SubUVCenterY, time01) + distortOffset;
                    if (_SubUseFlow > 0.5) suv += float2(_SubFlowX, _SubFlowY) * _SubFlowSpeed * time01;
                    suv = wrapTextureUV(suv, _SubWrapModeX, _SubWrapModeY);
                    half4 subTex = SAMPLE_TEX2D_URP(_SubTex, sampler_SubTex, suv);
                    if (_SubUseHueSplit > 0.5 && _SubHueSplitAmount > 0.00001)
                    {
                        float2 subSplitDir = hueSplitOffset(_SubHueSplitAmount, _SubHueSplitAngle, _SubHueSplitSpeed, time01);
                        float2 suvR = wrapTextureUV(suv + subSplitDir, _SubWrapModeX, _SubWrapModeY);
                        float2 suvB = wrapTextureUV(suv - subSplitDir, _SubWrapModeX, _SubWrapModeY);
                        subTex.r = SAMPLE_TEX2D_URP(_SubTex, sampler_SubTex, suvR).r;
                        subTex.b = SAMPLE_TEX2D_URP(_SubTex, sampler_SubTex, suvB).b;
                    }
                    float subLum = dot(subTex.rgb, float3(0.333333, 0.333333, 0.333333));
                    float subBW = pow(max(contrast01(subLum, _SubContrast), 0.0001), _SubPower) * _SubStrength;
                    float subMaskForColor = lerp(subTex.a, saturate(max(max(subTex.r, subTex.g), subTex.b)) * subTex.a, _SubRemoveBlack);
                    subColorAdd = subTex.rgb * _SubColor.rgb * (1.0 + _SubColorIntensity) * _SubColorStrength * subMaskForColor;
                    subDebug = subBW;
                    if (_SubBlendMode < 0.5) shape = saturate(shape + subBW);
                    else if (_SubBlendMode < 1.5) shape = saturate(shape * subBW);
                    else if (_SubBlendMode < 2.5) shape = lerp(shape, subBW, saturate(subBW));
                    else shape = saturate(max(shape, subBW));
                }

                float2 maskUV = buildTextureUV(uv + parallaxOff * _ParallaxAffectMask, _MaskTex_ST, _MaskUsePolar, _MaskUseRotate, _MaskRotateAngle, _MaskRotateSpeed, _MaskUVCenterX, _MaskUVCenterY, time01) + distortOffset * _DistortAffectMask;
                if (_MaskUseFlow > 0.5) maskUV += float2(_MaskFlowX, _MaskFlowY) * _MaskFlowSpeed * time01;
                maskUV += lerp(float2(0, 0), i.custom2.xy, _UseCDMaskOffset);
                maskUV = wrapTextureUV(maskUV, _MaskWrapModeX, _MaskWrapModeY);
                float maskValue = 1.0;

                if (_UseMaskLayer > 0.5)
                {
                    maskValue = pow(max(contrast01(sampleBW_URP(TEXTURE2D_ARGS(_MaskTex, sampler_MaskTex), maskUV), _MaskContrast), 0.0001), _MaskPower);
                    maskValue = lerp(maskValue, 1.0 - maskValue, _MaskInvert);
                }

                float auxMaskValue = 1.0;
                if (_UseAuxMaskLayer > 0.5)
                {
                    float2 auxUV = buildTextureUV(uv, _AuxMaskTex_ST, _AuxMaskUsePolar, _AuxMaskUseRotate, _AuxMaskRotateAngle, _AuxMaskRotateSpeed, _AuxMaskUVCenterX, _AuxMaskUVCenterY, time01) + distortOffset * _AuxMaskAffectDistort;
                    if (_AuxMaskUseFlow > 0.5) auxUV += float2(_AuxMaskFlowX, _AuxMaskFlowY) * _AuxMaskFlowSpeed * time01;
                    auxUV = wrapTextureUV(auxUV, _AuxMaskWrapModeX, _AuxMaskWrapModeY);
                    auxMaskValue = pow(max(contrast01(channelValue(SAMPLE_TEX2D_URP(_AuxMaskTex, sampler_AuxMaskTex, auxUV), _AuxMaskChannel), _AuxMaskContrast), 0.0001), _AuxMaskPower);
                    auxMaskValue = lerp(auxMaskValue, 1.0 - auxMaskValue, _AuxMaskInvert);
                }

                float dissolveAmount = lerp(_DissolveAmount, i.custom2.z, _UseCDDissolve);
                dissolveAmount = applyDissolveCurve(dissolveAmount);
                float dissolveNoise = 1.0;
                float visible = 1.0;
                float dissolveEdge = 0.0;
                float dissolveOuterEdge = 0.0;

                if (_UseDissolveModule > 0.5)
                {
                    float2 disUV = buildTextureUV(uv + flowOffset * _FlowMapAffectDissolve + parallaxOff * _ParallaxAffectDissolve, _DissolveTex_ST, _DissolveUsePolar, _DissolveUseRotate, _DissolveRotateAngle, _DissolveRotateSpeed, _DissolveUVCenterX, _DissolveUVCenterY, time01) + distortOffset * _DistortAffectDissolve;
                    if (_DissolveUseFlow > 0.5) disUV += float2(_DissolveFlowX, _DissolveFlowY) * _DissolveFlowSpeed * time01;
                    if (_UseCDDissolveOffset > 0.5)
                    {
                        float2 cdDisOffset = (_CDDissolveOffsetAxis < 0.5) ? float2(i.custom1.w, 0) : float2(0, i.custom1.w);
                        disUV += cdDisOffset;
                    }
                    disUV = wrapTextureUV(disUV, _DissolveWrapModeX, _DissolveWrapModeY);
                    dissolveNoise = contrast01(sampleBW_URP(TEXTURE2D_ARGS(_DissolveTex, sampler_DissolveTex), disUV), _DissolveContrast);
                    dissolveNoise = lerp(dissolveNoise, dissolveNoise * maskValue, _MaskAffectDissolve * _UseMaskLayer);
                    dissolveNoise = lerp(dissolveNoise, dissolveNoise * auxMaskValue, _AuxMaskAffectDissolve * _UseAuxMaskLayer);

                    if (_UseDirectionDissolve > 0.5)
                    {
                        float dir = directionValue(uv);
                        dissolveNoise = lerp(dissolveNoise, lerp(dir, dissolveNoise, _DirectionNoiseBlend), _DirectionStrength);
                    }

                    if (_DissolveHardEdge > 0.5)
                    {
                        visible = step(dissolveAmount, dissolveNoise);
                        float disDelta = abs(dissolveNoise - dissolveAmount);
                        dissolveEdge = 1.0 - step(max(_DissolveEdgeWidth, 0.0001), disDelta);
                        dissolveOuterEdge = 1.0 - step(max(_DissolveOuterEdgeWidth, 0.0001), disDelta);
                    }
                    else
                    {
                        visible = smoothstep(dissolveAmount - _DissolveSoftness, dissolveAmount + _DissolveSoftness, dissolveNoise);
                        float disDelta = abs(dissolveNoise - dissolveAmount);
                        dissolveEdge = 1.0 - smoothstep(0.0, max(_DissolveEdgeWidth, 0.0001), disDelta);
                        dissolveOuterEdge = 1.0 - smoothstep(0.0, max(_DissolveOuterEdgeWidth, 0.0001), disDelta);
                    }
                    dissolveOuterEdge = saturate(dissolveOuterEdge - dissolveEdge) * visible;
                    dissolveEdge *= visible;

                    if (dissolveAmount >= 0.999)
                    {
                        visible = 0.0;
                        dissolveEdge = 0.0;
                        dissolveOuterEdge = 0.0;
                    }
                    else if (dissolveAmount <= 0.001)
                    {
                        visible = 1.0;
                        dissolveEdge = 0.0;
                        dissolveOuterEdge = 0.0;
                    }
                }

                if (_UseLayerDissolve > 0.5)
                {
                    float brightMask = smoothstep(_ColorSplit2 - _ColorSoftness, _ColorSplit2 + _ColorSoftness, shape);
                    float midMask = smoothstep(_ColorSplit1 - _ColorSoftness, _ColorSplit1 + _ColorSoftness, shape) * (1.0 - brightMask);
                    float darkMask = 1.0 - saturate(brightMask + midMask);
                    float bVis = smoothstep((dissolveAmount / max(_Layer1End, 0.001)) - _LayerDissolveSoftness, (dissolveAmount / max(_Layer1End, 0.001)) + _LayerDissolveSoftness, dissolveNoise);
                    float mVis = smoothstep(((dissolveAmount - 0.12) / max(_Layer2End - 0.12, 0.001)) - _LayerDissolveSoftness, ((dissolveAmount - 0.12) / max(_Layer2End - 0.12, 0.001)) + _LayerDissolveSoftness, dissolveNoise);
                    float dVis = smoothstep(((dissolveAmount - _Layer3Start) / max(1.0 - _Layer3Start, 0.001)) - _LayerDissolveSoftness, ((dissolveAmount - _Layer3Start) / max(1.0 - _Layer3Start, 0.001)) + _LayerDissolveSoftness, dissolveNoise);
                    visible = saturate(brightMask * bVis + midMask * mVis + darkMask * dVis);
                }

                float trailVisibleFinal = 1.0;
                if (_UseCDTrailDissolve > 0.5)
                {
                    float trailAmount = saturate(dissolveAmount);
                    float trailCoord = saturate(i.uv.x);

                    float trailCutSoft = smoothstep(trailAmount - _DissolveSoftness, trailAmount + _DissolveSoftness, trailCoord);
                    float trailCutHard = step(trailAmount, trailCoord);
                    float trailCut = lerp(trailCutSoft, trailCutHard, _DissolveHardEdge);

                    float trailGlobalFade = 1.0 - smoothstep(0.0, 1.0, trailAmount);
                    trailVisibleFinal = saturate(trailCut * trailGlobalFade);

                    if (trailAmount <= 0.001) trailVisibleFinal = 1.0;
                    if (trailAmount >= 0.999) trailVisibleFinal = 0.0;

                    visible *= trailVisibleFinal;
                    dissolveEdge *= trailVisibleFinal;
                    dissolveOuterEdge *= trailVisibleFinal;
                }

                speedLine *= lerp(1.0, visible, _SpeedLineAffectDissolve);

                half3 col = _SingleColor.rgb;
                if (_UseThreeColor > 0.5)
                {
                    float mid = smoothstep(_ColorSplit1 - _ColorSoftness, _ColorSplit1 + _ColorSoftness, shape);
                    float hot = smoothstep(_ColorSplit2 - _ColorSoftness, _ColorSplit2 + _ColorSoftness, shape);
                    col = lerp(_ColorA.rgb, _ColorB.rgb, mid);
                    col = lerp(col, _ColorC.rgb, hot);
                }

                col = lerp(col, col * mainTex.rgb, _MainColorMix);
                col += subColorAdd;

                if (_UseRampModule > 0.5)
                {
                    float2 rampUV = buildTextureUV(uv, _RampTex_ST, _RampUsePolar, _RampUseRotate, _RampRotateAngle, _RampRotateSpeed, _RampUVCenterX, _RampUVCenterY, time01);
                    if (_RampUseFlow > 0.5) rampUV += float2(_RampFlowX, _RampFlowY) * _RampFlowSpeed * time01;
                    rampUV = wrapTextureUV(rampUV, _RampWrapModeX, _RampWrapModeY);
                    half3 rampCol = SAMPLE_TEX2D_URP(_RampTex, sampler_RampTex, rampUV).rgb;
                    float rampLum = dot(rampCol, half3(0.333333, 0.333333, 0.333333));
                    float rampMask = saturate(contrast01(rampLum, _RampContrast) + _RampOffset);
                    rampCol *= rampMask;

                    if (_RampBlendMode < 0.5) col = lerp(col, rampCol, _RampStrength);
                    else if (_RampBlendMode < 1.5) col = lerp(col, col + rampCol, _RampStrength);
                    else if (_RampBlendMode < 2.5) col = lerp(col, col * rampCol, _RampStrength);
                    else col = lerp(col, max(col, rampCol), _RampStrength);
                }

                col = lerp(col, col * maskValue, _MaskAffectColor * _UseMaskLayer);
                col = lerp(col, col * auxMaskValue, _AuxMaskAffectColor * _UseAuxMaskLayer);

                float3 V = normalize(GetWorldSpaceViewDir(i.worldPos));
                float3 N = normalize(i.worldNormal);
                float fresnel = 0;
                float fresnel2 = 0;
                float fresnelEdgeFade = 1.0;
                float fresnelAlphaMask = 1.0;
                float frontFaceMask = lerp(1.0, step(0.0, facing), _UseFresnelModule * _FresnelForceHollow * _FresnelHideBackface * (1.0 - step(0.5, _FresnelInvert)));

                if (_UseFresnelModule > 0.5)
                {
                    float ndv = saturate(dot(V, N));
                    float rimRaw = saturate(1.0 - ndv);
                    float rimMask = smoothstep(saturate(1.0 - _FresnelThickness), 1.0, rimRaw);

                    float fresnelCustom = 1.0;
                    float fresnelNoise = 1.0;
                    if (_FresnelUseNoise > 0.5)
                    {
                        float fn = fbm2d(uv * _FresnelNoiseScale + time01 * _FresnelNoiseSpeed);
                        fresnelNoise = lerp(1.0, lerp(0.55, 1.45, fn), _FresnelNoiseStrength);
                    }

                    if (_FresnelInvert < 0.5)
                    {
                        float rim = pow(saturate(rimMask), max(_FresnelPower, 0.0001));
                        float hollowMask = pow(saturate(rimMask), max(_FresnelHollowPower, 0.0001));
                        hollowMask = saturate((hollowMask - _FresnelHollowMin) / max(1.0 - _FresnelHollowMin, 0.0001));
                        fresnelAlphaMask = lerp(1.0, hollowMask, _FresnelForceHollow) * frontFaceMask;

                        fresnel = saturate(rim) * _FresnelIntensity * _FresnelBrightness * fresnelCustom * fresnelNoise;

                        if (_UseSecondFresnel > 0.5)
                        {
                            float rimMask2 = smoothstep(saturate(1.0 - _FresnelSecondThickness), 1.0, rimRaw);
                            fresnel2 = pow(saturate(rimMask2), max(_FresnelSecondPower, 0.0001)) * _FresnelSecondIntensity * _FresnelSecondBrightness * fresnelCustom * fresnelNoise;
                        }
                    }
                    else
                    {
                        fresnelAlphaMask = saturate(1.0 - rimMask);
                        float rimFade = saturate(rimMask * _FresnelIntensity * _FresnelBrightness + _FresnelBias);
                        fresnelEdgeFade = saturate(1.0 - rimFade);
                        fresnel = 0;
                        fresnel2 = 0;
                    }

                    fresnel *= lerp(1.0, maskValue, _MaskAffectFresnel * _UseMaskLayer);
                    fresnel2 *= lerp(1.0, maskValue, _MaskAffectFresnel * _UseMaskLayer);
                    fresnel *= lerp(1.0, auxMaskValue, _AuxMaskAffectFresnel * _UseAuxMaskLayer);
                    fresnel2 *= lerp(1.0, auxMaskValue, _AuxMaskAffectFresnel * _UseAuxMaskLayer);

                    if (_DissolveDistortAffectFresnel > 0.5)
                    {
                        float disInfluence = lerp(0.45, 1.45, dissolveNoise);
                        fresnel *= disInfluence;
                        fresnel2 *= disInfluence;
                    }

                    if (_DistortAffectFresnel > 0.5)
                    {
                        float distortInfluence = 1.0 + saturate(length(distortOffset) * 18.0);
                        fresnel *= distortInfluence;
                        fresnel2 *= distortInfluence;
                    }
                }

                float edge = 0;
                if (_UseEdgeModule > 0.5)
                {
                    float alphaEdge = 1.0 - smoothstep(_EdgeWidth, _EdgeWidth + _EdgeSoftness, abs(shape - 0.5));
                    edge = saturate(alphaEdge * _EdgeIntensity);
                    if (_UseEdgeHeat > 0.5)
                    {
                        float heat = fbm2d(uv * _EdgeHeatScale + time01 * _EdgeHeatSpeed);
                        edge *= 1.0 + heat * _EdgeHeatStrength;
                    }
                }

                float alphaMask = 1.0;
                if (_UseAlphaModule > 0.5)
                {
                    alphaMask *= lerp(1.0, mainA, _UseMainAlpha);
                    alphaMask *= quadMask(uv);
                }

                alphaMask *= visible;
                alphaMask *= lerp(1.0, maskValue, _MaskAffectAlpha * _UseMaskLayer);
                alphaMask *= lerp(1.0, auxMaskValue, _AuxMaskAffectAlpha * _UseAuxMaskLayer);
                alphaMask *= lerp(1.0, radialWave, _RadialWaveAffectAlpha * _UseRadialWave);
                alphaMask *= lerp(1.0, fresnelAlphaMask, _UseFresnelModule);

                float baseAlpha = shape * alphaMask;
                float addAlpha = ((fresnel * _FresnelAffectAlpha + fresnel2 * _FresnelSecondAffectAlpha) * visible * alphaMask + (edge * _EdgeAffectAlpha + (dissolveEdge * _DissolveEdgeColor.a + dissolveOuterEdge * _DissolveOuterEdgeColor.a) * _DissolveEdgeAffectAlpha) * alphaMask);
                float particleAlpha = lerp(1.0, i.color.a, saturate(_UseParticleAlpha * _ParticleAlphaStrength));
                float alpha = saturate((baseAlpha + addAlpha) * _Opacity * particleAlpha * fresnelEdgeFade);
                alpha *= lerp(1.0, trailVisibleFinal, _UseCDTrailDissolve);

                float speedLineAlpha = saturate(speedLine * _SpeedLineAlpha * _Opacity * particleAlpha);
                alpha = lerp(alpha, speedLineAlpha, _UseSpeedLine);

                float fresnelShellEnable = _UseFresnelModule * (1.0 - step(0.5, _FresnelInvert)) * _FresnelForceHollow;
                float fresnelShellAlpha = saturate(fresnelAlphaMask * _Opacity * particleAlpha);
                alpha = lerp(alpha, fresnelShellAlpha, fresnelShellEnable);

                if (_UseCameraDistanceFade > 0.5)
                {
                    float camDist = distance(_WorldSpaceCameraPos.xyz, i.worldPos);
                    float nearRange = max(_CameraNearFadeEnd - _CameraNearFadeStart, 0.0001);
                    float farRange = max(_CameraFarFadeEnd - _CameraFarFadeStart, 0.0001);
                    float nearFade = (_CameraNearFadeEnd <= _CameraNearFadeStart) ? 1.0 : saturate((camDist - _CameraNearFadeStart) / nearRange);
                    float farFade = (_CameraFarFadeEnd <= _CameraFarFadeStart) ? 1.0 : saturate(1.0 - (camDist - _CameraFarFadeStart) / farRange);
                    alpha *= nearFade * farFade;
                }

                if (_UseSoftParticles > 0.5 || _UseDepthIntersectionFade > 0.5)
                {
                    float rawDepth = SampleSceneDepth(screenUV);
                    float sceneEyeDepth = LinearEyeDepth(rawDepth, _ZBufferParams);
                    float depthDiff = sceneEyeDepth - i.eyeDepth;

                    if (_UseSoftParticles > 0.5)
                    {
                        alpha *= saturate(depthDiff / max(_SoftParticleDistance, 0.0001));
                    }

                    if (_UseDepthIntersectionFade > 0.5)
                    {
                        alpha *= saturate(depthDiff / max(_DepthIntersectionDistance, 0.0001));
                    }
                }

                half3 particleColor = lerp(half3(1, 1, 1), i.color.rgb, saturate(_UseParticleColor * _ParticleColorStrength));

                half3 edgeColorFinal = _EdgeOnlyColor.rgb;
                if (_UseEdgeRamp > 0.5)
                {
                    float2 eruv = buildTextureUV(float2(saturate(edge), 0.5), _EdgeRampTex_ST, _EdgeRampUsePolar, _EdgeRampUseRotate, _EdgeRampRotateAngle, _EdgeRampRotateSpeed, _EdgeRampUVCenterX, _EdgeRampUVCenterY, time01);
                    eruv = wrapTextureUV(eruv, _EdgeRampWrapModeX, _EdgeRampWrapModeY);
                    edgeColorFinal = lerp(edgeColorFinal, SAMPLE_TEX2D_URP(_EdgeRampTex, sampler_EdgeRampTex, eruv).rgb, _EdgeRampStrength);
                }

                half3 fresnelColorFinal = _FresnelColor.rgb;
                if (_UseFresnelRamp > 0.5)
                {
                    float2 fruv = buildTextureUV(float2(saturate(fresnel + fresnel2), 0.5), _FresnelRampTex_ST, _FresnelRampUsePolar, _FresnelRampUseRotate, _FresnelRampRotateAngle, _FresnelRampRotateSpeed, _FresnelRampUVCenterX, _FresnelRampUVCenterY, time01);
                    fruv = wrapTextureUV(fruv, _FresnelRampWrapModeX, _FresnelRampWrapModeY);
                    fresnelColorFinal = lerp(fresnelColorFinal, SAMPLE_TEX2D_URP(_FresnelRampTex, sampler_FresnelRampTex, fruv).rgb, _FresnelRampStrength);
                }

                edgeColorFinal *= lerp(half3(1, 1, 1), particleColor, _ParticleColorAffectEdge);
                fresnelColorFinal *= lerp(half3(1, 1, 1), particleColor, _ParticleColorAffectFresnel);

                float3 finalColor = col;
                finalColor += edgeColorFinal * edge * _EdgeBrightness;
                finalColor += _RadialWaveColor.rgb * radialWave * _RadialWaveIntensity * _RadialWaveColor.a * _UseRadialWave;

                float3 speedLineOnlyColor = speedLineColorFromMain * speedLine * _SpeedLineIntensity;

                float innerEdgeShow = saturate(dissolveEdge * _DissolveEdgeIntensity * _DissolveEdgeColor.a);
                float outerEdgeShow = saturate(dissolveOuterEdge * _DissolveOuterEdgeIntensity * _DissolveOuterEdgeColor.a);
                finalColor = lerp(finalColor, _DissolveOuterEdgeColor.rgb, outerEdgeShow);
                finalColor = lerp(finalColor, _DissolveEdgeColor.rgb, innerEdgeShow);

                finalColor += fresnelColorFinal * fresnel;
                finalColor += _FresnelSecondColor.rgb * fresnel2;

                float3 fresnelShellColor = (fresnelColorFinal * fresnel + _FresnelSecondColor.rgb * fresnel2) * fresnelAlphaMask;
                finalColor = lerp(finalColor, fresnelShellColor, fresnelShellEnable);

                finalColor *= lerp(1.0, fresnelAlphaMask, _UseFresnelModule * _FresnelForceHollow);
                finalColor = lerp(finalColor, speedLineOnlyColor, _UseSpeedLine);

                finalColor *= (1.0 + _EmissionIntensity) * particleColor;
                finalColor = applyColorAdjust(finalColor, time01);

                float finalHollowMask = lerp(1.0, fresnelAlphaMask, _UseFresnelModule * _FresnelForceHollow);
                finalColor *= finalHollowMask;
                alpha *= finalHollowMask;

                if (_DebugMode > 0.5 && _DebugMode < 1.5) return half4(mainTex.rgb, 1);
                if (_DebugMode > 1.5 && _DebugMode < 2.5) return half4(mainA.xxx, 1);
                if (_DebugMode > 2.5 && _DebugMode < 3.5) return half4(mainBW.xxx, 1);
                if (_DebugMode > 3.5 && _DebugMode < 4.5) return half4(subDebug.xxx, 1);
                if (_DebugMode > 4.5 && _DebugMode < 5.5) return half4(maskValue.xxx, 1);
                if (_DebugMode > 5.5 && _DebugMode < 6.5) return half4(dissolveNoise.xxx, 1);
                if (_DebugMode > 6.5 && _DebugMode < 7.5) return half4(saturate(dissolveEdge + dissolveOuterEdge).xxx, 1);
                if (_DebugMode > 7.5 && _DebugMode < 8.5) return half4(alpha.xxx, 1);
                if (_DebugMode > 8.5 && _DebugMode < 9.5) return half4(edge.xxx, 1);
                if (_DebugMode > 9.5 && _DebugMode < 10.5) return half4(saturate(fresnel + fresnel2).xxx, 1);
                if (_DebugMode > 10.5 && _DebugMode < 11.5) return half4(saturate(length(distortOffset) * 10.0).xxx, 1);
                if (_DebugMode > 11.5 && _DebugMode < 12.5)
                {
                    float2 vtduv = buildTextureUV(uv, _VertexTex_ST, _VertexUsePolar, _VertexUseRotate, _VertexRotateAngle, _VertexRotateSpeed, _VertexUVCenterX, _VertexUVCenterY, time01);
                    vtduv = wrapTextureUV(vtduv, _VertexWrapModeX, _VertexWrapModeY);
                    return half4(sampleBW_URP(TEXTURE2D_ARGS(_VertexTex, sampler_VertexTex), vtduv).xxx, 1);
                }

                if (_AlphaClipEnable > 0.5 && _UseAlphaModule > 0.5) clip(alpha - _AlphaClip);

                if (_OutputMode > 0.5 && _OutputMode < 1.5) return half4(alpha.xxx, 1);
                if (_OutputMode > 1.5 && _OutputMode < 2.5) return half4(distortOffset * 0.5 + 0.5, 0, 1);
                if (_OutputMode > 2.5 && _OutputMode < 3.5) return half4(maskValue.xxx, 1);

                return half4(finalColor, alpha);
            }
            ENDHLSL
        }
    }

    Fallback Off
    CustomEditor "AruiShader10LayoutSafeGUI"
}