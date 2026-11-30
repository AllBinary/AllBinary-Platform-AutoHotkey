; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class InputAutomationTypeDefaultComboBoxModelFactory extends JObject {

    initFields_InputAutomationTypeDefaultComboBoxModelFactory() {
    }
    jinit_InputAutomationTypeDefaultComboBoxModelFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationTypeDefaultComboBoxModelFactory()
        return this
    }
    static getInstance_0() {
        l_defaultComboBoxModel := DefaultComboBoxModel().jinit_DefaultComboBoxModel_0()
        l_set := InputRobotFactory.getInstance_0().get_0().keySet_0()
        l_nameArray := l_set.toArray_0()
        l_size := l_nameArray.Length
        l_index := 0
        jforN67205 := true
        while ((jforN67205 ? (jforN67205 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_defaultComboBoxModel.addElement_1(l_nameArray[l_index + 1])
        }
        return l_defaultComboBoxModel
    }
}


