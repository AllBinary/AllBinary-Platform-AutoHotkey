; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class SelectableTextItem extends ABTextItem {

    initFields_SelectableTextItem() {
    }
    jinit_SelectableTextItem_5(l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ABTextItem_5(l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_SelectableTextItem()
        return this
    }
    isFocusable_0() {
        return true
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_stringComponent := this.getLabelStringComponent_0()
        if ((l_stringComponent != JNull)) {
            l_graphics.setColor_1(l_stringComponent.getForegroundBasicColor_0().intValue_0())
        }
        l_graphics.drawString_4(this.getLabel_0(), JR.i32(l_x + 2), l_y, 0)
    }
}


