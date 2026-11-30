; Generated Code Do Not Modify
; package org.allbinary.animation.image

class AllBinaryFlickerAndroidImageRotationAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_image := JNull
    f_angleIncrement := 0
    f_animationBehaviorFactory := JNull

    initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory() {
        this.f_image := NullImage.f_NULL_IMAGE
    }
    jinit_AllBinaryFlickerAndroidImageRotationAnimationFactory_5(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory()
        this.setImage_1(l_image)
        this.f_angleIncrement := l_angleIncrement
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        return this
    }
    getInstance_1(l_instanceId) {
        l_image := ImageCopyUtil.getInstance_0().createImage_1(this.getImage_0())
        return AllBinaryFlickerAndroidImageRotationAnimation().jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(this.getImage_0(), l_image, AngleInfo.getInstance_1(this.f_angleIncrement), AngleFactory.getInstance_0().f_TOTAL_ANGLE, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
    getAngleIncrement_0() {
        return this.f_angleIncrement
    }
    setImage_1(l_image) {
        this.f_image := l_image
    }
    getImage_0() {
        return this.f_image
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


