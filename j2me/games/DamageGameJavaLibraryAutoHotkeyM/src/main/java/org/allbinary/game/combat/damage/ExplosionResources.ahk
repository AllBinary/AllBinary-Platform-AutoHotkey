; Generated Code Do Not Modify
; package org.allbinary.game.combat.damage

class ExplosionResources extends JObject {
    f_EXPLOSION_90_RESOURCE := JNull
    f_EXPLOSION_60_RESOURCE := JNull
    f_HALF_EXPLOSION_RESOURCE := JNull
    f_THIRD_EXPLOSION_RESOURCE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ExplosionResources")
            return
        ExplosionResources.f_instance := ExplosionResources().jinit_ExplosionResources_0()
    }

    initFields_ExplosionResources() {
        this.f_EXPLOSION_90_RESOURCE := "/explosion_sprite_90_by_90.png"
        this.f_EXPLOSION_60_RESOURCE := "/explosion_sprite_60_by_60.png"
        this.f_HALF_EXPLOSION_RESOURCE := "/explosion_sprite_30_by_30.png"
        this.f_THIRD_EXPLOSION_RESOURCE := "/explosion_sprite_15_by_15.png"
    }
    static getInstance_0() {
        return ExplosionResources.f_instance
    }
    jinit_ExplosionResources_0() {
        this.jinit_JObject_0()
        this.initFields_ExplosionResources()
        return this
    }
}


