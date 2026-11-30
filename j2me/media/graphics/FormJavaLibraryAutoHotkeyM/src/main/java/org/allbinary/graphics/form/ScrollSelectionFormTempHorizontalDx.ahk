; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ScrollSelectionFormTempHorizontalDx extends ItemIndexDx {
    f_scrollSelectionForm := JNull

    initFields_ScrollSelectionFormTempHorizontalDx() {
    }
    jinit_ScrollSelectionFormTempHorizontalDx_1(l_scrollSelectionForm) {
        this.jinit_ItemIndexDx_0()
        this.initFields_ScrollSelectionFormTempHorizontalDx()
        this.f_scrollSelectionForm := l_scrollSelectionForm
        return this
    }
    getDx_4(l_index, l_item, l_dx, l_dy) {
        return this.f_scrollSelectionForm.getSelectedIndexForPointTempHorizontalDx_4(l_index, l_item, l_dx, l_dy)
    }
}


