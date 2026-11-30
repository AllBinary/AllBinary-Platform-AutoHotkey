; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors

class BasicProfileActionScriptProcessor extends ProfileActionScriptItem {
    static jinterfaces := " ProfileActionScriptProcessorInterface "

    initFields_BasicProfileActionScriptProcessor() {
    }
    jinit_BasicProfileActionScriptProcessor_2(l_label, l_node) {
        this.jinit_ProfileActionScriptItem_2(l_label, l_node)
        this.initFields_BasicProfileActionScriptProcessor()
        return this
    }
    jinit_BasicProfileActionScriptProcessor_1(l_label) {
        this.jinit_ProfileActionScriptItem_1(l_label)
        this.initFields_BasicProfileActionScriptProcessor()
        return this
    }
    actionPerformed_1(l_actionEvent) {
        super.actionPerformed_1(l_actionEvent)
        if ((l_actionEvent.getActionCommand_0().compareTo_1(ProfileActionScriptItem.f_DELETE) == 0)) {
            if (JR.instanceOf(this.getParent_0(), "ProfileActionScriptConditionInterface")) {
                l_profileActionScriptConditionInterface := this.getParent_0()
                l_profileActionScriptConditionInterface.removeProcessor_1(this)
                JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().updateJTree_0()
            }
        }
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(GenericProfileActionScriptProcessorData.f_NAME)
        return l_node
    }
}


