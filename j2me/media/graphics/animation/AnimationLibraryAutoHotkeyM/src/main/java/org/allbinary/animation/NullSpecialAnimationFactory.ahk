; Generated Code Do Not Modify
; package org.allbinary.animation

class NullSpecialAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "
    static f_NULL_SPECIAL_ANIMATION_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "NullSpecialAnimationFactory")
            return
        NullSpecialAnimationFactory.f_NULL_SPECIAL_ANIMATION_FACTORY := NullSpecialAnimationFactory().jinit_NullSpecialAnimationFactory_0()
    }

    initFields_NullSpecialAnimationFactory() {
    }
    jinit_NullSpecialAnimationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NullSpecialAnimationFactory()
        return this
    }
    static getFactoryInstance_0() {
        return NullSpecialAnimationFactory.f_NULL_SPECIAL_ANIMATION_FACTORY
    }
    getInstance_1(l_instanceId) {
        return SpecialAnimation.getInstance_0()
    }
    getInstanceAnimation_1(l_animationInterface) {
        return SpecialAnimation.getInstance_0()
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


