; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic

class HudResources extends JObject {
    f_RESOURCE_LIFE := JNull
    f_RESOURCE_HEALTH := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HudResources")
            return
        HudResources.f_instance := HudResources().jinit_HudResources_0()
    }

    initFields_HudResources() {
        this.f_RESOURCE_LIFE := "/hud_life_10_by_10.png"
        this.f_RESOURCE_HEALTH := "/hud_health_10_by_10.png"
    }
    static getInstance_0() {
        return HudResources.f_instance
    }
    jinit_HudResources_0() {
        this.jinit_JObject_0()
        this.initFields_HudResources()
        return this
    }
}


