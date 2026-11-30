; Generated Code Do Not Modify
; package org.allbinary.graphics.draw

class KeyValueDrawString extends JObject {
    static jinterfaces := " UpdateMyFontInterface "
    f_myFontProcessor := JNull
    f_LABEL := JNull
    f_labelX := 0
    f_valueX := 0
    f_value := JNull

    initFields_KeyValueDrawString() {
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_value := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_KeyValueDrawString_2(l_label, l_x) {
        this.jinit_JObject_0()
        this.initFields_KeyValueDrawString()
        this.f_LABEL := l_label
        this.f_labelX := l_x
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_labelWidth := JR.i32(l_graphics.getFont_0().stringWidth_1(this.f_LABEL) - this.f_LABEL.length_0())
        this.f_valueX := JR.i32(l_labelWidth + this.f_labelX)
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    paint_2(l_graphics, l_y) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_graphics.drawString_4(this.f_LABEL, this.f_labelX, l_y, 0)
        l_graphics.drawString_4(this.f_value, this.f_valueX, l_y, 0)
    }
    update_1(l_value) {
        this.f_value := l_value
    }
}


