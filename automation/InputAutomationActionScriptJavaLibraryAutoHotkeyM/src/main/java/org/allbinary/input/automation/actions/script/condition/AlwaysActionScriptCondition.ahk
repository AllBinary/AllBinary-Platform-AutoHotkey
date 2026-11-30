; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition

class AlwaysActionScriptCondition extends BasicProfileActionScriptCondition {
    static jinterfaces := " AlwaysActionScriptConditionInterface "
    f_logUtil := JNull
    f_alwaysActionScriptConditionJPanel := JNull
    f_isOn := false
    static f_NAME := "Always On/Off"

    initFields_AlwaysActionScriptCondition() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AlwaysActionScriptCondition_1(l_node) {
        this.jinit_BasicProfileActionScriptCondition_2(AlwaysActionScriptCondition.f_NAME, l_node)
        this.initFields_AlwaysActionScriptCondition()
        l_actionNode := DomSearchHelper.getNode_2(AlwaysActionScriptConditionData.f_NAME, l_node.getChildNodes_0())
        if ((l_actionNode != JNull)) {
            l_nodeList := l_actionNode.getChildNodes_0()
            l_index := 0
            jforN70232 := true
            while ((jforN70232 ? (jforN70232 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
                l_childNode := l_nodeList.item_1(l_index)
                if ((l_childNode.getNodeName_0().compareTo_1(AlwaysActionScriptConditionData.f_IS_ON) == 0)) {
                    l_booleanString := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.setIsOn_1(l_booleanString.booleanValue_0())
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1("Action Script Condition Unknown Node"))
                }
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Action Script Condition Node Null"))
        }
        this.init_0()
        return this
    }
    jinit_AlwaysActionScriptCondition_0() {
        this.jinit_BasicProfileActionScriptCondition_1(AlwaysActionScriptCondition.f_NAME)
        this.initFields_AlwaysActionScriptCondition()
        this.init_0()
        return this
    }
    init_0() {
        this.f_alwaysActionScriptConditionJPanel := AlwaysActionScriptConditionJPanel().jinit_AlwaysActionScriptConditionJPanel_1(this)
    }
    isIsOn_0() {
        return this.f_isOn
    }
    setIsOn_1(l_isOn) {
        this.f_isOn := l_isOn
    }
    showDialog_0() {
        this.f_alwaysActionScriptConditionJPanel.getAlwaysActionJDialog_0().setVisible_1(true)
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(AlwaysActionScriptConditionData.f_IS_ON, Boolean.toString_1(this.isIsOn_0()))
        this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, "toHashMap()")
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := super.toXmlNode_1(l_document)
        l_node.appendChild_1(ModDomHelper.createNodeWithValueNodes_3(l_document, AlwaysActionScriptConditionData.f_NAME, this.toHashMap_0()))
        return l_node
    }
    shouldProcess_1(l_frame) {
        if (this.isIsOn_0()) {
            return super.shouldProcess_1(l_frame)
        }
        return false
    }
    log_0() {
        this.f_logUtil.putF_3(("Is On: " . JR.boolString(this.isIsOn_0())), this, "log")
    }
}


