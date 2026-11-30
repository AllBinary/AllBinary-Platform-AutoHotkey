; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class BasicProfileActionScriptInputNode extends JObject {

    initFields_BasicProfileActionScriptInputNode() {
    }
    jinit_BasicProfileActionScriptInputNode_1(l_node) {
        this.jinit_JObject_0()
        this.initFields_BasicProfileActionScriptInputNode()
        l_actionNode := DomSearchHelper.getNode_2(GenericProfileActionScriptInputData.f_NAME, l_node.getChildNodes_0())
        return this
    }
    jinit_BasicProfileActionScriptInputNode_0() {
        this.jinit_JObject_0()
        this.initFields_BasicProfileActionScriptInputNode()
        return this
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(GenericProfileActionScriptInputData.f_NAME)
        return l_node
    }
}


