; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.pickup.life

class LifeResources extends JObject {
    f_RESOURCE := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "LifeResources")
            return
        LifeResources.f_SINGLETON := LifeResources().jinit_LifeResources_0()
    }

    initFields_LifeResources() {
        this.f_RESOURCE := "life_drop_20_by_20.png"
    }
    jinit_LifeResources_0() {
        this.jinit_JObject_0()
        this.initFields_LifeResources()
        return this
    }
    static getInstance_0() {
        return LifeResources.f_SINGLETON
    }
}


