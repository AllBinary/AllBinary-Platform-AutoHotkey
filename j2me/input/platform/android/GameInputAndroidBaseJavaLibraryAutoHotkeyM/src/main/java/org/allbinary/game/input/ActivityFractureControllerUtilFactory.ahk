; Generated Code Do Not Modify
; package org.allbinary.game.input

class ActivityFractureControllerUtilFactory extends JObject {

    initFields_ActivityFractureControllerUtilFactory() {
    }

    jinit_ActivityFractureControllerUtilFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ActivityFractureControllerUtilFactory()
        return this
    }
    static getInstance_0() {
        l_SDK_VERSION := AndroidInfoFactory.getInstance_0().getVersion_0()
        if ((l_SDK_VERSION <= 8)) {
            return AndroidAPI1KeyFactory.getInstance_0()
        } else if ((l_SDK_VERSION <= 11)) {
            return AndroidAPI9KeyFactory.getInstance_0()
        } else {
            return AndroidAPI12KeyFactory.getAPI12Instance_0()
        }
    }
}


