; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition

class TimeIntervalActionScriptCondition extends BasicProfileActionScriptCondition {
    static jinterfaces := " TimeIntervalActionScriptConditionInterface "
    f_logUtil := JNull
    f_timeIntervalActionScriptConditionJPanel := JNull
    f_timeHelper := JNull
    static f_NAME := "Time Interval"

    initFields_TimeIntervalActionScriptCondition() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TimeIntervalActionScriptCondition_1(l_node) {
        this.jinit_BasicProfileActionScriptCondition_2(TimeIntervalActionScriptCondition.f_NAME, l_node)
        this.initFields_TimeIntervalActionScriptCondition()
        l_actionNode := DomSearchHelper.getNode_2(TimeIntervalActionScriptConditionData.f_NAME, l_node.getChildNodes_0())
        if ((l_actionNode != JNull)) {
            l_nodeList := l_actionNode.getChildNodes_0()
            l_index := 0
            jforN70351 := true
            while ((jforN70351 ? (jforN70351 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
                l_childNode := l_nodeList.item_1(l_index)
                if ((l_childNode.getNodeName_0().compareTo_1(TimeIntervalActionScriptConditionData.f_TIME) == 0)) {
                    l_interval := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.setTimeDelayHelper_1(TimeDelayHelper().jinit_TimeDelayHelper_1(JInteger.valueOf_1(l_interval)))
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1("Time Interval Action Script Condition Unknown Node"))
                }
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Time Interval Action Script Condition Node Null"))
        }
        this.init_0()
        return this
    }
    jinit_TimeIntervalActionScriptCondition_0() {
        this.jinit_BasicProfileActionScriptCondition_1(TimeIntervalActionScriptCondition.f_NAME)
        this.initFields_TimeIntervalActionScriptCondition()
        this.setTimeDelayHelper_1(TimeDelayHelper().jinit_TimeDelayHelper_1(0))
        this.init_0()
        return this
    }
    init_0() {
        this.f_timeIntervalActionScriptConditionJPanel := TimeIntervalActionScriptConditionJPanel().jinit_TimeIntervalActionScriptConditionJPanel_1(this)
    }
    showDialog_0() {
        this.f_timeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog_0().setVisible_1(true)
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(TimeIntervalActionScriptConditionData.f_TIME, JInteger.toString_1(this.f_timeHelper.f_delay))
        this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, "toHashMap()")
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := super.toXmlNode_1(l_document)
        l_node.appendChild_1(ModDomHelper.createNodeWithValueNodes_3(l_document, TimeIntervalActionScriptConditionData.f_NAME, this.toHashMap_0()))
        return l_node
    }
    log_0() {
        this.f_logUtil.putF_3(("Time Interval: " . JR.str(this.f_timeHelper.f_delay)), this, "log")
    }
    getTimeDelayHelper_0() {
        return this.f_timeHelper
    }
    setTimeDelayHelper_1(l_timeHelper) {
        this.f_timeHelper := l_timeHelper
    }
    shouldProcess_1(l_frame) {
        l_timeHelper := this.getTimeDelayHelper_0()
        if (l_timeHelper.isTimeTNT_0()) {
            l_timeHelper.setStartTimeTNT_0()
            return super.shouldProcess_1(l_frame)
        }
        return false
    }
}


