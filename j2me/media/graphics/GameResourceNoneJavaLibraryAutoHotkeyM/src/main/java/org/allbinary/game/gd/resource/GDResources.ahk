; Generated Code Do Not Modify
; package org.allbinary.game.gd.resource

class GDResources extends JObject {
    f_resourceStringArray := JNull
    f_currentLayoutRequiredTotal := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GDResources")
            return
        GDResources.f_instance := GDResources().jinit_GDResources_0()
    }

    initFields_GDResources() {
        this.f_resourceStringArray := []
    }

    jinit_GDResources_0() {
        this.jinit_JObject_0()
        this.initFields_GDResources()
        return this
    }
    static getInstance_0() {
        return GDResources.f_instance
    }
}


