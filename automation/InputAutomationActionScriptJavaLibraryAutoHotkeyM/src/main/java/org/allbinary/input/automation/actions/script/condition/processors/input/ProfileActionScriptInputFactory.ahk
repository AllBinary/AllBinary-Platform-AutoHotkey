; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class ProfileActionScriptInputFactory extends JObject {

    initFields_ProfileActionScriptInputFactory() {
    }
    jinit_ProfileActionScriptInputFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ProfileActionScriptInputFactory()
        return this
    }
    static getInstance_1(l_node) {
        l_profileActionScriptInputInterface := JNull
        if ((DomSearchHelper.getNodeNoThrow_2(KeyboardActionScriptInputData.f_NAME, l_node.getChildNodes_0()) != JNull)) {
            l_profileActionScriptInputInterface := KeyboardActionScriptInput().jinit_KeyboardActionScriptInput_1(l_node)
        } else if ((DomSearchHelper.getNodeNoThrow_2(MouseActionScriptInputData.f_NAME, l_node.getChildNodes_0()) != JNull)) {
            l_profileActionScriptInputInterface := MouseActionScriptInput().jinit_MouseActionScriptInput_1(l_node)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("No Such ActionScript Input"))
        }
        return l_profileActionScriptInputInterface
    }
}


