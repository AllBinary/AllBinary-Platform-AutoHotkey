; Generated Code Do Not Modify
; package org.allbinary.animation

class BaseAnimationInterfaceFactoryInterfaceComposite extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_basicAnimationInterfaceFactoryInterfaceArray := JNull

    initFields_BaseAnimationInterfaceFactoryInterfaceComposite() {
    }
    jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(l_basicAnimationInterfaceFactoryInterfaceArray) {
        this.jinit_JObject_0()
        this.initFields_BaseAnimationInterfaceFactoryInterfaceComposite()
        this.f_basicAnimationInterfaceFactoryInterfaceArray := l_basicAnimationInterfaceFactoryInterfaceArray
        return this
    }
    getInstance_1(l_instanceId) {
        return NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    }
    getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return this.f_basicAnimationInterfaceFactoryInterfaceArray
    }
    setBasicAnimationInterfaceFactoryInterfaceArray_1(l_basicAnimationInterfaceFactoryInterfaceArray) {
        this.f_basicAnimationInterfaceFactoryInterfaceArray := l_basicAnimationInterfaceFactoryInterfaceArray
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


