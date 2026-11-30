; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class MultipleScrollSelectionFormRectPaintable extends Paintable {
    f_multipleScrollSelectionForm := JNull

    initFields_MultipleScrollSelectionFormRectPaintable() {
    }
    jinit_MultipleScrollSelectionFormRectPaintable_1(l_multipleScrollSelectionForm) {
        this.jinit_Paintable_0()
        this.initFields_MultipleScrollSelectionFormRectPaintable()
        this.f_multipleScrollSelectionForm := l_multipleScrollSelectionForm
        return this
    }
    paint_1(l_graphics) {
        this.f_multipleScrollSelectionForm.fillRect_1(l_graphics)
    }
}


