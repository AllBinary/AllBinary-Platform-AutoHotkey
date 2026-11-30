; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class AutoCompoundRotationAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory {

    initFields_AutoCompoundRotationAnimationInterfaceFactory() {
    }
    jinit_AutoCompoundRotationAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory) {
        this.jinit_CompoundAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory)
        this.initFields_AutoCompoundRotationAnimationInterfaceFactory()
        return this
    }
    createArray_1(l_size) {
        return JR.newArray(l_size, JNull)
    }
    createAnimation_1(l_animationInterfaceArray) {
        return AutoCompoundRotationAnimation().jinit_AutoCompoundRotationAnimation_2(l_animationInterfaceArray, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
}


