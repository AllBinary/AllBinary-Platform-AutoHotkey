; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageAnimationFactory extends BaseImageAnimationFactory {

    initFields_ImageAnimationFactory() {
    }
    static createFactory_1(l_image) {
        return ImageAnimationFactory().jinit_ImageAnimationFactory_6(l_image, l_image.getWidth_0(), l_image.getHeight_0(), 0, 0, AnimationBehaviorFactory.getInstance_0())
    }
    jinit_ImageAnimationFactory_6(l_image, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, PrimitiveIntUtil.getArrayInstance_0(), l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
        this.initFields_ImageAnimationFactory()
        return this
    }
    getInstance_1(l_instanceId) {
        l_scaledImage := this.f_animationFactoryImageScaleUtil.createImage_5(this.getImage_0(), this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        l_openGLUtil := OpenGLUtil.getInstance_0()
        l_scaledImage := l_openGLUtil.addImage_1(l_scaledImage)
        if (((this.f_animationFactoryInitializationVisitor.f_dx != 0) || (this.f_animationFactoryInitializationVisitor.f_dy != 0))) {
            this.f_animationFactoryImageScaleUtil.processAdjust_1(this)
            return AdjustedImageAnimation().jinit_AdjustedImageAnimation_4(l_scaledImage, this.f_animationFactoryInitializationVisitor.f_dx, this.f_animationFactoryInitializationVisitor.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return ImageAnimation().jinit_ImageAnimation_2(l_scaledImage, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
}


