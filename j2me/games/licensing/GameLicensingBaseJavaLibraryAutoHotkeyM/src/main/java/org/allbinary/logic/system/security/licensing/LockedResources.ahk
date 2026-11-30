; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LockedResources extends JObject {
    f_LOCKED_DEMO_GAME_FEATURE_RESOURCE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LockedResources")
            return
        LockedResources.f_instance := LockedResources().jinit_LockedResources_0()
    }

    initFields_LockedResources() {
        this.f_LOCKED_DEMO_GAME_FEATURE_RESOURCE := "/locked_demo_game_feature_64_by_64.png"
    }

    jinit_LockedResources_0() {
        this.jinit_JObject_0()
        this.initFields_LockedResources()
        return this
    }
    static getInstance_0() {
        return LockedResources.f_instance
    }
}


