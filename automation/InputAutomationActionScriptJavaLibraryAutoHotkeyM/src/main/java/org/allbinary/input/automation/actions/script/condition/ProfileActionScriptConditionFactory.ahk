; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition

class ProfileActionScriptConditionFactory extends JObject {

    initFields_ProfileActionScriptConditionFactory() {
    }
    jinit_ProfileActionScriptConditionFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ProfileActionScriptConditionFactory()
        return this
    }
    static getInstance_1(l_node) {
        l_profileActionScriptConditionInterface := JNull
        if ((DomSearchHelper.getNodeNoThrow_2(ColorAtActionScriptConditionData.f_NAME, l_node.getChildNodes_0()) != JNull)) {
            l_profileActionScriptConditionInterface := ColorAtActionScriptCondition().jinit_ColorAtActionScriptCondition_1(l_node)
        } else if ((DomSearchHelper.getNodeNoThrow_2(TimeIntervalActionScriptConditionData.f_NAME, l_node.getChildNodes_0()) != JNull)) {
            l_profileActionScriptConditionInterface := TimeIntervalActionScriptCondition().jinit_TimeIntervalActionScriptCondition_1(l_node)
        } else if ((DomSearchHelper.getNodeNoThrow_2(AlwaysActionScriptConditionData.f_NAME, l_node.getChildNodes_0()) != JNull)) {
            l_profileActionScriptConditionInterface := AlwaysActionScriptCondition().jinit_AlwaysActionScriptCondition_1(l_node)
        }
        return l_profileActionScriptConditionInterface
    }
}


