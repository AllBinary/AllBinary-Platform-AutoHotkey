; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class KeyNameDefaultComboBoxModelFactory extends JObject {

    initFields_KeyNameDefaultComboBoxModelFactory() {
    }
    jinit_KeyNameDefaultComboBoxModelFactory_0() {
        this.jinit_JObject_0()
        this.initFields_KeyNameDefaultComboBoxModelFactory()
        return this
    }
    static getInstance_0() {
        l_defaultComboBoxModel := DefaultComboBoxModel().jinit_DefaultComboBoxModel_0()
        l_keyArray := KeySingletonFactory.getArray_0()
        l_index := 0
        jforN70493 := true
        while ((jforN70493 ? (jforN70493 := false, true) : (l_index++, true)) && ((l_index < l_keyArray.Length))) {
            l_keyAsString := KeyEvent.getKeyText_1(l_keyArray[l_index + 1])
            l_defaultComboBoxModel.addElement_1(l_keyAsString)
        }
        return l_defaultComboBoxModel
    }
}


