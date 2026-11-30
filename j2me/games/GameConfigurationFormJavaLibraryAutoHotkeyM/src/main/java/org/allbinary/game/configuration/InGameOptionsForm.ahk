; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class InGameOptionsForm extends CommandForm {
    static f_DISPLAY := JNull
    static f_SAVE := JNull
    static f_DEFAULT := JNull

    static __New() {
        if (this.Prototype.__Class != "InGameOptionsForm")
            return
        InGameOptionsForm.f_DISPLAY := Command().jinit_Command_4("Options In Game", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        InGameOptionsForm.f_SAVE := Command().jinit_Command_4("Save", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
        InGameOptionsForm.f_DEFAULT := Command().jinit_Command_4("Default", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
    }

    initFields_InGameOptionsForm() {
    }
    jinit_InGameOptionsForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) {
        this.jinit_CommandForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
        this.initFields_InGameOptionsForm()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        l_gameFeatureFormUtil := GameFeatureFormUtil.getInstance_0()
        l_gameFeatureFormUtil.addChoiceGroup_3(this, InGameFeatureChoiceGroups.getExclusiveInstance_0().get_0(), Choice.f_EXCLUSIVE)
        l_gameFeatureFormUtil.addChoiceGroup_3(this, InGameFeatureChoiceGroups.getMultipleInstance_0().get_0(), Choice.f_MULTIPLE)
        this.initCommands_1(l_commandListener)
        return this
    }
    initCommands_1(l_cmdListener) {
        this.removeAllCommands_0()
        this.addCommand_1(GameCommandsFactory.getInstance_0().f_CLOSE_AND_SHOW_GAME_CANVAS)
        this.addCommand_1(InGameOptionsForm.f_DEFAULT)
        this.setCommandListener_1(l_cmdListener)
    }
}


