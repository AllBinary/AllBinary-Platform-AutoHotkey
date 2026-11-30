; Generated Code Do Not Modify
; package org.allbinary.animation

class NullRotationAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "
    f_NULL_ROTATION_ANIMATION_ARRAY := JNull
    f_NULL_ANIMATION := JNull
    static f_NULL_ROTATION_ANIMATION_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "NullRotationAnimationFactory")
            return
        NullRotationAnimationFactory.f_NULL_ROTATION_ANIMATION_FACTORY := NullRotationAnimationFactory().jinit_NullRotationAnimationFactory_0()
    }

    initFields_NullRotationAnimationFactory() {
        this.f_NULL_ROTATION_ANIMATION_ARRAY := JR.newArray(0, JNull)
        this.f_NULL_ANIMATION := NullRotationAnimation2().jinit_NullRotationAnimation2_0()
    }
    jinit_NullRotationAnimationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NullRotationAnimationFactory()
        return this
    }
    static getFactoryInstance_0() {
        return NullRotationAnimationFactory.f_NULL_ROTATION_ANIMATION_FACTORY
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


