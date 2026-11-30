; Generated Code Do Not Modify
; package org.allbinary.game.layer

class PaintableLayerComposite extends Paintable {
    f_paintableArray := JNull

    initFields_PaintableLayerComposite() {
    }
    jinit_PaintableLayerComposite_1(l_paintableArray) {
        this.jinit_Paintable_0()
        this.initFields_PaintableLayerComposite()
        this.f_paintableArray := l_paintableArray
        return this
    }
    paint_1(l_graphics) {
        l_index := this.f_paintableArray.Length
        while ((((--l_index) >= 0))) {
            this.f_paintableArray[l_index + 1].paint_1(l_graphics)
        }
    }
    paintThreed_1(l_graphics) {
        l_paintableInterface := JNull
        l_index := this.f_paintableArray.Length
        while ((((--l_index) >= 0))) {
            l_paintableInterface := this.f_paintableArray[l_index + 1]
            l_paintableInterface.paintThreed_1(l_graphics)
        }
    }
}


