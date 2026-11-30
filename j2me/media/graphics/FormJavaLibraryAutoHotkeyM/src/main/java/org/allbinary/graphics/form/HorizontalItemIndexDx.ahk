; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class HorizontalItemIndexDx extends ItemIndexDx {
    f_scrollCurrentSelectionForm := JNull

    initFields_HorizontalItemIndexDx() {
    }
    jinit_HorizontalItemIndexDx_1(l_scrollCurrentSelectionForm) {
        this.jinit_ItemIndexDx_0()
        this.initFields_HorizontalItemIndexDx()
        this.f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
        return this
    }
    getDx_4(l_index, l_item, l_dx, l_dy) {
        return this.f_scrollCurrentSelectionForm.getXHorizontalForm_4(l_index, l_item, l_dx, l_dy)
    }
}


