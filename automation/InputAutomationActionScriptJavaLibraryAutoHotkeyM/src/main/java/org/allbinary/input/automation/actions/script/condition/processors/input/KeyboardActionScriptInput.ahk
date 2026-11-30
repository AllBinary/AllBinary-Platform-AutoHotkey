; Generated Code Do Not Modify
; package org.allbinary.input.automation.actions.script.condition.processors.input

class KeyboardActionScriptInput extends BasicProfileActionScriptInput {
    static jinterfaces := " KeyboardActionScriptInputInterface "
    f_logUtil := JNull
    f_keyArray := JNull
    f_keyboardActionScriptInputJPanel := JNull
    f_press := false
    f_release := false
    f_delayBetweenKeys := 0
    static f_NAME := "Keyboard"

    initFields_KeyboardActionScriptInput() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_keyArray := [KeySingletonFactory.getInstance_1(KeyEvent.f_VK_0)]
    }
    jinit_KeyboardActionScriptInput_1(l_node) {
        this.jinit_BasicProfileActionScriptInput_2(KeyboardActionScriptInput.f_NAME, l_node)
        this.initFields_KeyboardActionScriptInput()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        l_actionNode := DomSearchHelper.getNode_2(KeyboardActionScriptInputData.f_NAME, l_node.getChildNodes_0())
        if ((l_actionNode != JNull)) {
            l_nodeList := l_actionNode.getChildNodes_0()
            l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_index := 0
            jforN75207 := true
            while ((jforN75207 ? (jforN75207 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
                l_childNode := l_nodeList.item_1(l_index)
                if (l_childNode.getNodeName_0().startsWith_1(KeyboardActionScriptInputData.f_KEY)) {
                    l_keyString := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    l_vector.add_1(JInteger.valueOf_1(l_keyString))
                } else if ((l_childNode.getNodeName_0().compareTo_1(KeyboardActionScriptInputData.f_DELAY_BETWEEN_KEYS) == 0)) {
                    l_time := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.setDelayBetweenKeys_1(JInteger.valueOf_1(l_time).intValue_0())
                } else if ((l_childNode.getNodeName_0().compareTo_1(KeyboardActionScriptInputData.f_PRESS) == 0)) {
                    l_value := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.setPress_1(Boolean.valueOf_1(l_value))
                } else if ((l_childNode.getNodeName_0().compareTo_1(KeyboardActionScriptInputData.f_RELEASE) == 0)) {
                    l_value := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.setRelease_1(Boolean.valueOf_1(l_value))
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1("Action Script Input Unknown Node"))
                }
            }
            this.setKeyArray_1(l_vector.toArrayType_1(JR.newArray(l_vector.size_0(), JNull)))
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Action Script Input Node Null"))
        }
        this.setAllowsChildren_1(false)
        if (((!this.isPress_0()) && (!this.isRelease_0()))) {
            this.setNormal_0()
        }
        this.f_keyboardActionScriptInputJPanel := KeyboardActionScriptInputJPanel().jinit_KeyboardActionScriptInputJPanel_1(this)
        return this
    }
    jinit_KeyboardActionScriptInput_0() {
        this.jinit_BasicProfileActionScriptInput_1(KeyboardActionScriptInput.f_NAME)
        this.initFields_KeyboardActionScriptInput()
        if (((!this.isPress_0()) && (!this.isRelease_0()))) {
            this.setNormal_0()
        }
        this.setAllowsChildren_1(false)
        this.setTime_1(120)
        this.f_keyboardActionScriptInputJPanel := KeyboardActionScriptInputJPanel().jinit_KeyboardActionScriptInputJPanel_1(this)
        return this
    }
    getDelayBetweenKeys_0() {
        return this.f_delayBetweenKeys
    }
    setDelayBetweenKeys_1(l_delayBetweenKeys) {
        this.f_delayBetweenKeys := l_delayBetweenKeys
    }
    isPress_0() {
        return this.f_press
    }
    setPress_1(l_press) {
        this.f_press := l_press
    }
    isRelease_0() {
        return this.f_release
    }
    setRelease_1(l_release) {
        this.f_release := l_release
    }
    isNormal_0() {
        return (this.isRelease_0() && this.isPress_0())
    }
    setNormal_0() {
        this.setPress_1(true)
        this.setRelease_1(true)
    }
    getKeyArray_0() {
        return this.f_keyArray
    }
    setKeyArray_1(l_keyArray) {
        if ((l_keyArray != JNull)) {
            this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_START . JR.str(l_keyArray.Length)), this, "setKeyArray")
        }
        this.f_keyArray := l_keyArray
    }
    showDialog_0() {
        this.f_keyboardActionScriptInputJPanel.getKeyActionJDialog_0().setVisible_1(true)
    }
    getText_0() {
        return this.getText_1(this.getKeyArray_0())
    }
    setText_1(l_text) {
        this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_START . l_text), this, "setText")
        l_integerArray := this.integerArrayValue_1(l_text)
        this.setKeyArray_1(l_integerArray)
    }
    static getText_1(l_integerArray) {
        l_index := 0
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        while ((l_index < l_integerArray.Length)) {
            l_nextInteger := l_integerArray[l_index + 1]
            if (KeyUtil.isNormallyDisplayed_1(l_nextInteger)) {
                l_stringBuffer.append_1(KeyEvent.getKeyText_1(l_nextInteger))
            } else {
                l_stringBuffer.append_1((("&#" . JR.str(l_nextInteger)) . "`;"))
            }
            l_index++
        }
        return l_stringBuffer.toString_0()
    }
    integerArrayValue_1(l_text) {
        this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_START . l_text), this, "integerArrayValue")
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_index := 0
        while ((l_index < l_text.length_0())) {
            l_aChar := l_text.charAt_1(l_index)
            if ((l_aChar == 38)) {
                if ((l_text.charAt_1(JR.i32(l_index + 1)) == 35)) {
                    l_endIndex := l_text.indexOf_2(59, JR.i32(l_index + 1))
                    if ((l_endIndex != JR.i32(-(1)))) {
                        l_nextCharString := l_text.substring_2(JR.i32(l_index + 2), l_endIndex)
                        this.f_logUtil.putF_3(((CommonLabels.getInstance_0().f_NEXT . " Char String: ") . l_nextCharString), this, "integerArrayValue")
                        l_vector.add_1(JInteger.valueOf_1(l_nextCharString.substring_2(l_index, l_nextCharString.length_0())))
                        l_index := JR.i32(JR.i32(l_index + l_nextCharString.length_0()) + 3)
                        continue
                    }
                }
            }
            l_vector.add_1(KeySingletonFactory.getHashtable_0().get_1(JString.valueOf_1(JR.charString(l_aChar))))
            l_index++
        }
        l_integerArray := l_vector.toArrayType_1(JR.newArray(l_vector.size_0(), JNull))
        return l_integerArray
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_index := 0
        jforN78910 := true
        while ((jforN78910 ? (jforN78910 := false, true) : (l_index++, true)) && ((l_index < this.getKeyArray_0().Length))) {
            l_hashMap.put_2((KeyboardActionScriptInputData.f_KEY . JR.str(l_index)), JInteger.toString_1(this.getKeyArray_0()[l_index + 1]))
        }
        l_hashMap.put_2(KeyboardActionScriptInputData.f_DELAY_BETWEEN_KEYS, JInteger.toString_1(this.getDelayBetweenKeys_0()))
        l_hashMap.put_2(KeyboardActionScriptInputData.f_PRESS, Boolean.toString_1(this.isPress_0()))
        l_hashMap.put_2(KeyboardActionScriptInputData.f_RELEASE, Boolean.toString_1(this.isRelease_0()))
        this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, "toHashMap()")
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := super.toXmlNode_1(l_document)
        l_node.appendChild_1(ModDomHelper.createNodeWithValueNodes_3(l_document, KeyboardActionScriptInputData.f_NAME, this.toHashMap_0()))
        return l_node
    }
    process_1(l_frame) {
        KeyboardInputAutomationProcessor.process_1(this)
    }
    log_0() {
        this.f_logUtil.putF_3(this.toString_0(), this, "log")
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(super.toString_0())
        l_stringBuffer.append_1(" Text: ")
        l_stringBuffer.append_1(this.getText_0())
        l_stringBuffer.append_1(" isPress: ")
        l_stringBuffer.appendboolean_1(this.isPress_0())
        l_stringBuffer.append_1(" isRelease: ")
        l_stringBuffer.appendboolean_1(this.isRelease_0())
        l_stringBuffer.append_1(" Between Key Delay: ")
        l_stringBuffer.appendint_1(this.getDelayBetweenKeys_0())
        return l_stringBuffer.toString_0()
    }
}


