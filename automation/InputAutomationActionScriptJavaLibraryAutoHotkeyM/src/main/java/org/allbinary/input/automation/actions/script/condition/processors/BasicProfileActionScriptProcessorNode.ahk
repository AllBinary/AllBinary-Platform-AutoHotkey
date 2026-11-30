; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors

class BasicProfileActionScriptProcessorNode extends JObject {

    initFields_BasicProfileActionScriptProcessorNode() {
    }
    jinit_BasicProfileActionScriptProcessorNode_1(l_node) {
        this.jinit_JObject_0()
        this.initFields_BasicProfileActionScriptProcessorNode()
        l_actionNode := DomSearchHelper.getNode_2(GenericProfileActionScriptProcessorData.f_NAME, l_node.getChildNodes_0())
        return this
    }
    jinit_BasicProfileActionScriptProcessorNode_0() {
        this.jinit_JObject_0()
        this.initFields_BasicProfileActionScriptProcessorNode()
        return this
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(GenericProfileActionScriptProcessorData.f_NAME)
        return l_node
    }
}


