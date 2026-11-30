; Generated Code Do Not Modify
; package org.allbinary.animation.text

class CustomTextBoxIndexedAnimation extends IndexedAnimation {
    static jinterfaces := " RawKeyEventListener UpdateMyFontInterface TextInterface "
    f_customTextBox := JNull
    f_lastText := JNull
    f_hasChanged := false
    f_textChangeListener := JNull

    initFields_CustomTextBoxIndexedAnimation() {
        this.f_lastText := StringUtil.getInstance_0().f_INIT_STRING
        this.f_hasChanged := true
        this.f_textChangeListener := TextChangeListener.getInstance_0()
    }
    jinit_CustomTextBoxIndexedAnimation_1(l_customTextBox) {
        this.jinit_IndexedAnimation_1(AnimationBehavior.getInstance_0())
        this.initFields_CustomTextBoxIndexedAnimation()
        this.f_customTextBox := l_customTextBox
        return this
    }
    setBasicColorP_1(l_basicColor) {
        this.f_customTextBox.getTextFieldItem_0().setForegroundBasicColorP_1(l_basicColor)
    }
    setBackgroundBasicColorP_1(l_basicColor) {
        this.f_customTextBox.getTextFieldItem_0().setBackgroundBasicColorP_1(l_basicColor)
    }
    setTextWithOnMeasure_2(l_text, l_textChangeListener) {
        this.setText_1(l_text)
        this.f_textChangeListener := l_textChangeListener
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        this.f_textChangeListener.onMeasure_0()
        this.f_textChangeListener := TextChangeListener.getInstance_0()
    }
    setText_1(l_text) {
        if ((!JR.eq(this.f_lastText, l_text))) {
            this.f_hasChanged := true
            this.f_lastText := l_text
            this.f_customTextBox.getTextFieldItem_0().setString_1(l_text)
        }
    }
    getText_0() {
        return this.f_customTextBox.getTextFieldItem_0().getString_0()
    }
    onEventRaw_3(l_keyCode, l_deviceId, l_repeated) {
        this.f_customTextBox.onEventRaw_3(l_keyCode, l_deviceId, l_repeated)
    }
    getFontHeight_0() {
        return this.f_customTextBox.getTextFieldItem_0().getFontHeight_0()
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_customTextBox.paintXY_3(l_graphics, l_x, l_y)
    }
    paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
    }
    getWidth_0() {
        return super.getWidth_0()
    }
}


