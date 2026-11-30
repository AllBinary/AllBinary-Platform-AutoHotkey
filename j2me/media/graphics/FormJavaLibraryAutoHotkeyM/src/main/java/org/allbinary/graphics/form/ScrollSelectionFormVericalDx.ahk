; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ScrollSelectionFormVericalDx extends ItemIndexDx {
    f_scrollSelectionForm := JNull

    initFields_ScrollSelectionFormVericalDx() {
    }
    jinit_ScrollSelectionFormVericalDx_1(l_scrollSelectionForm) {
        this.jinit_ItemIndexDx_0()
        this.initFields_ScrollSelectionFormVericalDx()
        this.f_scrollSelectionForm := l_scrollSelectionForm
        return this
    }
    getDx_4(l_index, l_item, l_dx, l_dy) {
        return this.f_scrollSelectionForm.getSelectedIndexForPointVerticalDx_4(l_index, l_item, l_dx, l_dy)
    }
}


