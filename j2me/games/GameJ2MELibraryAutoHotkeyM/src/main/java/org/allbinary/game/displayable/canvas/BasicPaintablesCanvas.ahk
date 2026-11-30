; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class BasicPaintablesCanvas extends GameCommandCanvas {
    f_paintableArray := JNull
    f_colorFillPaintable := JNull

    initFields_BasicPaintablesCanvas() {
    }
    jinit_BasicPaintablesCanvas_4(l_cmdListener, l_name, l_allBinaryGameLayerManager, l_paintableArray) {
        this.jinit_GameCommandCanvas_4(l_cmdListener, l_name, l_allBinaryGameLayerManager.getBackgroundBasicColor_0(), l_allBinaryGameLayerManager.getForegroundBasicColor_0())
        this.initFields_BasicPaintablesCanvas()
        this.f_paintableArray := l_paintableArray
        this.f_colorFillPaintable := ColorFillPaintableFactory.getInstance_0().getInstance_2(l_allBinaryGameLayerManager.getBackgroundBasicColor_0(), false)
        return this
    }
    paint_1(l_graphics) {
        this.f_colorFillPaintable.paint_1(l_graphics)
        l_graphics.setColor_1(this.f_foregroundColor)
        l_index := JR.i32(this.f_paintableArray.Length - 1)
        jforN79004 := true
        while ((jforN79004 ? (jforN79004 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_paintableArray[l_index + 1].paint_1(l_graphics)
        }
        super.paint_1(l_graphics)
    }
}


