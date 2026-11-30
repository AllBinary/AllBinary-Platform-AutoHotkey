; Generated Code Do Not Modify
; package org.allbinary.animation

class NullIndexedAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "
    f_NULL_ANIMATION := JNull
    static f_NULL_INDEXED_ANIMATION_ARRAY := JNull
    static f_NULL_INDEXED_ANIMATION_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "NullIndexedAnimationFactory")
            return
        NullIndexedAnimationFactory.f_NULL_INDEXED_ANIMATION_ARRAY := JR.newArray(0, JNull)
        NullIndexedAnimationFactory.f_NULL_INDEXED_ANIMATION_FACTORY := NullIndexedAnimationFactory().jinit_NullIndexedAnimationFactory_0()
    }

    initFields_NullIndexedAnimationFactory() {
        this.f_NULL_ANIMATION := NullIndexedAnimationInner().jinit_NullIndexedAnimationInner_0()
    }
    jinit_NullIndexedAnimationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NullIndexedAnimationFactory()
        return this
    }
    static getFactoryInstance_0() {
        return NullIndexedAnimationFactory.f_NULL_INDEXED_ANIMATION_FACTORY
    }
    getInstance_1(l_instanceId) {
        return this.f_NULL_ANIMATION
    }
    getInstanceAnimation_1(l_animationInterface) {
        return this.f_NULL_ANIMATION
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


