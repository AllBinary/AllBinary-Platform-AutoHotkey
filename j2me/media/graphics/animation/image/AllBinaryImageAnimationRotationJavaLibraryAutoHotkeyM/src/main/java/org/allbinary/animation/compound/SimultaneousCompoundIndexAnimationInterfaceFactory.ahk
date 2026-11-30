; Generated Code Do Not Modify
; package org.allbinary.animation.compound

class SimultaneousCompoundIndexAnimationInterfaceFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_basicAnimationInterfaceFactoryInterfaceArray := JNull
    f_animationBehaviorFactory := JNull

    initFields_SimultaneousCompoundIndexAnimationInterfaceFactory() {
    }
    jinit_SimultaneousCompoundIndexAnimationInterfaceFactory_2(l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_SimultaneousCompoundIndexAnimationInterfaceFactory()
        this.f_basicAnimationInterfaceFactoryInterfaceArray := l_basicAnimationInterfaceFactoryInterfaceArray
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        return this
    }
    getInstance_1(l_instanceId) {
        l_size := this.f_basicAnimationInterfaceFactoryInterfaceArray.Length
        l_animationInterfaceArray := JR.newArray(l_size, JNull)
        l_index := 0
        jforN67752 := true
        while ((jforN67752 ? (jforN67752 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_animationInterfaceArray[l_index + 1] := this.f_basicAnimationInterfaceFactoryInterfaceArray[l_index + 1].getInstance_1(l_instanceId)
        }
        return this.getOrCreate_1(l_animationInterfaceArray)
    }
    getOrCreate_1(l_animationInterfaceArray) {
        return SimultaneousCompoundIndexAnimation().jinit_SimultaneousCompoundIndexAnimation_2(l_animationInterfaceArray, this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
    getBasicAnimationInterfaceFactoryInterfaceArray_0() {
        return this.f_basicAnimationInterfaceFactoryInterfaceArray
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


