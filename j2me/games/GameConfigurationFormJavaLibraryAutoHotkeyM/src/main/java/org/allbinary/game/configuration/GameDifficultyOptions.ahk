; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class GameDifficultyOptions extends CommandForm {
    f_meUtil := JNull
    f_list := JNull

    initFields_GameDifficultyOptions() {
        this.f_meUtil := MIDPUtil.getInstance_0()
    }
    jinit_GameDifficultyOptions_5(l_commandListener, l_title, l_list, l_backgrounBasicColor, l_foregroundBasicColor) {
        this.jinit_CommandForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
        this.initFields_GameDifficultyOptions()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_list := l_list
        this.update_0()
        this.initCommands_1(l_commandListener)
        l_gameDifficultyFactory := GameDifficultyFactory.getInstance_0()
        this.setSelectedId_1(l_gameDifficultyFactory.getLevel_0())
        return this
    }
    open_0() {
        super.open_0()
    }
    close_0() {
        super.close_0()
        this.save_0()
    }
    save_0() {
        l_gameDifficultyFactory := GameDifficultyFactory.getInstance_0()
        l_gameDifficultyFactory.setLevel_1(this.getSelectedId_0())
    }
    initCommands_1(l_cmdListener) {
        l_gameCommandsFactory := GameCommandsFactory.getInstance_0()
        this.removeAllCommands_0()
        this.addCommand_1(l_gameCommandsFactory.f_CLOSE_AND_SHOW_GAME_CANVAS)
        this.setCommandListener_1(l_cmdListener)
    }
    update_0() {
        this.deleteAll_0()
        this.add_3(this.f_list, "Difficulty", Choice.f_EXCLUSIVE)
        super.update_0()
    }
    add_3(l_list, l_name, l_option) {
        l_choiceGroup := this.getChoiceGroup_3(l_list, l_name, l_option)
        if ((l_list.size_0() > 0)) {
            l_choiceGroup.setSelectedIndex_2(0, true)
        }
        this.f_meUtil.appendItem_2(this, l_choiceGroup)
    }
    getChoiceGroup_3(l_list, l_name, l_option) {
        l_METHOD_NAME := "addChoiceGroup"
        l_NAME := "Adding Choice: "
        l_choiceGroup := ChoiceGroup().jinit_ChoiceGroup_4(l_name, l_option, StringUtil.getInstance_0().getArrayInstance_0(), NullImage.f_NULL_IMAGE_ARRAY)
        l_size := l_list.size_0()
        l_anyType := JNull
        l_index := 0
        jforN80080 := true
        while ((jforN80080 ? (jforN80080 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := l_list.f_objectArray[l_index + 1]
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_NAME).append_1(l_anyType.toString_0()).toString_0(), this, l_METHOD_NAME)
            l_choiceGroup.append_2(l_anyType.toString_0(), NullImage.f_NULL_IMAGE)
        }
        return l_choiceGroup
    }
    setSelectedId_1(l_id) {
        l_choiceGroup := this.get_1(0)
        l_choiceGroup.setSelectedIndex_2(l_id, true)
    }
    getSelectedId_0() {
        l_choiceGroup := this.get_1(0)
        return l_choiceGroup.getSelectedIndex_0()
    }
    getSelectedText_0() {
        l_choiceGroup := this.get_1(0)
        l_value := JInteger.valueOf_1(l_choiceGroup.getString_1(l_choiceGroup.getSelectedIndex_0())).intValue_0()
        return l_value
    }
}


