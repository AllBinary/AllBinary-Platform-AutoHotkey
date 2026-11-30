; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class MultipleScrollSelectionFormVerticalPaintable extends ItemIndexPaintable {
    f_multipleScrollSelectionForm := JNull

    initFields_MultipleScrollSelectionFormVerticalPaintable() {
    }
    jinit_MultipleScrollSelectionFormVerticalPaintable_1(l_multipleScrollSelectionForm) {
        this.jinit_ItemIndexPaintable_0()
        this.initFields_MultipleScrollSelectionFormVerticalPaintable()
        this.f_multipleScrollSelectionForm := l_multipleScrollSelectionForm
        return this
    }
    paint_5(l_graphics, l_index, l_item, l_dx, l_dy) {
        return this.f_multipleScrollSelectionForm.paintVertical_5(l_graphics, l_index, l_item, l_dx, l_dy)
    }
}


