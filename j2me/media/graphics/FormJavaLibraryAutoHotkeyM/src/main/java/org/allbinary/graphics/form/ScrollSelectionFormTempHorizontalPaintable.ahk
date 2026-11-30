; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ScrollSelectionFormTempHorizontalPaintable extends ItemIndexPaintable {
    f_scrollSelectionForm := JNull

    initFields_ScrollSelectionFormTempHorizontalPaintable() {
    }
    jinit_ScrollSelectionFormTempHorizontalPaintable_1(l_scrollSelectionForm) {
        this.jinit_ItemIndexPaintable_0()
        this.initFields_ScrollSelectionFormTempHorizontalPaintable()
        this.f_scrollSelectionForm := l_scrollSelectionForm
        return this
    }
    paint_5(l_graphics, l_index, l_item, l_dx, l_dy) {
        return this.f_scrollSelectionForm.paintItemTempHorizontal_5(l_graphics, l_index, l_item, l_dx, l_dy)
    }
}


