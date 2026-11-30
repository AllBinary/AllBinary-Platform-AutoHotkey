; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.health

class HealthResources extends JObject {
    f_RESOURCE := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "HealthResources")
            return
        HealthResources.f_SINGLETON := HealthResources().jinit_HealthResources_0()
    }

    initFields_HealthResources() {
        this.f_RESOURCE := "health_drop_20_by_20.png"
    }
    jinit_HealthResources_0() {
        this.jinit_JObject_0()
        this.initFields_HealthResources()
        return this
    }
    static getInstance_0() {
        return HealthResources.f_SINGLETON
    }
}


