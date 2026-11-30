; Generated Code Do Not Modify
; package org.allbinary.animation.text

class TextAnimation extends IndexedAnimation {
    static jinterfaces := " UpdateMyFontInterface "
    f_updateMyFontProcessor := JNull
    f_myFontProcessor := JNull
    f_textArrayP := JNull
    f_anchor := 0
    f_fontHeight := 0
    f_offsetY := 0
    f_textChangeListener := JNull

    initFields_TextAnimation() {
        this.f_updateMyFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
        this.f_myFontProcessor := this.f_updateMyFontProcessor
        this.f_textArrayP := StringUtil.getInstance_0().f_ONE_EMPTY_STRING_ARRAY
        this.f_anchor := Anchor.f_TOP_LEFT
        this.f_fontHeight := 0
        this.f_offsetY := 0
        this.f_textChangeListener := TextChangeListener.getInstance_0()
    }
    jinit_TextAnimation_2(l_text, l_animationBehavior) {
        this.jinit_IndexedAnimation_1(l_animationBehavior)
        this.initFields_TextAnimation()
        this.setText_1(l_text)
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_fontHeight := l_font.getHeight_0()
        l_adjustedFontHeight := JR.d2i((-(((Float(this.f_fontHeight) * 2.00)))))
        this.f_offsetY := (SWTJOGLProcessor.getInstance_0().isJOGL_0() ? l_adjustedFontHeight : 0)
        this.f_textChangeListener.onMeasure_0()
        this.f_textChangeListener := TextChangeListener.getInstance_0()
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    nextFrame_0() {
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_myFontProcessor.process_1(l_graphics)
        this.paintXYNoUpdate_3(l_graphics, l_x, l_y)
    }
    paintXYNoUpdate_3(l_graphics, l_x, l_y) {
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
        l_size := this.f_textArrayP.Length
        l_index := 0
        jforN77371 := true
        while ((jforN77371 ? (jforN77371 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_graphics.drawString_4(this.f_textArrayP[l_index + 1], l_x, JR.i32(JR.i32(l_y + this.f_offsetY) + (JR.i32(l_index * this.f_fontHeight))), this.f_anchor)
        }
    }
    setTextWithOnMeasure_2(l_text, l_textChangeListener) {
        this.setText_1(l_text)
        this.f_textChangeListener := l_textChangeListener
    }
    setText_1(l_text) {
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        if ((l_text.length_0() > 0)) {
            l_index := 0
            l_startIndex := 0
            l_endIndex := 0
            while ((l_index >= 0)) {
                l_startIndex := l_index
                l_index := l_text.indexOf_2(10, l_startIndex)
                l_endIndex := l_index
                if ((l_index < 0)) {
                    l_endIndex := l_text.length_0()
                }
                l_list.add_1(l_text.substring_2(l_startIndex, l_endIndex))
                if ((l_index < 0)) {
                    break
                }
                l_index++
            }
        }
        if ((l_list.size_0() > 0)) {
            l_textArray := JR.newArray(l_list.size_0(), JNull)
            l_size := l_list.size_0()
            l_index := 0
            jforN78446 := true
            while ((jforN78446 ? (jforN78446 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_textArray[l_index + 1] := l_list.get_1(l_index)
            }
            this.f_textArrayP := l_textArray
        } else {
            this.f_textArrayP := StringUtil.getInstance_0().f_ONE_EMPTY_STRING_ARRAY
        }
        this.f_myFontProcessor := this.f_updateMyFontProcessor
    }
    getTextArray_0() {
        return this.f_textArrayP
    }
    getFontHeight_0() {
        return this.f_fontHeight
    }
}


