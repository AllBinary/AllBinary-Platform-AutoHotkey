; Generated Code Do Not Modify
; package org.allbinary.animation

class SingletonAnimationInterfaceFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "
    f_animationInterface := JNull

    initFields_SingletonAnimationInterfaceFactory() {
    }
    jinit_SingletonAnimationInterfaceFactory_1(l_animationInterface) {
        this.jinit_JObject_0()
        this.initFields_SingletonAnimationInterfaceFactory()
        this.f_animationInterface := l_animationInterface
        return this
    }
    getInstance_1(l_instanceId) {
        return this.f_animationInterface
    }
    getInstanceAnimation_1(l_animationInterface) {
        return this.f_animationInterface
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


