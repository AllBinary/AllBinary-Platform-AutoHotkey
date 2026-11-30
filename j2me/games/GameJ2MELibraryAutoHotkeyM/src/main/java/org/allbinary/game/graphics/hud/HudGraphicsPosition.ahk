; Generated Code Do Not Modify
; package org.allbinary.game.graphics.hud

class HudGraphicsPosition extends JObject {
    f_anchor := 0
    f_point := JNull
    static f_NULL_HUD_GRAPHICS_POSITION := JNull

    static __New() {
        if (this.Prototype.__Class != "HudGraphicsPosition")
            return
        HudGraphicsPosition.f_NULL_HUD_GRAPHICS_POSITION := HudGraphicsPosition().jinit_HudGraphicsPosition_2(PointFactory.getInstance_0().f_ZERO_ZERO, 9)
    }

    initFields_HudGraphicsPosition() {
        this.f_point := PointFactory.getInstance_0().f_ZERO_ZERO
    }
    jinit_HudGraphicsPosition_2(l_point, l_anchor) {
        this.jinit_JObject_0()
        this.initFields_HudGraphicsPosition()
        this.setAnchor_1(l_anchor)
        this.setPoint_1(l_point)
        return this
    }
    getAnchor_0() {
        return this.f_anchor
    }
    setAnchor_1(l_anchor) {
        this.f_anchor := l_anchor
    }
    getPoint_0() {
        return this.f_point
    }
    setPoint_1(l_point) {
        this.f_point := l_point
    }
}


