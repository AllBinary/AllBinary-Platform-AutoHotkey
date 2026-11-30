; Generated Code Do Not Modify
; package org.allbinary.animation.text

class CustomTextAnimation extends TextAnimation {
    static jinterfaces := " TextInterface "
    f_fontDebugFactory := JNull
    f_fontSize := 0
    f_font := JNull
    f_lastText := JNull
    f_hasChanged := false
    f_textWidth := 0

    initFields_CustomTextAnimation() {
        this.f_fontDebugFactory := FontDebugFactory.getInstance_0()
        this.f_lastText := StringUtil.getInstance_0().f_INIT_STRING
        this.f_hasChanged := true
    }
    jinit_CustomTextAnimation_3(l_text, l_fontSize, l_animationBehavior) {
        this.jinit_TextAnimation_2(l_text, l_animationBehavior)
        this.initFields_CustomTextAnimation()
        this.f_fontSize := l_fontSize
        this.f_font := Font.getFont_3(Font.f_FACE_SYSTEM, Font.f_STYLE_PLAIN, l_fontSize)
        return this
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_existingFont := l_graphics.getFont_0()
        this.f_fontDebugFactory.setFont_2(this.f_font, l_graphics)
        super.paintXYNoUpdate_3(l_graphics, l_x, l_y)
        this.f_fontDebugFactory.setFont_2(l_existingFont, l_graphics)
    }
    setScale_2(l_scaleX, l_scaleY) {
        if ((l_scaleX != l_scaleY)) {
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
        }
        this.f_hasChanged := true
        this.f_font := Font.getFont_3(Font.f_FACE_SYSTEM, Font.f_STYLE_PLAIN, JR.d2i((JR.f32(JR.f32(this.f_fontSize) * l_scaleX))))
    }
    setTextWithOnMeasure_2(l_text, l_textChangeListener) {
        super.setTextWithOnMeasure_2(l_text, l_textChangeListener)
    }
    setText_1(l_text) {
        if ((!JR.eq(this.f_lastText, l_text))) {
            this.f_hasChanged := true
            this.f_lastText := l_text
            super.setText_1(l_text)
        }
    }
    getText_0() {
        return this.f_lastText
    }
    getWidth_0() {
        if (this.f_hasChanged) {
            this.f_textWidth := this.f_font.stringWidth_1(this.f_textArrayP[1])
            this.f_hasChanged := false
        }
        return this.f_textWidth
    }
    getFontHeight_0() {
        return this.f_font.getHeight_0()
    }
}


