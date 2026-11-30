; Generated Code Do Not Modify
; package org.allbinary.android.input.motion

class ActivityFractureInputUtilFactory extends JObject {

    initFields_ActivityFractureInputUtilFactory() {
    }

    jinit_ActivityFractureInputUtilFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ActivityFractureInputUtilFactory()
        return this
    }
    static getInstance_0() {
        l_SDK_VERSION := AndroidInfoFactory.getInstance_0().getVersion_0()
        if ((l_SDK_VERSION <= 4)) {
            return ActivityFractureUtilAPI1.getInstance_0()
        } else if ((l_SDK_VERSION <= 15)) {
            return ActivityFractureUtilAPI5.getInstance_0()
        } else if ((l_SDK_VERSION <= 16)) {
            return ActivityFractureUtilAPI16.getInstance_0()
        } else {
            return ActivityFractureUtilAPI19.getInstance_0()
        }
    }
}


