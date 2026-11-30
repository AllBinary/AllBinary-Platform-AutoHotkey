; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorAnimationInterfaceFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_currentPoints := JNull
    f_basicColor := JNull
    f_animationBehaviorFactory := JNull

    initFields_VectorAnimationInterfaceFactory() {
        this.f_basicColor := BasicColorFactory.getInstance_0().f_WHITE
    }
    jinit_VectorAnimationInterfaceFactory_3(l_currentPoints, l_basicColor, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_VectorAnimationInterfaceFactory()
        this.f_currentPoints := l_currentPoints
        this.setBasicColorP_1(l_basicColor)
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        return this
    }
    getInstance_1(l_instanceId) {
        return VectorAnimation().jinit_VectorAnimation_3(this.f_currentPoints, this.getBasicColorP_0(), this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


