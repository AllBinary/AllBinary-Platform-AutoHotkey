; Generated Code Do Not Modify
; package org.allbinary.game.layer

class AdvancedRTSProperties extends JObject {
    f_shakeListener := JNull
    f_vibration := JNull
    f_duration := 0
    f_waypointBehaviorBase := JNull

    initFields_AdvancedRTSProperties() {
    }
    static createPropertiesSimulated_0() {
        return AdvancedRTSProperties().jinit_AdvancedRTSProperties_4(NoShakeAnimationListener.f_NO_SHAKE_ANIMATION_LISTENER, AllBinaryNoVibration.f_NO_VIBRATION, 0, WaypointBehaviorBase().jinit_WaypointBehaviorBase_0())
    }
    static createProperties_0() {
        return AdvancedRTSProperties().jinit_AdvancedRTSProperties_4(ShakeAnimationListenerFactory.getInstance_0(), AllBinaryVibration.getInstance_0(), (GameConfigurationCentral.getInstance_0().f_VIBRATION.getValue_0().intValue_0() * 100), WaypointBehaviorBase().jinit_WaypointBehaviorBase_0())
    }
    jinit_AdvancedRTSProperties_4(l_shakeListener, l_vibration, l_duration, l_waypointBehaviorBase) {
        this.jinit_JObject_0()
        this.initFields_AdvancedRTSProperties()
        this.f_shakeListener := l_shakeListener
        this.f_vibration := l_vibration
        this.f_duration := l_duration
        this.f_waypointBehaviorBase := l_waypointBehaviorBase
        return this
    }
}


