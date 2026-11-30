; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.actions.script.condition.processors.output

class ProfileActionScriptOutputFactory extends JObject {

    initFields_ProfileActionScriptOutputFactory() {
    }
    jinit_ProfileActionScriptOutputFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ProfileActionScriptOutputFactory()
        return this
    }
    static getInstance_1(l_node) {
        l_profileActionScriptOutputInterface := JNull
        if ((DomSearchHelper.getNodeNoThrow_2(ImageActionScriptOutputData.f_NAME, l_node.getChildNodes_0()) != JNull)) {
            l_profileActionScriptOutputInterface := ImageActionScriptOutput().jinit_ImageActionScriptOutput_1(l_node)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("No Such ActionScript Output"))
        }
        return l_profileActionScriptOutputInterface
    }
}


