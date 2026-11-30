; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class SimultaneousCompoundRotationAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory {

    initFields_SimultaneousCompoundRotationAnimationInterfaceFactory() {
    }
    jinit_SimultaneousCompoundRotationAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory) {
        this.jinit_CompoundAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory)
        this.initFields_SimultaneousCompoundRotationAnimationInterfaceFactory()
        if ((JR.eq(l_animationBehaviorFactory, AnimationBehaviorFactory.getInstance_0()))) {
            ForcedLogUtil.log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
        return this
    }
    createArray_1(l_size) {
        return JR.newArray(l_size, JNull)
    }
    createAnimation_1(l_animationInterfaceArray) {
        return SimultaneousCompoundRotationAnimation().jinit_SimultaneousCompoundRotationAnimation_2(l_animationInterfaceArray, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
}


