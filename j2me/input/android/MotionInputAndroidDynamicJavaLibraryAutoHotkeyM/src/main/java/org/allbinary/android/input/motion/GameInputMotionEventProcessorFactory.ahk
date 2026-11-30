; Generated Code Do Not Modify
; package org.allbinary.android.input.motion

class GameInputMotionEventProcessorFactory extends JObject {

    initFields_GameInputMotionEventProcessorFactory() {
    }

    jinit_GameInputMotionEventProcessorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameInputMotionEventProcessorFactory()
        return this
    }
    static getInstance_0() {
        l_SDK_VERSION := AndroidInfoFactory.getInstance_0().getVersion_0()
        if ((l_SDK_VERSION <= 4)) {
            return GameInputMotionEventProcessorAPI1.getInstance_0()
        } else {
            return GameInputMotionEventProcessorAPI5.getInstance_0()
        }
    }
}


