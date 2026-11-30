; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class ABTextItem extends AllBinaryCustomCustomItem {
    static jinterfaces := " ABCustomItemInterface "

    initFields_ABTextItem() {
    }
    jinit_ABTextItem_5(l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_AllBinaryCustomCustomItem_3(l_label, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_ABTextItem()
        return this
    }
    keyPressed_1(l_keyCode) {
    }
    paintUnselected_3(l_graphics, l_x, l_y) {
    }
    getLabelStringComponent_0() {
        return ABStringComponent.f_NULL_STRING_COMPONENT
    }
    getMinimumWidth_0() {
        return super.getMinimumWidth_0()
    }
    getMinimumHeight_0() {
        return super.getMinimumHeight_0()
    }
    getLabel_0() {
        return super.getLabel_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        super.paintXY_3(l_graphics, l_x, l_y)
    }
}


