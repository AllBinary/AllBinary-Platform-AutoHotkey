; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ScrollSelectionFormHorizontalPaintable extends ItemIndexPaintable {
    f_scrollSelectionForm := JNull

    initFields_ScrollSelectionFormHorizontalPaintable() {
    }
    jinit_ScrollSelectionFormHorizontalPaintable_1(l_scrollSelectionForm) {
        this.jinit_ItemIndexPaintable_0()
        this.initFields_ScrollSelectionFormHorizontalPaintable()
        this.f_scrollSelectionForm := l_scrollSelectionForm
        return this
    }
    paint_5(l_graphics, l_index, l_item, l_dx, l_dy) {
        return this.f_scrollSelectionForm.paintItemHorizontal_5(l_graphics, l_index, l_item, l_dx, l_dy)
    }
}


