; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class CompoundIndexedAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory {

    initFields_CompoundIndexedAnimationInterfaceFactory() {
    }
    jinit_CompoundIndexedAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory) {
        this.jinit_CompoundAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory)
        this.initFields_CompoundIndexedAnimationInterfaceFactory()
        return this
    }
    createArray_1(l_size) {
        return JR.newArray(l_size, JNull)
    }
    createAnimation_1(l_animationArray) {
        return CompoundIndexedAnimation().jinit_CompoundIndexedAnimation_2(l_animationArray, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
}


