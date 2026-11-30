; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class CustomTextBox extends GameCommandCanvas {
    static jinterfaces := " RawKeyEventListener "
    f_textFieldItem := JNull
    f_inputFactory := JNull

    initFields_CustomTextBox() {
        this.f_inputFactory := InputFactory.getInstance_0()
    }
    jinit_CustomTextBox_8(l_cmdListener, l_label, l_text, l_maxSize, l_constraints, l_font, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_GameCommandCanvas_4(l_cmdListener, l_label, l_backgroundBasicColor, l_foregroundBasicColor)
        this.initFields_CustomTextBox()
        l_stringUtil := StringUtil.getInstance_0()
        l_textFieldItem := ABTextFieldItem().jinit_ABTextFieldItem_10(this, TextItemVisitor().jinit_TextItemVisitor_0(), l_stringUtil.f_EMPTY_STRING, l_stringUtil.f_EMPTY_STRING, l_maxSize, 0, l_stringUtil.f_EMPTY_STRING, l_font, l_backgroundBasicColor, l_foregroundBasicColor)
        l_textFieldItem.setString_1(l_text)
        this.f_textFieldItem := l_textFieldItem
        this.setTitle_1(l_label)
        return this
    }
    submit_0() {
    }
    onEventRaw_3(l_keyCode, l_deviceId, l_repeated) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_START).appendint_1(l_keyCode).toString_0(), this, "onEvent")
        this.keyPressedByDevice_2(l_keyCode, l_deviceId)
    }
    keyPressed_1(l_keyCode) {
        this.keyPressedByDevice_2(l_keyCode, 0)
    }
    keyReleased_1(l_keyCode) {
        this.keyReleasedByDevice_2(l_keyCode, 0)
    }
    keyRepeated_1(l_keyCode) {
        this.keyRepeatedByDevice_2(l_keyCode, 0)
    }
    keyPressedByDevice_2(l_keyCode, l_deviceId) {
        try {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().f_SPACE).appendint_1(l_keyCode).toString_0(), this, this.f_gameInputStrings.f_KEY_PRESSED)
            l_platformKeyFactory := PlatformKeyFactory.getInstance_0()
            l_input := this.f_inputFactory.getInstanceById_1(l_keyCode)
            if (l_platformKeyFactory.isSubmission_1(l_input)) {
                this.submit_0()
            } else {
                this.f_textFieldItem.keyPressed_1(l_keyCode)
            }
        } catch Any as jcaughtN84482e {
            jcaughtN84482 := JR.caught(jcaughtN84482e)
            if (JR.instanceOf(jcaughtN84482, "Exception")) {
                l_e := jcaughtN84482
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_gameInputStrings.f_KEY_PRESSED, l_e)
            } else {
                throw jcaughtN84482
            }
        }
    }
    keyReleasedByDevice_2(l_keyCode, l_deviceId) {
    }
    paint_1(l_graphics) {
        l_graphics.setColor_1(this.f_backgroundColor)
        l_graphics.fillRect_4(0, 0, this.f_displayInfo.getLastWidth_0(), this.f_displayInfo.getLastHeight_0())
        l_graphics.setColor_1(this.f_foregroundColor)
        if ((!J2MEUtil.isJ2ME_0())) {
            l_graphics.drawString_4(this.getTitle_0(), 8, 1, 0)
        }
        this.paintXY_3(l_graphics, 8, JR.i32(l_graphics.getFont_0().getHeight_0() + 2))
        super.paint_1(l_graphics)
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_textFieldItem.paintXY_3(l_graphics, l_x, l_y)
    }
    getTextFieldItem_0() {
        return this.f_textFieldItem
    }
}


