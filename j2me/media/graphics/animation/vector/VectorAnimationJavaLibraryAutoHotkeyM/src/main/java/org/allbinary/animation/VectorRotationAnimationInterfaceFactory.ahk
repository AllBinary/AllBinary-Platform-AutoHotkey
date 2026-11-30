; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorRotationAnimationInterfaceFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_currentPoints := JNull
    f_basicColor := JNull
    f_animationBehaviorFactory := JNull

    initFields_VectorRotationAnimationInterfaceFactory() {
        this.f_currentPoints := NullUtil.getInstance_0().f_NULL_INT_ARRAY_ARRAY_ARRAY
        this.f_basicColor := BasicColorFactory.getInstance_0().f_WHITE
    }
    jinit_VectorRotationAnimationInterfaceFactory_3(l_currentPoints, l_basicColor, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_VectorRotationAnimationInterfaceFactory()
        this.f_currentPoints := l_currentPoints
        this.setBasicColorP_1(l_basicColor)
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        return this
    }
    getInstance_1(l_instanceId) {
        return VectorRotationAnimation().jinit_VectorRotationAnimation_3(this.f_currentPoints, this.getBasicColorP_0(), this.f_animationBehaviorFactory.getOrCreateInstance_0())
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


