; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class KeyCharDefaultComboBoxModelFactory extends JObject {

    initFields_KeyCharDefaultComboBoxModelFactory() {
    }
    jinit_KeyCharDefaultComboBoxModelFactory_0() {
        this.jinit_JObject_0()
        this.initFields_KeyCharDefaultComboBoxModelFactory()
        return this
    }
    static getInstance_0() {
        l_defaultComboBoxModel := DefaultComboBoxModel().jinit_DefaultComboBoxModel_0()
        l_keyArray := KeySingletonFactory.getArray_0()
        l_index := 0
        jforN66926 := true
        while ((jforN66926 ? (jforN66926 := false, true) : (l_index++, true)) && ((l_index < l_keyArray.Length))) {
            l_nextKey := l_keyArray[l_index + 1]
            l_keyStroke := KeyStroke.getKeyStroke_2(l_nextKey.intValue_0(), 0)
            l_keyChar := KeyStrokeMap.getChar_1(l_keyStroke)
            l_defaultComboBoxModel.addElement_1(Character.toString_1(l_keyChar))
        }
        return l_defaultComboBoxModel
    }
}


