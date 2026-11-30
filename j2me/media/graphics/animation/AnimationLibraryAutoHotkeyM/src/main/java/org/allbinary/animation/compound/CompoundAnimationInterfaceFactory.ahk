; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class CompoundAnimationInterfaceFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_basicAnimationInterfaceFactoryInterfaceArrayP := JNull
    f_animationBehaviorFactory := JNull

    initFields_CompoundAnimationInterfaceFactory() {
    }
    jinit_CompoundAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_CompoundAnimationInterfaceFactory()
        this.f_basicAnimationInterfaceFactoryInterfaceArrayP := l_basicAnimationInterfaceFactoryInterfaceArray
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        return this
    }
    getInstance_1(l_instanceId) {
        l_size := this.f_basicAnimationInterfaceFactoryInterfaceArrayP.Length
        l_animationInterfaceArray := this.createArray_1(l_size)
        l_index := 0
        jforN67165 := true
        while ((jforN67165 ? (jforN67165 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_animationInterfaceArray[l_index + 1] := this.f_basicAnimationInterfaceFactoryInterfaceArrayP[l_index + 1].getInstance_1(l_instanceId)
        }
        return this.createAnimation_1(l_animationInterfaceArray)
    }
    createArray_1(l_size) {
        return NullAnimationFactory.getFactoryInstance_0().f_EMPTY_ARRAY
    }
    createAnimation_1(l_animationInterfaceArray) {
        return NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    }
    getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return this.f_basicAnimationInterfaceFactoryInterfaceArrayP
    }
    setInitialScale_1(l_scaleProperties) {
        l_size := this.f_basicAnimationInterfaceFactoryInterfaceArrayP.Length
        l_index := 0
        jforN67697 := true
        while ((jforN67697 ? (jforN67697 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_basicAnimationInterfaceFactoryInterfaceArrayP[l_index + 1].setInitialScale_1(l_scaleProperties)
        }
    }
}


