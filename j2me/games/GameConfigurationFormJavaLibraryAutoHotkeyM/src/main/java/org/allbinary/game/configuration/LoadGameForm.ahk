; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class LoadGameForm extends CommandForm {
    f_meUtil := JNull
    f_areChoices := false

    initFields_LoadGameForm() {
        this.f_meUtil := MIDPUtil.getInstance_0()
    }
    jinit_LoadGameForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) {
        this.jinit_CommandForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
        this.initFields_LoadGameForm()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.update_0()
        this.initCommands_1(l_commandListener)
        return this
    }
    initCommands_1(l_cmdListener) {
        l_gameCommandsFactory := GameCommandsFactory.getInstance_0()
        this.removeAllCommands_0()
        this.addCommand_1(l_gameCommandsFactory.f_LOAD_FILE)
        this.addCommand_1(l_gameCommandsFactory.f_DELETE_FILE)
        this.addCommand_1(l_gameCommandsFactory.f_CLOSE_AND_SHOW_GAME_CANVAS)
        this.setCommandListener_1(l_cmdListener)
    }
    update_0() {
        l_list := GamePersistanceSingleton.getInstance_0().getIds_0()
        this.deleteAll_0()
        if ((l_list.size_0() > 0)) {
            this.add_3(l_list, "Select A Saved Game", Choice.f_EXCLUSIVE)
            this.f_areChoices := true
        } else {
            this.f_meUtil.appendItem_2(this, StringItem().jinit_StringItem_3("No Saved Games", StringUtil.getInstance_0().f_EMPTY_STRING, LcduiItem.f_PLAIN))
            this.f_areChoices := false
        }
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
        l_METHOD_NAME := "getChoiceGroup"
        l_ADDING_CHOICE := "Adding Choice: "
        l_choiceGroup := ChoiceGroup().jinit_ChoiceGroup_4(l_name, l_option, StringUtil.getInstance_0().getArrayInstance_0(), NullImage.f_NULL_IMAGE_ARRAY)
        l_size := l_list.size_0()
        l_index := 0
        jforN80755 := true
        while ((jforN80755 ? (jforN80755 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := l_list.f_objectArray[l_index + 1]
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(l_ADDING_CHOICE).append_1(l_anyType.toString_0()).toString_0(), this, l_METHOD_NAME)
            l_choiceGroup.append_2(l_anyType.toString_0(), NullImage.f_NULL_IMAGE)
        }
        return l_choiceGroup
    }
    getSelectedId_0() {
        if (this.f_areChoices) {
            l_choiceGroup := this.get_1(0)
            return l_choiceGroup.getSelectedIndex_0()
        } else {
            return JR.i32(-(1))
        }
    }
    getSelectedText_0() {
        if (this.f_areChoices) {
            l_choiceGroup := this.get_1(0)
            l_value := JInteger.valueOf_1(l_choiceGroup.getString_1(l_choiceGroup.getSelectedIndex_0())).intValue_0()
            return l_value
        } else {
            return JR.i32(-(1))
        }
    }
}


