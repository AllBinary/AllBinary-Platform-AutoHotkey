; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class SaveGameForm extends CommandForm {
    f_meUtil := JNull
    static f_FORM := JNull

    static __New() {
        if (this.Prototype.__Class != "SaveGameForm")
            return
        SaveGameForm.f_FORM := CommandForm.getNullCommandForm_0()
    }

    initFields_SaveGameForm() {
        this.f_meUtil := MIDPUtil.getInstance_0()
    }
    static createForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) {
        SaveGameForm.f_FORM := SaveGameForm().jinit_SaveGameForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
        return SaveGameForm.f_FORM
    }
    static getInstance_0() {
        return SaveGameForm.f_FORM
    }
    jinit_SaveGameForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) {
        this.jinit_CommandForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
        this.initFields_SaveGameForm()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        l_timeString := Long.toString_1(ABSystemWrapper.getInstance_0().currentTimeMillis_0())
        this.f_meUtil.appendItem_2(this, TextField().jinit_TextField_4("Name: ", l_timeString, 30, TextField.f_ANY))
        this.initCommands_1(l_commandListener)
        return this
    }
    initCommands_1(l_cmdListener) {
        l_gameCommandsFactory := GameCommandsFactory.getInstance_0()
        this.removeAllCommands_0()
        this.addCommand_1(l_gameCommandsFactory.f_SAVE)
        this.addCommand_1(l_gameCommandsFactory.f_CLOSE_AND_SHOW_GAME_CANVAS)
        this.setCommandListener_1(l_cmdListener)
    }
}


