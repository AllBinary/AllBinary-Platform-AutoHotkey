; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AllBinaryAndroidImageRotationAnimationFactory extends BaseImageAnimationFactory {
    f_angleIncrement := 0
    f_resizeCanvasForRotation := false

    initFields_AllBinaryAndroidImageRotationAnimationFactory() {
    }
    static createFactory_4(l_image, l_width, l_height, l_animationBehaviorFactory) {
        return AllBinaryAndroidImageRotationAnimationFactory().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(l_image, l_width, l_height, JR.i16((JR.idiv(AngleFactory.getInstance_0().f_TOTAL_ANGLE, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))), l_animationBehaviorFactory, false)
    }
    static createFactoryA_5(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory) {
        return AllBinaryAndroidImageRotationAnimationFactory().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, false)
    }
    static createFactoryU_2(l_image, l_animationBehaviorFactory) {
        l_androidImageRotationAnimationFactory := AllBinaryAndroidImageRotationAnimationFactory().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(l_image, l_image.getWidth_0(), l_image.getHeight_0(), JR.i16((JR.idiv(AngleFactory.getInstance_0().f_TOTAL_ANGLE, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))), l_animationBehaviorFactory, false)
        l_androidImageRotationAnimationFactory.init_2(JR.i32(-(((l_image.getWidth_0() >> ((2) & 31))))), JR.i32(-(((l_image.getHeight_0() >> ((2) & 31))))))
        return l_androidImageRotationAnimationFactory
    }
    static createFactoryDXYU_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) {
        l_androidImageRotationAnimationFactory := AllBinaryAndroidImageRotationAnimationFactory().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(l_image, l_image.getWidth_0(), l_image.getHeight_0(), JR.i16((JR.idiv(AngleFactory.getInstance_0().f_TOTAL_ANGLE, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))), l_animationBehaviorFactory, false)
        l_androidImageRotationAnimationFactory.init_2(l_dx, l_dy)
        return l_androidImageRotationAnimationFactory
    }
    static createFactoryADXY_8(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation) {
        l_androidImageRotationAnimationFactory := AllBinaryAndroidImageRotationAnimationFactory().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation)
        l_androidImageRotationAnimationFactory.init_2(l_dx, l_dy)
        return l_androidImageRotationAnimationFactory
    }
    init_2(l_dx, l_dy) {
        this.f_animationFactoryInitializationVisitor.f_dx := l_dx
        this.f_animationFactoryInitializationVisitor.f_dy := l_dy
        this.f_animationFactoryInitializationVisitor.f_originalDx := l_dx
        this.f_animationFactoryInitializationVisitor.f_originalDy := l_dy
    }
    jinit_AllBinaryAndroidImageRotationAnimationFactory_6(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation) {
        this.jinit_BaseImageAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory)
        this.initFields_AllBinaryAndroidImageRotationAnimationFactory()
        this.f_angleIncrement := l_angleIncrement
        this.f_resizeCanvasForRotation := l_resizeCanvasForRotation
        return this
    }
    getCanvasImage_0() {
        l_features := Features.getInstance_0()
        if ((this.f_resizeCanvasForRotation && (!l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)))) {
            return ImageCopyUtil.getInstance_0().createImageScale_3(this.getImage_0(), JR.f32(1.44), false)
        } else {
            return this.getImage_0()
        }
    }
    getInstance_1(l_instanceId) {
        l_canvasImage := this.getCanvasImage_0()
        l_scaledImage := this.f_animationFactoryImageScaleUtil.createImage_5(l_canvasImage, this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        l_copyOfScaledImage := ImageCopyUtil.getInstance_0().createImage_1(l_scaledImage)
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            this.f_animationFactoryImageScaleUtil.processAdjust_1(this)
            return AllBinaryAdjustedAndroidImageRotationAnimation().jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7(l_scaledImage, l_copyOfScaledImage, AngleInfo.getInstance_1(this.f_angleIncrement), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return AllBinaryFlickerAndroidImageRotationAnimation().jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(l_scaledImage, l_copyOfScaledImage, AngleInfo.getInstance_1(this.f_angleIncrement), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
}


