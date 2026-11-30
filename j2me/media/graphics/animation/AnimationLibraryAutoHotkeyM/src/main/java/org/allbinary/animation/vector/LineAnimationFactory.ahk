; Generated Code Do Not Modify
; package org.allbinary.animation.vector

class LineAnimationFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface "
    f_basicColor := JNull

    initFields_LineAnimationFactory() {
    }
    jinit_LineAnimationFactory_1(l_basicColor) {
        this.jinit_JObject_0()
        this.initFields_LineAnimationFactory()
        this.f_basicColor := l_basicColor
        return this
    }
    getInstance_1(l_instanceId) {
        return LineAnimation().jinit_LineAnimation_1(this.f_basicColor)
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


