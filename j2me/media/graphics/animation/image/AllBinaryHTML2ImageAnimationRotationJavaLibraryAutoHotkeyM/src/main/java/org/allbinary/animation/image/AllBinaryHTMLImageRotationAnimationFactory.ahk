; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AllBinaryHTMLImageRotationAnimationFactory extends BaseImageAnimationFactory {
    f_angleIncrement := 0

    initFields_AllBinaryHTMLImageRotationAnimationFactory() {
    }
    static createFactoryADXY_7(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory) {
        l_htmlImageRotationAnimationFactory := AllBinaryHTMLImageRotationAnimationFactory().jinit_AllBinaryHTMLImageRotationAnimationFactory_5(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory)
        l_htmlImageRotationAnimationFactory.init_2(l_dx, l_dy)
        return l_htmlImageRotationAnimationFactory
    }
    jinit_AllBinaryHTMLImageRotationAnimationFactory_5(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory)
        this.initFields_AllBinaryHTMLImageRotationAnimationFactory()
        this.f_angleIncrement := l_angleIncrement
        return this
    }
    init_2(l_dx, l_dy) {
        this.f_animationFactoryInitializationVisitor.f_dx := l_dx
        this.f_animationFactoryInitializationVisitor.f_dy := l_dy
        this.f_animationFactoryInitializationVisitor.f_originalDx := l_dx
        this.f_animationFactoryInitializationVisitor.f_originalDy := l_dy
    }
    getInstance_1(l_instanceId) {
        l_scaledImage := this.f_animationFactoryImageScaleUtil.createImage_5(this.getImage_0(), this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        l_copyOfScaledImage := ImageCopyUtil.getInstance_0().createImage_1(l_scaledImage)
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            this.f_animationFactoryImageScaleUtil.processAdjust_1(this)
            return AllBinaryAdjustedHTMLImageRotationAnimation().jinit_AllBinaryAdjustedHTMLImageRotationAnimation_7(l_scaledImage, l_copyOfScaledImage, AngleInfo.getInstance_1(this.getAngleIncrement_0()), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return AllBinaryHTMLImageRotationAnimation().jinit_AllBinaryHTMLImageRotationAnimation_5(l_scaledImage, l_copyOfScaledImage, AngleInfo.getInstance_1(this.f_angleIncrement), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
    getAngleIncrement_0() {
        return this.f_angleIncrement
    }
}


