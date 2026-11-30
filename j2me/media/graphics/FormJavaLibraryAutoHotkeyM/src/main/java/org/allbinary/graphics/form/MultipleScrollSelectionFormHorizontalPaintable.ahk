; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class MultipleScrollSelectionFormHorizontalPaintable extends ItemIndexPaintable {
    f_multipleScrollSelectionForm := JNull

    initFields_MultipleScrollSelectionFormHorizontalPaintable() {
    }
    jinit_MultipleScrollSelectionFormHorizontalPaintable_1(l_multipleScrollSelectionForm) {
        this.jinit_ItemIndexPaintable_0()
        this.initFields_MultipleScrollSelectionFormHorizontalPaintable()
        this.f_multipleScrollSelectionForm := l_multipleScrollSelectionForm
        return this
    }
    paint_5(l_graphics, l_index, l_item, l_dx, l_dy) {
        return this.f_multipleScrollSelectionForm.paintHorizontal_5(l_graphics, l_index, l_item, l_dx, l_dy)
    }
}


