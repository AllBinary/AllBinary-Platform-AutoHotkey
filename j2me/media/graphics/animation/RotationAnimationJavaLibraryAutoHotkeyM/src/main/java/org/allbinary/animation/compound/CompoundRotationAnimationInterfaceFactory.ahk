; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class CompoundRotationAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory {

    initFields_CompoundRotationAnimationInterfaceFactory() {
    }
    jinit_CompoundRotationAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory) {
        this.jinit_CompoundAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory)
        this.initFields_CompoundRotationAnimationInterfaceFactory()
        if ((JR.eq(l_animationBehaviorFactory, AnimationBehaviorFactory.getInstance_0()))) {
            ForcedLogUtil.log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
        return this
    }
    createArray_1(l_size) {
        return JR.newArray(l_size, JNull)
    }
    createAnimation_1(l_animationInterfaceArray) {
        return CompoundRotationAnimation().jinit_CompoundRotationAnimation_2(l_animationInterfaceArray, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
}


