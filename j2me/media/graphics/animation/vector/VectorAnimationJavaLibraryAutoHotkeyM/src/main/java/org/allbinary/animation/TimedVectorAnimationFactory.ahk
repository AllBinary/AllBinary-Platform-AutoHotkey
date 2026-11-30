; Generated Code Do Not Modify
; package org.allbinary.animation

class TimedVectorAnimationFactory extends JObject {
    static jinterfaces := " VectorAnimationFactoryInterface "

    initFields_TimedVectorAnimationFactory() {
    }

    jinit_TimedVectorAnimationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TimedVectorAnimationFactory()
        return this
    }
    getInstance_2(l_points, l_basicColor) {
        return TimedVectorAnimation().jinit_TimedVectorAnimation_3(l_points, l_basicColor, AnimationBehavior.getInstance_0())
    }
}


