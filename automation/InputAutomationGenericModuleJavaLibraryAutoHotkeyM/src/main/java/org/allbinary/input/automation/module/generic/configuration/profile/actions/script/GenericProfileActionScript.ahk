; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

class GenericProfileActionScript extends DefaultMutableTreeNode {
    static jinterfaces := " ProfileActionScriptNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_genericProfileActionJPanel := JNull
    f_profileActionConditionInterfaceVector := JNull
    static f_NAME := "Root"

    initFields_GenericProfileActionScript() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_GenericProfileActionScript_2(l_genericProfileActionJPanel, l_node) {
        this.jinit_DefaultMutableTreeNode_1(GenericProfileActionScript.f_NAME)
        this.initFields_GenericProfileActionScript()
        this.f_genericProfileActionJPanel := l_genericProfileActionJPanel
        this.setProfileActionConditionInterfaceVector_1(BasicArrayListD().jinit_BasicArrayListD_0())
        l_actionScriptNode := DomSearchHelper.getNode_2(GenericProfileActionData.f_SCRIPT, l_node.getChildNodes_0())
        if ((l_actionScriptNode != JNull)) {
            l_nodeList := l_actionScriptNode.getChildNodes_0()
            l_index := 0
            jforN70425 := true
            while ((jforN70425 ? (jforN70425 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
                l_actionConditionNode := l_nodeList.item_1(l_index)
                if ((JR.eq(l_actionConditionNode.getNodeType_0(), Node.f_ELEMENT_NODE))) {
                    this.addCondition_1(ProfileActionScriptConditionFactory.getInstance_1(l_actionConditionNode))
                }
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Profile Action Script Node Null"))
        }
        return this
    }
    jinit_GenericProfileActionScript_1(l_genericProfileActionJPanel) {
        this.jinit_DefaultMutableTreeNode_0()
        this.initFields_GenericProfileActionScript()
        this.f_genericProfileActionJPanel := l_genericProfileActionJPanel
        this.setProfileActionConditionInterfaceVector_1(BasicArrayListD().jinit_BasicArrayListD_0())
        return this
    }
    addCondition_1(l_profileActionScriptNodeInterface) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "addCondition")
        this.getProfileActionConditionInterfaceVector_0().add_1(l_profileActionScriptNodeInterface)
        this.add_1(l_profileActionScriptNodeInterface)
    }
    removeCondition_1(l_profileActionScriptNodeInterface) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "removeCondition")
        this.getProfileActionConditionInterfaceVector_0().remove_1(l_profileActionScriptNodeInterface)
        this.remove_1(l_profileActionScriptNodeInterface)
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, "toHashMap()")
        return l_hashMap
    }
    getProfileActionConditionInterfaceVector_0() {
        return this.f_profileActionConditionInterfaceVector
    }
    setProfileActionConditionInterfaceVector_1(l_profileActionConditionInterfaceVector) {
        this.f_profileActionConditionInterfaceVector := l_profileActionConditionInterfaceVector
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(GenericProfileActionData.f_SCRIPT)
        l_vector := this.getProfileActionConditionInterfaceVector_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN71581 := true
        while ((jforN71581 ? (jforN71581 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_profileActionConditionInterface := l_vector.get_1(l_index)
            l_node.appendChild_1(l_profileActionConditionInterface.toXmlNode_1(l_document))
        }
        return l_node
    }
}


