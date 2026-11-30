; Generated Code Do Not Modify
; package org.allbinary.animation.image

class RightToLeftImageAnimationFactory extends BaseImageAnimationFactory {

    initFields_RightToLeftImageAnimationFactory() {
    }
    jinit_RightToLeftImageAnimationFactory_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_image.getWidth_0(), l_image.getHeight_0(), l_dx, l_dy, l_animationBehaviorFactory)
        this.initFields_RightToLeftImageAnimationFactory()
        return this
    }
    getInstance_1(l_instanceId) {
        l_scaledImage := this.f_animationFactoryImageScaleUtil.createImage_5(this.getImage_0(), this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            this.f_animationFactoryImageScaleUtil.processAdjust_1(this)
            return AdjustedRightToLeftImageAnimation().jinit_AdjustedRightToLeftImageAnimation_4(l_scaledImage, this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return RightToLeftImageAnimation().jinit_RightToLeftImageAnimation_2(l_scaledImage, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
}


