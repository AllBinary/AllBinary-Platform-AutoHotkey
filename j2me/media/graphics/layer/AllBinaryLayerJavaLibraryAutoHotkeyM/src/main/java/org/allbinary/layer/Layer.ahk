; Generated Code Do Not Modify
; package org.allbinary.layer

class Layer extends JObject {
    f_logUtil := JNull
    f_x := 0
    f_y := 0
    f_z := 0
    f_width := 0
    f_height := 0
    f_visible := false
    static f_ID := JNull

    static __New() {
        if (this.Prototype.__Class != "Layer")
            return
        Layer.f_ID := SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    }

    initFields_Layer() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_z := 3
        this.f_visible := true
    }
    jinit_Layer_2(l_width, l_height) {
        this.jinit_JObject_0()
        this.initFields_Layer()
        this.setLayerWidth_1(l_width)
        this.setLayerHeight_1(l_height)
        return this
    }
    setPosition_3(l_x, l_y, l_z) {
        this.f_x := l_x
        this.f_y := l_y
        this.f_z := l_z
    }
    moveDXY_2(l_dx, l_dy) {
        this.f_x := JR.i32(this.f_x + l_dx)
        this.f_y := JR.i32(this.f_y + l_dy)
    }
    moveDXYZ_3(l_dx, l_dy, l_dz) {
        this.f_x := JR.i32(this.f_x + l_dx)
        this.f_y := JR.i32(this.f_y + l_dy)
        this.f_z := JR.i32(this.f_z + l_dz)
    }
    getXP_0() {
        return this.f_x
    }
    getYP_0() {
        return this.f_y
    }
    getZP_0() {
        return this.f_z
    }
    getWidth_0() {
        return this.f_width
    }
    getHeight_0() {
        return this.f_height
    }
    getDepth_0() {
        return 0
    }
    setVisible_1(l_visible) {
        this.f_visible := l_visible
    }
    isVisible_0() {
        return this.f_visible
    }
    paint_1(l_graphics) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_canvasStrings := CanvasStrings.getInstance_0()
        this.f_logUtil.putF_3(l_commonStrings.f_NOT_IMPLEMENTED, this, l_canvasStrings.f_PAINT)
    }
    setLayerWidth_1(l_width) {
        if ((l_width < 0)) {
            throw JR.throwable(IllegalArgumentException().jinit_IllegalArgumentException_0())
        }
        this.f_width := l_width
    }
    setLayerHeight_1(l_height) {
        if ((l_height < 0)) {
            throw JR.throwable(IllegalArgumentException().jinit_IllegalArgumentException_0())
        }
        this.f_height := l_height
    }
    toStringAppend_1(l_stringBuffer) {
    }
}


