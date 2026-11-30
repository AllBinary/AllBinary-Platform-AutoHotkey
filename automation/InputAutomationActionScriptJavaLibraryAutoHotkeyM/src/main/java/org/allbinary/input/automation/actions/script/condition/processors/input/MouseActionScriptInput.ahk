; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class MouseActionScriptInput extends BasicProfileActionScriptInput {
    static jinterfaces := " MouseActionScriptInputInterface "
    f_logUtil := JNull
    f_point := JNull
    f_buttons := 0
    f_mouseActionScriptInputJPanel := JNull
    static f_NAME := "Mouse"

    initFields_MouseActionScriptInput() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_MouseActionScriptInput_1(l_node) {
        this.jinit_BasicProfileActionScriptInput_2(MouseActionScriptInput.f_NAME, l_node)
        this.initFields_MouseActionScriptInput()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_point := Point().jinit_Point_0()
        l_actionNode := DomSearchHelper.getNode_2(MouseActionScriptInputData.f_NAME, l_node.getChildNodes_0())
        if ((l_actionNode != JNull)) {
            l_nodeList := l_actionNode.getChildNodes_0()
            l_index := 0
            jforN70927 := true
            while ((jforN70927 ? (jforN70927 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
                l_childNode := l_nodeList.item_1(l_index)
                if ((l_childNode.getNodeName_0().compareTo_1(MouseActionScriptInputData.f_BUTTONS) == 0)) {
                    l_buttons := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.setButtonClicks_1(JInteger.valueOf_1(l_buttons).intValue_0())
                } else if ((l_childNode.getNodeName_0().compareTo_1(MouseActionScriptInputData.f_MOVE) == 0)) {
                    l_mouseXNode := DomSearchHelper.getNode_2(MouseActionScriptInputData.f_MOVE_X, l_childNode.getChildNodes_0())
                    l_mouseXString := DomNodeHelper.getTextNodeValue_1(l_mouseXNode)
                    l_mouseXInteger := JInteger.valueOf_1(l_mouseXString)
                    l_mouseYNode := DomSearchHelper.getNode_2(MouseActionScriptInputData.f_MOVE_Y, l_childNode.getChildNodes_0())
                    l_mouseYString := DomNodeHelper.getTextNodeValue_1(l_mouseYNode)
                    l_mouseYInteger := JInteger.valueOf_1(l_mouseYString)
                    l_newPoint := Point().jinit_Point_2(l_mouseXInteger.intValue_0(), l_mouseYInteger.intValue_0())
                    this.setPoint_1(l_newPoint)
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1("Action Script Input Unknown Node"))
                }
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Action Script Input Node Null"))
        }
        this.setAllowsChildren_1(false)
        this.f_mouseActionScriptInputJPanel := MouseActionScriptInputJPanel().jinit_MouseActionScriptInputJPanel_1(this)
        return this
    }
    jinit_MouseActionScriptInput_0() {
        this.jinit_BasicProfileActionScriptInput_1(MouseActionScriptInput.f_NAME)
        this.initFields_MouseActionScriptInput()
        this.f_point := Point().jinit_Point_0()
        this.setAllowsChildren_1(false)
        this.f_mouseActionScriptInputJPanel := MouseActionScriptInputJPanel().jinit_MouseActionScriptInputJPanel_1(this)
        return this
    }
    setPoint_1(l_point) {
        this.f_point := l_point
    }
    getPoint_0() {
        return this.f_point
    }
    getButtonClicks_0() {
        return this.f_buttons
    }
    setButtonClicks_1(l_buttons) {
        this.f_buttons := l_buttons
    }
    showDialog_0() {
        this.f_mouseActionScriptInputJPanel.getMouseActionJDialog_0().setVisible_1(true)
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(MouseActionScriptInputData.f_BUTTONS, JInteger.toString_1(this.getButtonClicks_0()))
        this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, "toHashMap()")
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := super.toXmlNode_1(l_document)
        l_mouseNode := ModDomHelper.createNodeWithValueNodes_3(l_document, MouseActionScriptInputData.f_NAME, this.toHashMap_0())
        l_node.appendChild_1(l_mouseNode)
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(MouseActionScriptInputData.f_MOVE_X, JInteger.toString_1(this.getPoint_0().f_x))
        l_hashMap.put_2(MouseActionScriptInputData.f_MOVE_Y, JInteger.toString_1(this.getPoint_0().f_y))
        l_mouseNode.appendChild_1(ModDomHelper.createNodeWithValueNodes_3(l_document, MouseActionScriptInputData.f_MOVE, l_hashMap))
        return l_node
    }
    process_1(l_frame) {
        MouseInputAutomationProcessor.process_1(this)
    }
    log_0() {
        l_buttonStringBuffer := StringMaker().jinit_StringMaker_0()
        l_buttonStringBuffer.append_1("1: ")
        l_booleanFactory := BooleanFactory.getInstance_0()
        if ((!JR.eq(((this.getButtonClicks_0() & InputEvent.f_BUTTON1_MASK)), 0))) {
            l_buttonStringBuffer.append_1(l_booleanFactory.f_TRUE_STRING)
        } else {
            l_buttonStringBuffer.append_1(l_booleanFactory.f_FALSE_STRING)
        }
        l_buttonStringBuffer.append_1(" 2: ")
        if ((!JR.eq(((this.getButtonClicks_0() & InputEvent.f_BUTTON2_MASK)), 0))) {
            l_buttonStringBuffer.append_1(l_booleanFactory.f_TRUE_STRING)
        } else {
            l_buttonStringBuffer.append_1(l_booleanFactory.f_FALSE_STRING)
        }
        l_buttonStringBuffer.append_1(" 3: ")
        if ((!JR.eq(((this.getButtonClicks_0() & InputEvent.f_BUTTON3_MASK)), 0))) {
            l_buttonStringBuffer.append_1(l_booleanFactory.f_TRUE_STRING)
        } else {
            l_buttonStringBuffer.append_1(l_booleanFactory.f_FALSE_STRING)
        }
        this.f_logUtil.putF_3(((((("Input Type: " . this.getInputRobotInterface_0().getName_0()) . " Point: ") . JR.str(this.getPoint_0())) . " Buttons Clicked: ") . l_buttonStringBuffer.toString_0()), this, "log")
    }
}


