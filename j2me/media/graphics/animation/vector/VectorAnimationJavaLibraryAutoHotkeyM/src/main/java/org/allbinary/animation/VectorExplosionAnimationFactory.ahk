; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorExplosionAnimationFactory extends JObject {
    static jinterfaces := " ProceduralAnimationInterfaceFactoryInterface "
    f_vectorExplosionGenerator := JNull
    f_basicColor := JNull
    f_animationBehaviorFactory := JNull

    initFields_VectorExplosionAnimationFactory() {
        this.f_vectorExplosionGenerator := VectorExplosionGenerator.getInstance_0()
        this.f_basicColor := BasicColorFactory.getInstance_0().f_WHITE
    }
    jinit_VectorExplosionAnimationFactory_2(l_basicColor, l_animationBehaviorFactory) {
        this.jinit_JObject_0()
        this.initFields_VectorExplosionAnimationFactory()
        this.f_animationBehaviorFactory := l_animationBehaviorFactory
        this.setBasicColorP_1(l_basicColor)
        return this
    }
    getInstanceAnimation_1(l_animationInterface) {
        l_vectorRotationAnimationInterface := l_animationInterface
        l_frame := l_vectorRotationAnimationInterface.getFrame_0()
        l_framePoints := l_vectorRotationAnimationInterface.getPoints_1(l_frame)
        l_points := this.f_vectorExplosionGenerator.getInstance_3(l_framePoints, 6, this.f_vectorExplosionGenerator.f_ROTATION)
        return VectorRotationAnimation().jinit_VectorRotationAnimation_3(l_points, this.getBasicColorP_0(), this.f_animationBehaviorFactory.getOrCreateInstance_0())
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
}


