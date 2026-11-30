; Generated Code Do Not Modify
; package org.allbinary.graphics.paint

class StringLocationPaintable extends LocationPaintable {
    f_value := JNull

    initFields_StringLocationPaintable() {
    }
    jinit_StringLocationPaintable_1(l_value) {
        this.jinit_LocationPaintable_0()
        this.initFields_StringLocationPaintable()
        this.f_value := l_value
        return this
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_graphics.drawString_4(this.f_value, l_x, l_y, 0)
    }
}


