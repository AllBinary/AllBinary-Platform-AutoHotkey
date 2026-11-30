; Generated Code Do Not Modify
; package org.allbinary.game.displayable.screen

class LicenseRegistrationTextBox extends CustomTextBox {
    f_logUtil := JNull
    f_pleaseWaitPaintable := JNull
    f_paintable := JNull
    static f_DISPLAY_COMMAND := JNull
    static f_SUBMIT_COMMAND := JNull

    static __New() {
        if (this.Prototype.__Class != "LicenseRegistrationTextBox")
            return
        LicenseRegistrationTextBox.f_DISPLAY_COMMAND := Command().jinit_Command_4("Register", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 3)
        LicenseRegistrationTextBox.f_SUBMIT_COMMAND := Command().jinit_Command_4("Submit", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 3)
    }

    initFields_LicenseRegistrationTextBox() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_pleaseWaitPaintable := SimpleTextPaintable().jinit_SimpleTextPaintable_2(this.f_commonStrings.f_PLEASE_WAIT, BasicColorFactory.getInstance_0().f_WHITE)
        this.f_paintable := NullPaintable.getInstance_0()
    }
    jinit_LicenseRegistrationTextBox_3(l_cmdListener, l_backgrounBasicColor, l_foregroundBasicColor) {
        this.jinit_CustomTextBox_8(l_cmdListener, "Enter Registration Code:", StringUtil.getInstance_0().f_EMPTY_STRING, 60, TextField.f_ANY, Font.getDefaultFont_0(), l_backgrounBasicColor, l_foregroundBasicColor)
        this.initFields_LicenseRegistrationTextBox()
        return this
    }
    initCommands_1(l_cmdListener) {
        this.removeAllCommands_0()
        this.addCommand_1(GameCommandsFactory.getInstance_0().f_CLOSE_AND_SHOW_GAME_CANVAS)
        this.addCommand_1(GameCommandsFactory.getInstance_0().f_TOGGLE_KEYBOARD)
        this.addCommand_1(LicenseRegistrationTextBox.f_SUBMIT_COMMAND)
        this.setCommandListener_1(l_cmdListener)
    }
    open_0() {
        try {
            l_virtualKeyboardEventHandler := VirtualKeyboardEventHandler.getInstance_0()
            l_virtualKeyboardEventHandler.fireEvent_1(l_virtualKeyboardEventHandler.f_SHOW_EVENT)
        } catch Any as jcaughtN84886e {
            jcaughtN84886 := JR.caught(jcaughtN84886e)
            if (JR.instanceOf(jcaughtN84886, "Exception")) {
                l_e := jcaughtN84886
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "open", l_e)
            } else {
                throw jcaughtN84886
            }
        }
        super.open_0()
        this.f_paintable := NullPaintable.getInstance_0()
        this.repaint_0()
    }
    close_0() {
        try {
            l_virtualKeyboardEventHandler := VirtualKeyboardEventHandler.getInstance_0()
            l_virtualKeyboardEventHandler.fireEvent_1(l_virtualKeyboardEventHandler.f_HIDE_EVENT)
        } catch Any as jcaughtN85159e {
            jcaughtN85159 := JR.caught(jcaughtN85159e)
            if (JR.instanceOf(jcaughtN85159, "Exception")) {
                l_e := jcaughtN85159
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "open", l_e)
            } else {
                throw jcaughtN85159
            }
        }
        this.f_paintable := this.f_pleaseWaitPaintable
        this.repaint_0()
        super.close_0()
    }
    paint_1(l_graphics) {
        super.paint_1(l_graphics)
        this.f_paintable.paint_1(l_graphics)
    }
    submit_0() {
        l_commandListener := this.getCustomCommandListener_0()
        l_commandListener.commandAction_2(LicenseRegistrationTextBox.f_SUBMIT_COMMAND, this)
    }
}


