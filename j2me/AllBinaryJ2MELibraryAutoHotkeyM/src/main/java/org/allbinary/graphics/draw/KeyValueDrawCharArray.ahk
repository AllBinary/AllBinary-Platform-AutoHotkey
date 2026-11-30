; Generated Code Do Not Modify
; package org.allbinary.graphics.draw

class KeyValueDrawCharArray extends JObject {
    static jinterfaces := " UpdateMyFontInterface "
    f_myFontProcessor := JNull
    f_LABEL := JNull
    f_labelX := 0
    f_valueX := 0
    f_value := JNull
    f_len := 0

    initFields_KeyValueDrawCharArray() {
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_value := CharArrayFactory.getInstance_0().getZeroCharArray_0()
    }
    jinit_KeyValueDrawCharArray_2(l_label, l_x) {
        this.jinit_JObject_0()
        this.initFields_KeyValueDrawCharArray()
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
        l_graphics.drawChars_6(this.f_value, 0, this.f_len, this.f_valueX, l_y, 0)
    }
    update_2(l_value, l_len) {
        this.f_value := l_value
        this.f_len := l_len
    }
}


