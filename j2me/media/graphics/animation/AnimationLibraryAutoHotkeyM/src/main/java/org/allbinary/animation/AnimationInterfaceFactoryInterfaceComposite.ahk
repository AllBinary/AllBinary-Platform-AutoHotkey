; Generated Code Do Not Modify
; package org.allbinary.animation

class AnimationInterfaceFactoryInterfaceComposite extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_animationInterfaceFactoryInterfaceArray := JNull

    initFields_AnimationInterfaceFactoryInterfaceComposite() {
    }
    jinit_AnimationInterfaceFactoryInterfaceComposite_1(l_basicAnimationInterfaceFactoryInterfaceArray) {
        this.jinit_JObject_0()
        this.initFields_AnimationInterfaceFactoryInterfaceComposite()
        this.f_animationInterfaceFactoryInterfaceArray := l_basicAnimationInterfaceFactoryInterfaceArray
        return this
    }
    getInstance_1(l_instanceId) {
        return NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    }
    getAnimationInterfaceFactoryInterfaceArray_0() {
        return this.f_animationInterfaceFactoryInterfaceArray
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


