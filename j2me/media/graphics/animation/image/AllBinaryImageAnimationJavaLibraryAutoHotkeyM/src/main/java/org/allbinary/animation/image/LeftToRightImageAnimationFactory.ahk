; Generated Code Do Not Modify
; package org.allbinary.animation.image

class LeftToRightImageAnimationFactory extends BaseImageAnimationFactory {

    initFields_LeftToRightImageAnimationFactory() {
    }
    jinit_LeftToRightImageAnimationFactory_5(l_image, l_sequenceArray, l_dx, l_dy, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, l_sequenceArray, l_image.getWidth_0(), l_image.getHeight_0(), l_dx, l_dy, l_animationBehaviorFactory)
        this.initFields_LeftToRightImageAnimationFactory()
        return this
    }
    getInstance_1(l_instanceId) {
        l_scaledImage := this.f_animationFactoryImageScaleUtil.createImage_5(this.getImage_0(), this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            this.f_animationFactoryImageScaleUtil.processAdjust_1(this)
            return AdjustedLeftToRightImageAnimation().jinit_AdjustedLeftToRightImageAnimation_5(l_scaledImage, this.getSequenceArray_0(), this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return LeftToRightImageAnimation().jinit_LeftToRightImageAnimation_3(l_scaledImage, this.getSequenceArray_0(), this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
}


