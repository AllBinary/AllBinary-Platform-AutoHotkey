; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class SimultaneousCompoundIndexedAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory {

    initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory() {
    }
    jinit_SimultaneousCompoundIndexedAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory) {
        this.jinit_CompoundAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory)
        this.initFields_SimultaneousCompoundIndexedAnimationInterfaceFactory()
        return this
    }
    createArray_1(l_size) {
        return JR.newArray(l_size, JNull)
    }
    createAnimation_1(l_animationArray) {
        return SimultaneousCompoundIndexedAnimation().jinit_SimultaneousCompoundIndexedAnimation_2(l_animationArray, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
}


