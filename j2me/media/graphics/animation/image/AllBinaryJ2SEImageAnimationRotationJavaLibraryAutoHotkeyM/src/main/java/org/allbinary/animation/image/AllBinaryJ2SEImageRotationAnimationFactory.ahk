; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AllBinaryJ2SEImageRotationAnimationFactory extends BaseImageAnimationFactory {
    f_angleIncrementP := 0
    f_resizeCanvasForRotation := false

    initFields_AllBinaryJ2SEImageRotationAnimationFactory() {
    }
    static createDXY_8(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation) {
        l_imageRotationAnimationFactory := AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation)
        l_imageRotationAnimationFactory.f_animationFactoryInitializationVisitor.f_dx := l_dx
        l_imageRotationAnimationFactory.f_animationFactoryInitializationVisitor.f_dy := l_dy
        l_imageRotationAnimationFactory.f_animationFactoryInitializationVisitor.f_originalDx := l_dx
        l_imageRotationAnimationFactory.f_animationFactoryInitializationVisitor.f_originalDy := l_dy
        return l_imageRotationAnimationFactory
    }
    jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation) {
        this.jinit_BaseImageAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory)
        this.initFields_AllBinaryJ2SEImageRotationAnimationFactory()
        this.f_angleIncrementP := l_angleIncrement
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
        l_imageCopyUtil := ImageCopyUtil.getInstance_0()
        l_canvasImage := this.getCanvasImage_0()
        l_scaledImage := this.f_animationFactoryImageScaleUtil.createImage_5(l_canvasImage, this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        l_openGLUtil := OpenGLUtil.getInstance_0()
        l_scaledImage := l_openGLUtil.addImage_1(l_scaledImage)
        l_copyOfScaledImage := l_imageCopyUtil.createImageForRotation_1(l_scaledImage)
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            this.f_animationFactoryImageScaleUtil.processAdjust_1(this)
            return AllBinaryAdjustedJ2SEImageRotationAnimation().jinit_AllBinaryAdjustedJ2SEImageRotationAnimation_7(l_scaledImage, l_copyOfScaledImage, AngleInfo.getInstance_1(this.f_angleIncrementP), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return AllBinaryJ2SEImageRotationAnimation().jinit_AllBinaryJ2SEImageRotationAnimation_5(l_scaledImage, l_copyOfScaledImage, AngleInfo.getInstance_1(this.f_angleIncrementP), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
    getAngleIncrement_0() {
        return this.f_angleIncrementP
    }
}


