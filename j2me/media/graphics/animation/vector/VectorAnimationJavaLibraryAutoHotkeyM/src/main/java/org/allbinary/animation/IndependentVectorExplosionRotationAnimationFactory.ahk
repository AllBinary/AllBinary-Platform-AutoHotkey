; Generated Code Do Not Modify
; package org.allbinary.animation

class IndependentVectorExplosionRotationAnimationFactory extends JObject {
    static jinterfaces := " ProceduralAnimationInterfaceFactoryInterface "
    f_framePoints := JNull
    f_vectorInfo := JNull
    f_basicColor := JNull
    f_vectorAnimationFactoryInterface := JNull
    f_vectorExplosionGenerator := JNull

    initFields_IndependentVectorExplosionRotationAnimationFactory() {
        this.f_framePoints := NullUtil.getInstance_0().f_NULL_INT_ARRAY_ARRAY_ARRAY
        this.f_vectorExplosionGenerator := VectorExplosionGenerator.getInstance_0()
    }
    jinit_IndependentVectorExplosionRotationAnimationFactory_3(l_vectorInfo, l_basicColor, l_vectorAnimationFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_IndependentVectorExplosionRotationAnimationFactory()
        this.f_vectorInfo := l_vectorInfo
        this.f_basicColor := l_basicColor
        this.f_vectorAnimationFactoryInterface := l_vectorAnimationFactoryInterface
        this.init_0()
        return this
    }
    init_0() {
        this.f_framePoints := VectorRotationGenerator.getInstance_0().getInstance_1(this.f_vectorInfo)
    }
    getInstanceAnimation_1(l_animationInterface) {
        l_frame := 0
        if ((l_animationInterface != JNull)) {
            l_rotationAnimationInterface := l_animationInterface
            l_frame := l_rotationAnimationInterface.getFrame_0()
        }
        l_points := this.f_vectorExplosionGenerator.getInstance_3(this.f_framePoints[l_frame + 1], 6, this.f_vectorExplosionGenerator.f_ROTATION)
        return this.f_vectorAnimationFactoryInterface.getInstance_2(l_points, this.f_basicColor)
    }
}


