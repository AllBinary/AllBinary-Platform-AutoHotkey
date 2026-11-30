; Generated Code Do Not Modify
; package org.allbinary.graphics.paint

class PaintableComposite extends Paintable {
    f_paintableArray := JNull

    initFields_PaintableComposite() {
    }
    jinit_PaintableComposite_1(l_paintableArray) {
        this.jinit_Paintable_0()
        this.initFields_PaintableComposite()
        this.f_paintableArray := l_paintableArray
        return this
    }
    paint_1(l_graphics) {
        l_index := JR.i32(this.f_paintableArray.Length - 1)
        jforN66524 := true
        while ((jforN66524 ? (jforN66524 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_paintableArray[l_index + 1].paint_1(l_graphics)
        }
    }
    paintThreed_1(l_graphics) {
        l_index := JR.i32(this.f_paintableArray.Length - 1)
        jforN66728 := true
        while ((jforN66728 ? (jforN66728 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_paintableArray[l_index + 1].paintThreed_1(l_graphics)
        }
    }
}


