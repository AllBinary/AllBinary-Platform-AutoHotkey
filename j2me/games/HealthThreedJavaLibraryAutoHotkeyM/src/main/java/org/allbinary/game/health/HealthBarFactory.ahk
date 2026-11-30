; Generated Code Do Not Modify
; package org.allbinary.game.health

class HealthBarFactory extends JObject {

    initFields_HealthBarFactory() {
    }

    jinit_HealthBarFactory_0() {
        this.jinit_JObject_0()
        this.initFields_HealthBarFactory()
        return this
    }
    getInstance_4(l_layerInterface, l_healthInterface, l_location, l_direction) {
        if (OpenGLFeatureUtil.getInstance_0().isAnyThreed_0()) {
            l_featuredAnimationInterfaceFactoryInterfaceFactory := FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0()
            l_healthBarAnimationInterfaceFactory := l_featuredAnimationInterfaceFactoryInterfaceFactory.get_1(Health.f_NAME)
            return HealthBar().jinit_HealthBar_4(l_layerInterface, l_healthInterface, l_healthBarAnimationInterfaceFactory.getInstanceByLocation_2(l_layerInterface, l_location), l_direction)
        } else {
            return HealthBar().jinit_HealthBar_4(l_layerInterface, l_healthInterface, HealthBarTwodAnimation().jinit_HealthBarTwodAnimation_2(l_layerInterface, l_location), l_direction)
        }
    }
}


