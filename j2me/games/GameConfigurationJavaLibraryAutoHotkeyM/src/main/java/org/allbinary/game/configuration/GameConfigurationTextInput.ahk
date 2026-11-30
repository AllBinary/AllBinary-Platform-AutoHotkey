; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class GameConfigurationTextInput extends JObject {
    f_label := JNull
    f_text := JNull
    static f_hashtable := JNull
    static f_SIMULATOR_IP := JNull
    static f_SIMULATOR_PORT := JNull

    static __New() {
        if (this.Prototype.__Class != "GameConfigurationTextInput")
            return
        GameConfigurationTextInput.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
        GameConfigurationTextInput.f_SIMULATOR_IP := GameConfigurationTextInput().jinit_GameConfigurationTextInput_2("IP: ", "192.168.1.3")
        GameConfigurationTextInput.f_SIMULATOR_PORT := GameConfigurationTextInput().jinit_GameConfigurationTextInput_2("Port: ", "8010")
    }

    initFields_GameConfigurationTextInput() {
        this.f_label := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_text := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_GameConfigurationTextInput_2(l_label, l_text) {
        this.jinit_JObject_0()
        this.initFields_GameConfigurationTextInput()
        this.setText_1(l_text)
        this.setLabel_1(l_label)
        GameConfigurationTextInput.f_hashtable.put_2(this.getLabel_0(), this)
        return this
    }
    static update_1(l_textField) {
        l_anyType := l_textField.getLabel_0()
        l_gameConfigurationTextInput := GameConfigurationTextInput.f_hashtable.get_1(l_anyType)
        l_gameConfigurationTextInput.setText_1(l_textField.getString_0())
    }
    setText_1(l_text) {
        this.f_text := l_text
    }
    getText_0() {
        return this.f_text
    }
    setLabel_1(l_label) {
        this.f_label := l_label
    }
    getLabel_0() {
        return this.f_label
    }
    static getHashtable_0() {
        return GameConfigurationTextInput.f_hashtable
    }
}


