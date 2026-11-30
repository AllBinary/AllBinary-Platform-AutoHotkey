; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ScrollSelectionFormHorizontalDx extends ItemIndexDx {
    f_scrollSelectionForm := JNull

    initFields_ScrollSelectionFormHorizontalDx() {
    }
    jinit_ScrollSelectionFormHorizontalDx_1(l_scrollSelectionForm) {
        this.jinit_ItemIndexDx_0()
        this.initFields_ScrollSelectionFormHorizontalDx()
        this.f_scrollSelectionForm := l_scrollSelectionForm
        return this
    }
    getDx_4(l_index, l_item, l_dx, l_dy) {
        return this.f_scrollSelectionForm.getSelectedIndexForPointHorizontalDx_4(l_index, l_item, l_dx, l_dy)
    }
}


