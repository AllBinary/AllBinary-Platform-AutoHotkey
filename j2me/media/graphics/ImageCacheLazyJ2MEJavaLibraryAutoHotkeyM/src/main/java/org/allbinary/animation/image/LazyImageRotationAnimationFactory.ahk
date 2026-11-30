; Generated Code Do Not Modify
; package org.allbinary.animation.image

class LazyImageRotationAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_layoutIndex := 0
    f_animationInterfaceFactoryInterface := JNull
    f_scaleProperties := JNull

    initFields_LazyImageRotationAnimationFactory() {
        this.f_scaleProperties := ScaleProperties.f_instance
    }
    jinit_LazyImageRotationAnimationFactory_3(l_layoutIndex, l_associatedLazyAnimationId, l_animationInterfaceFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_LazyImageRotationAnimationFactory()
        this.f_layoutIndex := l_layoutIndex
        this.f_animationInterfaceFactoryInterface := l_animationInterfaceFactoryInterface
        ImageCacheFactory.getInstance_0().f_hasAnyLazyAnimationFactories := true
        if ((JR.eq(this.f_animationInterfaceFactoryInterface.f_animationBehaviorFactory, AnimationBehaviorFactory.getInstance_0()))) {
            ForcedLogUtil.log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
        return this
    }
    getInstance_1(l_instanceId) {
        if (this.f_animationInterfaceFactoryInterface.getImage_0().isReady_0()) {
            this.f_animationInterfaceFactoryInterface.setInitialScale_1(this.f_scaleProperties)
            return this.f_animationInterfaceFactoryInterface.getInstance_1(l_instanceId)
        } else {
            return LazyImageRotationAnimation().jinit_LazyImageRotationAnimation_5(this.f_layoutIndex, l_instanceId, this.f_scaleProperties, this.f_animationInterfaceFactoryInterface, this.f_animationInterfaceFactoryInterface.f_animationBehaviorFactory.getOrCreateInstance_0())
        }
    }
    setInitialScale_1(l_scaleProperties) {
        this.f_scaleProperties := l_scaleProperties
    }
}


