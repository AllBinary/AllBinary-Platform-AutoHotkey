; Generated Code Do Not Modify
; package org.allbinary.game.layer.waypoint

class WaypointInfoHudPaintableSingleton extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "WaypointInfoHudPaintableSingleton")
            return
        WaypointInfoHudPaintableSingleton.f_instance := WaypointInfoHudPaintable().jinit_WaypointInfoHudPaintable_0()
    }

    initFields_WaypointInfoHudPaintableSingleton() {
    }

    jinit_WaypointInfoHudPaintableSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_WaypointInfoHudPaintableSingleton()
        return this
    }
    static getInstance_0() {
        return WaypointInfoHudPaintableSingleton.f_instance
    }
}


