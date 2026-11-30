; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.actions.script.condition.processors.output

class BasicProfileActionScriptOutputNode extends JObject {

    initFields_BasicProfileActionScriptOutputNode() {
    }
    jinit_BasicProfileActionScriptOutputNode_1(l_node) {
        this.jinit_JObject_0()
        this.initFields_BasicProfileActionScriptOutputNode()
        l_actionNode := DomSearchHelper.getNode_2(GenericProfileActionScriptOutputData.f_NAME, l_node.getChildNodes_0())
        return this
    }
    jinit_BasicProfileActionScriptOutputNode_0() {
        this.jinit_JObject_0()
        this.initFields_BasicProfileActionScriptOutputNode()
        return this
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(GenericProfileActionScriptOutputData.f_NAME)
        return l_node
    }
}


