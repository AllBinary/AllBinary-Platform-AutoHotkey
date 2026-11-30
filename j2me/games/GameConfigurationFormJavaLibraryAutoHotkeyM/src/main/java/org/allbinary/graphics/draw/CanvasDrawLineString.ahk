; Generated Code Do Not Modify
; package org.allbinary.graphics.draw

class CanvasDrawLineString extends JObject {
    static jinterfaces := " UpdateMyFontInterface "
    f_drawStringUtil := JNull
    f_myFontProcessor := JNull
    f_x := 0
    f_y := 0
    f_fontHeight := 0
    static f_NULL_CANVAS_DRAW_LINE_STRING := JNull

    static __New() {
        if (this.Prototype.__Class != "CanvasDrawLineString")
            return
        CanvasDrawLineString.f_NULL_CANVAS_DRAW_LINE_STRING := CanvasDrawLineString().jinit_CanvasDrawLineString_2(0, 0)
    }

    initFields_CanvasDrawLineString() {
        this.f_drawStringUtil := DrawStringUtil.getInstance_0()
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_fontHeight := 0
    }
    jinit_CanvasDrawLineString_2(l_x, l_y) {
        this.jinit_JObject_0()
        this.initFields_CanvasDrawLineString()
        this.f_x := l_x
        this.f_y := l_y
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_fontHeight := l_font.getHeight_0()
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    paint_3(l_graphics, l_string, l_line) {
        this.f_myFontProcessor.process_1(l_graphics)
        this.f_drawStringUtil.drawCenterString_6(l_graphics, l_string, 0, l_string.length_0(), this.f_x, JR.i32(this.f_y + (JR.i32(l_line * this.f_fontHeight))))
    }
}


