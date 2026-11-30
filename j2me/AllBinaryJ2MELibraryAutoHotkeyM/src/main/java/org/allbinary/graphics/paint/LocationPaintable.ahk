; Generated Code Do Not Modify
; package org.allbinary.graphics.paint

class LocationPaintable extends JObject {
    static jinterfaces := " LocationPaintableInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LocationPaintable")
            return
        LocationPaintable.f_instance := LocationPaintable().jinit_LocationPaintable_0()
    }

    initFields_LocationPaintable() {
    }

    jinit_LocationPaintable_0() {
        this.jinit_JObject_0()
        this.initFields_LocationPaintable()
        return this
    }
    static getInstance_0() {
        return LocationPaintable.f_instance
    }
    paintXY_3(l_graphics, l_x, l_y) {
    }
}


