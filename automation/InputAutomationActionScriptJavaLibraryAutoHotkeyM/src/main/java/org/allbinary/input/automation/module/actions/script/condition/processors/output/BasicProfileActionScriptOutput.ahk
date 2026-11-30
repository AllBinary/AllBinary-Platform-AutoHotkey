; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.actions.script.condition.processors.output

class BasicProfileActionScriptOutput extends BasicProfileActionScriptProcessor {
    static jinterfaces := " ProfileActionScriptOutputInterface "

    initFields_BasicProfileActionScriptOutput() {
    }
    jinit_BasicProfileActionScriptOutput_2(l_label, l_node) {
        this.jinit_BasicProfileActionScriptProcessor_2(l_label, l_node)
        this.initFields_BasicProfileActionScriptOutput()
        return this
    }
    jinit_BasicProfileActionScriptOutput_1(l_label) {
        this.jinit_BasicProfileActionScriptProcessor_1(l_label)
        this.initFields_BasicProfileActionScriptOutput()
        return this
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(GenericProfileActionScriptOutputData.f_NAME)
        return l_node
    }
}


