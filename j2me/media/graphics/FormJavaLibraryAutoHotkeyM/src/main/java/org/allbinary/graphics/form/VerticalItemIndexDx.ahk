; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class VerticalItemIndexDx extends ItemIndexDx {
    f_scrollCurrentSelectionForm := JNull

    initFields_VerticalItemIndexDx() {
    }
    jinit_VerticalItemIndexDx_1(l_scrollCurrentSelectionForm) {
        this.jinit_ItemIndexDx_0()
        this.initFields_VerticalItemIndexDx()
        this.f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
        return this
    }
    getDx_4(l_index, l_item, l_dx, l_dy) {
        return this.f_scrollCurrentSelectionForm.getXVerticalForm_4(l_index, l_item, l_dx, l_dy)
    }
}


