; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class ABTextFieldItem extends ABTextItem {
    f_font := JNull

    initFields_ABTextFieldItem() {
    }
    jinit_ABTextFieldItem_10(l_canvas, l_visitor, l_label, l_value, l_maxSize, l_layout, l_altText, l_font, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_ABTextItem_5(l_label, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_ABTextFieldItem()
        this.f_font := l_font
        return this
    }
    getLabel_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    setLabel_1(l_label) {
    }
    getString_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    setString_1(l_string) {
    }
    setFocus_1(l_state) {
    }
    getFontHeight_0() {
        return this.f_font.getHeight_0()
    }
    setBackgroundBasicColorP_1(l_basicColor) {
    }
    setForegroundBasicColorP_1(l_basicColor) {
    }
}


