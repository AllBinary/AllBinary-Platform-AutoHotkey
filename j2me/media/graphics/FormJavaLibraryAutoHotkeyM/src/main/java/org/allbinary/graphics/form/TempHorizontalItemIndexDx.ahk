; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class TempHorizontalItemIndexDx extends ItemIndexDx {
    f_scrollCurrentSelectionForm := JNull

    initFields_TempHorizontalItemIndexDx() {
    }
    jinit_TempHorizontalItemIndexDx_1(l_scrollCurrentSelectionForm) {
        this.jinit_ItemIndexDx_0()
        this.initFields_TempHorizontalItemIndexDx()
        this.f_scrollCurrentSelectionForm := l_scrollCurrentSelectionForm
        return this
    }
    getDx_4(l_index, l_item, l_dx, l_dy) {
        return this.f_scrollCurrentSelectionForm.getXTempHorizontalForm_4(l_index, l_item, l_dx, l_dy)
    }
}


