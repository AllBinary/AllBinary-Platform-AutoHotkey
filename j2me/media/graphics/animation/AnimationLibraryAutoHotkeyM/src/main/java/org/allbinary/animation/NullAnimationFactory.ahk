; Generated Code Do Not Modify
; package org.allbinary.animation

class NullAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "
    f_NULL_ANIMATION := JNull
    f_EMPTY_ARRAY := JNull
    static f_NULL_NOT_FOR_USE_ANIMATION_FACTORY := JNull
    static f_NULL_ANIMATION_FACTORY := JNull

    static __New() {
        if (this.Prototype.__Class != "NullAnimationFactory")
            return
        NullAnimationFactory.f_NULL_NOT_FOR_USE_ANIMATION_FACTORY := NullAnimationFactory().jinit_NullAnimationFactory_0()
        NullAnimationFactory.f_NULL_ANIMATION_FACTORY := NullAnimationFactory().jinit_NullAnimationFactory_0()
    }

    initFields_NullAnimationFactory() {
        this.f_NULL_ANIMATION := NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1().jinit_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1_0()
        this.f_EMPTY_ARRAY := JR.newArray(0, JNull)
    }
    jinit_NullAnimationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NullAnimationFactory()
        return this
    }
    static getFactoryInstance_0() {
        return NullAnimationFactory.f_NULL_ANIMATION_FACTORY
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

class NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 extends Animation {

    initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1() {
    }
        jinit_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1_0() {
            this.jinit_Animation_0()
            this.initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1()
            return this
        }
        paintXY_3(l_graphics, l_x, l_y) {
        }
}


