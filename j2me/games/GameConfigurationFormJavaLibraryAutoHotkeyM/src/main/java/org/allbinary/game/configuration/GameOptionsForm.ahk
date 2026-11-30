; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class GameOptionsForm extends CommandForm {
    f_meUtil := JNull

    initFields_GameOptionsForm() {
        this.f_meUtil := MIDPUtil.getInstance_0()
    }
    jinit_GameOptionsForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) {
        this.jinit_CommandForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
        this.initFields_GameOptionsForm()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.addConfiguration_0()
        l_gameFeatureFormUtil := GameFeatureFormUtil.getInstance_0()
        l_gameFeatureFormUtil.addChoiceGroup_3(this, GameFeatureChoiceGroups.getExclusiveInstance_0().get_0(), Choice.f_EXCLUSIVE)
        l_gameFeatureFormUtil.addChoiceGroup_3(this, GameFeatureChoiceGroups.getMultipleInstance_0().get_0(), Choice.f_MULTIPLE)
        this.initCommands_1(l_commandListener)
        this.setItemStateListener_1(GameFeatureItemStateListener().jinit_GameFeatureItemStateListener_1(this))
        this.addTextFieldsIfSimulated_0()
        return this
    }
    closeClientInformation_1(l_abeClientInformation) {
        super.close_0()
        this.save_1(l_abeClientInformation)
    }
    addTextFieldsIfSimulated_0() {
        l_key := OrientationData.getInstance_0().f_ORIENTATION_SENSOR_INPUT
        l_hashtable := GameFeatureChoiceGroups.getExclusiveInstance_0().get_0()
        if ((l_hashtable != JNull)) {
            l_listCanBeNull := l_hashtable.get_1(l_key)
            if ((l_listCanBeNull != JNull)) {
                l_list := l_listCanBeNull
                if (l_list.contains_1(SensorFeatureFactory.getInstance_0().f_SIMULATED_ORIENTATION_SENSORS)) {
                    this.addTextFields_0()
                }
            }
        }
    }
    addTextFields_0() {
        l_hashtable := GameConfigurationTextInput.getHashtable_0()
        l_size := l_hashtable.size_0()
        l_objectArray := HashtableUtil.getInstance_0().getKeysAsArray_1(l_hashtable)
        l_gameConfigurationTextInput := JNull
        l_textField := JNull
        l_index := 0
        jforN82428 := true
        while ((jforN82428 ? (jforN82428 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_gameConfigurationTextInput := l_hashtable.get_1(l_objectArray[l_index + 1])
            l_textField := TextField().jinit_TextField_4(l_gameConfigurationTextInput.getLabel_0(), l_gameConfigurationTextInput.getText_0(), 30, TextField.f_ANY)
            this.f_meUtil.appendItem_2(this, l_textField)
        }
    }
    addConfiguration_0() {
        l_METHOD_NAME := "addConfiguration"
        l_NAME := "Name: "
        l_list := GameConfigurationSingleton.getInstance_0().getOptionsBasicArrayList_0()
        l_GAUGE_CHANGE := MyCommandsFactory.getInstance_0().f_GAUGE_CHANGE
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_size := l_list.size_0()
        l_gameConfiguration := JNull
        l_gauge := JNull
        l_index := 0
        jforN83067 := true
        while ((jforN83067 ? (jforN83067 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_gameConfiguration := l_list.f_objectArray[l_index + 1]
            l_stringMaker.delete_2(0, l_stringMaker.length_0())
            this.f_logUtil.putF_3(l_stringMaker.append_1(l_NAME).append_1(l_gameConfiguration.toString_0()).toString_0(), this, l_METHOD_NAME)
            l_gauge := GameConfigurationGauge().jinit_GameConfigurationGauge_1(l_gameConfiguration)
            l_gauge.setDefaultCommand_1(l_GAUGE_CHANGE)
            l_gauge.setItemCommandListener_1(GameFeatureItemCommandListener().jinit_GameFeatureItemCommandListener_1(this))
            this.f_meUtil.appendItem_2(this, l_gauge)
        }
    }
    initCommands_1(l_cmdListener) {
        l_gameCommandsFactory := GameCommandsFactory.getInstance_0()
        this.removeAllCommands_0()
        this.addCommand_1(l_gameCommandsFactory.f_CLOSE_OPTIONS)
        this.addCommand_1(l_gameCommandsFactory.f_DEFAULT_OPTIONS)
        this.setCommandListener_1(l_cmdListener)
    }
    save_1(l_abeClientInformation) {
        l_size := this.size_0()
        l_item := JNull
        l_index := 0
        jforN83810 := true
        while ((jforN83810 ? (jforN83810 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := this.get_1(l_index)
            if (JR.instanceOf(l_item, "GameConfigurationGauge")) {
                GameConfigurationUtil.getInstance_0().update_1(l_item)
            } else if (JR.instanceOf(l_item, "TextField")) {
                GameConfigurationTextInput.update_1(l_item)
            }
        }
        GameConfigurationUtil.getInstance_0().updateCompetitionValue_0()
        l_hashtable := StdUtil.getInstance_0().createHashtable_0()
        l_SCALE := GameConfigurationCentral.getInstance_0().f_SCALE
        l_hashtable.put_2(l_SCALE.getName_0(), JInteger.toString_1(l_SCALE.getValue_0().intValue_0()))
        l_keyValuePersistance := GameConfigurationPersistanceSingleton.getInstance_0()
        l_keyValuePersistance.clear_0()
        l_keyValuePersistance.loadAll_1(l_abeClientInformation)
        l_list := l_keyValuePersistance.getIds_0()
        l_keyValuePersistance.save_2(l_abeClientInformation, l_hashtable)
        l_size2 := l_list.size_0()
        l_integer := JNull
        l_index := 0
        jforN84587 := true
        while ((jforN84587 ? (jforN84587 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_integer := l_list.f_objectArray[l_index + 1]
            l_keyValuePersistance.delete_2(l_abeClientInformation, l_integer.intValue_0())
        }
    }
}


