; Generated Code Do Not Modify
; package org.allbinary.input.motion.gesture.configuration

class MotionGestureConfigurationFactory extends JObject {
    static f_config := JNull

    static __New() {
        if (this.Prototype.__Class != "MotionGestureConfigurationFactory")
            return
        MotionGestureConfigurationFactory.f_config := MotionGestureConfiguration().jinit_MotionGestureConfiguration_0()
    }

    initFields_MotionGestureConfigurationFactory() {
    }
    jinit_MotionGestureConfigurationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_MotionGestureConfigurationFactory()
        return this
    }
    static getInstance_0() {
        return MotionGestureConfigurationFactory.f_config
    }
}


