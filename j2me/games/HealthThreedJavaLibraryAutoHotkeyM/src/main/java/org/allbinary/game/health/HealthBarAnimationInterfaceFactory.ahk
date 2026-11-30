; Generated Code Do Not Modify
; package org.allbinary.game.health

class HealthBarAnimationInterfaceFactory extends JObject {
    static jinterfaces := " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface "

    initFields_HealthBarAnimationInterfaceFactory() {
    }
    jinit_HealthBarAnimationInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_HealthBarAnimationInterfaceFactory()
        return this
    }
    getInstanceByLocation_2(l_layerInterface, l_location) {
        return HealthBarThreedAnimation().jinit_HealthBarThreedAnimation_2(l_layerInterface, l_location)
    }
    getInstance_1(l_instanceId) {
        return JNull
    }
    getInstanceAnimation_1(l_animationInterface) {
        return JNull
    }
    setInitialScale_1(l_scaleProperties) {
    }
}


