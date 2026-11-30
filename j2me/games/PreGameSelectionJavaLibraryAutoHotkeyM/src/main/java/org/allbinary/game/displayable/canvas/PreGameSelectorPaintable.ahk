; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class PreGameSelectorPaintable extends InitUpdatePaintable {
    f_title := JNull
    f_canvasDrawLineString := JNull
    f_preGameScrollSelectionForm := JNull

    initFields_PreGameSelectorPaintable() {
    }
    jinit_PreGameSelectorPaintable_2(l_title, l_preGameScrollSelectionForm) {
        this.jinit_InitUpdatePaintable_0()
        this.initFields_PreGameSelectorPaintable()
        this.f_title := l_title
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_canvasDrawLineString := CanvasDrawLineString().jinit_CanvasDrawLineString_2(l_displayInfo.getLastHalfWidth_0(), 0)
        this.f_preGameScrollSelectionForm := l_preGameScrollSelectionForm
        return this
    }
    update_0() {
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_canvasDrawLineString := CanvasDrawLineString().jinit_CanvasDrawLineString_2(l_displayInfo.getLastHalfWidth_0(), 0)
    }
    paint_1(l_graphics) {
        l_graphics.setColor_1(BasicColorFactory.getInstance_0().f_WHITE.intValue_0())
        this.f_canvasDrawLineString.paint_3(l_graphics, this.f_title, 0)
        this.getPreGameSelectionForm_0().paint_1(l_graphics)
    }
    getPreGameSelectionForm_0() {
        return this.f_preGameScrollSelectionForm
    }
}


