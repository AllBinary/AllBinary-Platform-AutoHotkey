; Generated Code Do Not Modify
; package org.allbinary.animation.image

class ImageArrayAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_dx := 0
    f_dy := 0
    f_imageArray := JNull
    f_animationBehaviorFactory := JNull

    initFields_ImageArrayAnimationFactory() {
        this.f_dx := 0
        this.f_dy := 0
    }
    jinit_ImageArrayAnimationFactory_4(l_imageArray, l_dx, l_dy, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_ImageArrayAnimationFactory()
        this.f_imageArray := l_imageArray
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        this.f_dx := l_dx
        this.f_dy := l_dy
        return this
    }
    getInstance_1(l_instanceId) {
        if (((this.f_dx != 0) || (this.f_dy != 0))) {
            return AdjustedImageArrayAnimation().jinit_AdjustedImageArrayAnimation_4(this.f_imageArray, this.f_dx, this.f_dy, this.f_animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            return ImageArrayAnimation().jinit_ImageArrayAnimation_2(this.f_imageArray, AnimationBehavior.getInstance_0())
        }
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


