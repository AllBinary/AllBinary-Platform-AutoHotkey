; Generated Code Do Not Modify
; package org.allbinary.animation

class RotationAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "
    f_totalAngle := 0
    f_angleIncrement := 0

    initFields_RotationAnimationFactory() {
    }
    static createFactory_0() {
        l_totalAngle := AngleFactory.getInstance_0().f_TOTAL_ANGLE
        return RotationAnimationFactory().jinit_RotationAnimationFactory_2(l_totalAngle, JR.i16((JR.idiv(l_totalAngle, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))))
    }
    jinit_RotationAnimationFactory_2(l_totalAngle, l_angleIncrement) {
        this.jinit_JObject_0()
        this.initFields_RotationAnimationFactory()
        this.f_totalAngle := l_totalAngle
        this.f_angleIncrement := l_angleIncrement
        return this
    }
    getInstance_1(l_instanceId) {
        return NullRotationAnimation.createTotalAngle_3(AngleInfo.getInstance_1(this.f_angleIncrement), this.f_totalAngle, AnimationBehavior.getInstance_0())
    }
    getInstanceAnimation_1(l_animationInterface) {
        return NullRotationAnimation.createTotalAngle_3(AngleInfo.getInstance_1(this.f_angleIncrement), this.f_totalAngle, AnimationBehavior.getInstance_0())
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


