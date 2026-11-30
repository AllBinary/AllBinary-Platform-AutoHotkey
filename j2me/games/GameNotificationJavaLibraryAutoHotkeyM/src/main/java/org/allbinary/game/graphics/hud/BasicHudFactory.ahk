; Generated Code Do Not Modify
; package org.allbinary.game.graphics.hud

class BasicHudFactory extends JObject {
    f_DIRECTION_EXCEPTION := JNull
    f_VERTICAL := 0
    f_HORIZONTAL := 0
    f_BOTTOMLEFT := 0
    f_BOTTOMRIGHT := 0
    f_TOPLEFT := 0
    f_TOPRIGHT := 0
    f_BOTTOMCENTER := 0
    f_TOPCENTER := 0
    f_ABSOLUTE := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicHudFactory")
            return
        BasicHudFactory.f_instance := BasicHudFactory().jinit_BasicHudFactory_0()
    }

    initFields_BasicHudFactory() {
        this.f_DIRECTION_EXCEPTION := "Only Horizontal Direction is Allowed Currently"
        this.f_VERTICAL := 0
        this.f_HORIZONTAL := 1
        this.f_BOTTOMLEFT := 0
        this.f_BOTTOMRIGHT := 1
        this.f_TOPLEFT := 2
        this.f_TOPRIGHT := 3
        this.f_BOTTOMCENTER := 4
        this.f_TOPCENTER := 5
        this.f_ABSOLUTE := 6
    }
    static getInstance_0() {
        return BasicHudFactory.f_instance
    }
    jinit_BasicHudFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicHudFactory()
        return this
    }
}


