; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorAnimationFactory extends JObject {
    static jinterfaces := " VectorAnimationFactoryInterface "

    initFields_VectorAnimationFactory() {
    }

    jinit_VectorAnimationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_VectorAnimationFactory()
        return this
    }
    getInstance_2(l_points, l_basicColor) {
        return VectorAnimation().jinit_VectorAnimation_3(l_points, l_basicColor, AnimationBehavior.getInstance_0())
    }
}


