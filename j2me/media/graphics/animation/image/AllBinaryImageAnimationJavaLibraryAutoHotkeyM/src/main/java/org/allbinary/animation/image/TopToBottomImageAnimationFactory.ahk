; Generated Code Do Not Modify
; package org.allbinary.animation.image

class TopToBottomImageAnimationFactory extends BaseImageAnimationFactory {

    initFields_TopToBottomImageAnimationFactory() {
    }
    jinit_TopToBottomImageAnimationFactory_3(l_image, l_sequenceArray, l_animationBehaviorFactory) {
        this.jinit_BaseImageAnimationFactory_7(l_image, l_sequenceArray, l_image.getWidth_0(), l_image.getHeight_0(), 0, 0, l_animationBehaviorFactory)
        this.initFields_TopToBottomImageAnimationFactory()
        return this
    }
    getInstance_1(l_instanceId) {
        l_scaledImage := this.f_animationFactoryImageScaleUtil.createImage_5(this.getImage_0(), this.f_animationFactoryInitializationVisitor.f_width, this.f_animationFactoryInitializationVisitor.f_height, this.f_scaleProperties.f_scaleWidth, this.f_scaleProperties.f_scaleHeight)
        return TopToBottomImageAnimation().jinit_TopToBottomImageAnimation_3(l_scaledImage, this.getSequenceArray_0(), this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
}


