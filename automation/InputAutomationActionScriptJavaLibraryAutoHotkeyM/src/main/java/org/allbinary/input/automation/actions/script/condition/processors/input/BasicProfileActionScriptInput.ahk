; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class BasicProfileActionScriptInput extends BasicProfileActionScriptProcessor {
    static jinterfaces := " ProfileActionScriptInputInterface "
    f_logUtil := JNull
    f_inputRobotInterface := JNull
    f_time := 0

    initFields_BasicProfileActionScriptInput() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicProfileActionScriptInput_2(l_label, l_node) {
        this.jinit_BasicProfileActionScriptProcessor_2(l_label, l_node)
        this.initFields_BasicProfileActionScriptInput()
        this.f_logUtil.putF_3((this.f_commonStrings.f_START . l_label), this, this.f_commonStrings.f_CONSTRUCTOR)
        l_actionNode := DomSearchHelper.getNode_2(GenericProfileActionScriptInputData.f_TYPE, l_node.getChildNodes_0())
        l_inputTypeString := DomNodeHelper.getTextNodeValue_1(l_actionNode)
        l_timeNode := DomSearchHelper.getNodeNoThrow_2(GenericProfileActionScriptInputData.f_DELAY, l_node.getChildNodes_0())
        if ((l_timeNode != JNull)) {
            l_delayString := DomNodeHelper.getTextNodeValue_1(l_timeNode)
            this.setTime_1(JInteger.valueOf_1(l_delayString).intValue_0())
        } else {
            this.setTime_1(0)
        }
        this.setInputRobotInterface_1(InputRobotFactory.getInstance_0().get_1(l_inputTypeString))
        return this
    }
    jinit_BasicProfileActionScriptInput_1(l_label) {
        this.jinit_BasicProfileActionScriptProcessor_1(l_label)
        this.initFields_BasicProfileActionScriptInput()
        this.f_logUtil.putF_3((this.f_commonStrings.f_START . l_label), this, this.f_commonStrings.f_CONSTRUCTOR)
        l_inputRobotFactory := InputRobotFactory.getInstance_0()
        l_hashtable := l_inputRobotFactory.get_0()
        l_set := l_hashtable.keySet_0()
        l_iterator := l_set.iterator_0()
        this.setInputRobotInterface_1(l_inputRobotFactory.get_1(l_iterator.next_0()))
        this.setTime_1(0)
        return this
    }
    getTime_0() {
        return this.f_time
    }
    setTime_1(l_time) {
        this.f_time := l_time
    }
    BasicProfileActionScriptInput_toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(GenericProfileActionScriptInputData.f_TYPE, this.getInputRobotInterface_0().getName_0())
        l_hashMap.put_2(GenericProfileActionScriptInputData.f_DELAY, JInteger.toString_1(this.getTime_0()))
        this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, "toHashMap()")
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := ModDomHelper.createNodeWithValueNodes_3(l_document, GenericProfileActionScriptInputData.f_NAME, this.BasicProfileActionScriptInput_toHashMap_0())
        return l_node
    }
    setInputRobotInterface_1(l_inputRobotInterface) {
        this.f_inputRobotInterface := l_inputRobotInterface
    }
    getInputRobotInterface_0() {
        return this.f_inputRobotInterface
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(super.toString_0())
        l_stringBuffer.append_1(" Input Type: ")
        if ((this.getInputRobotInterface_0() != JNull)) {
            l_stringBuffer.append_1(this.getInputRobotInterface_0().getName_0())
        } else {
            l_stringBuffer.append_1(StringUtil.getInstance_0().f_NULL_STRING)
        }
        l_stringBuffer.append_1(" Time: ")
        l_stringBuffer.appendlong_1(this.getTime_0())
        return l_stringBuffer.toString_0()
    }
}


