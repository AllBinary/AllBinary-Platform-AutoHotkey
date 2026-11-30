; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.actions.script.condition.processors.output

class ImageActionScriptOutput extends BasicProfileActionScriptOutput {
    static jinterfaces := " ImageActionScriptOutputInterface "
    f_logUtil := JNull
    f_saved := false
    f_display := false
    f_imageTypes := JNull
    f_actionScriptOutputJPanel := JNull
    static f_NAME := "Captures"

    initFields_ImageActionScriptOutput() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_saved := false
        this.f_display := false
    }
    jinit_ImageActionScriptOutput_1(l_node) {
        this.jinit_BasicProfileActionScriptOutput_2(ImageActionScriptOutput.f_NAME, l_node)
        this.initFields_ImageActionScriptOutput()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        l_actionNode := DomSearchHelper.getNode_2(ImageActionScriptOutputData.f_NAME, l_node.getChildNodes_0())
        if ((l_actionNode != JNull)) {
            l_nodeList := l_actionNode.getChildNodes_0()
            l_index := 0
            jforN70463 := true
            while ((jforN70463 ? (jforN70463 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
                l_childNode := l_nodeList.item_1(l_index)
                if ((l_childNode.getNodeName_0().compareTo_1(ImageActionScriptOutputData.f_SAVE) == 0)) {
                    l_booleanString := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.setSaved_1(l_booleanString.booleanValue_0())
                } else if ((l_childNode.getNodeName_0().compareTo_1(ImageActionScriptOutputData.f_DISPLAY) == 0)) {
                    l_booleanString := DomNodeHelper.getTextNodeValue_1(l_childNode)
                    this.setSaved_1(l_booleanString.booleanValue_0())
                } else if ((l_childNode.getNodeName_0().compareTo_1(ImageActionScriptOutputData.f_TYPES) == 0)) {
                    this.setImageTypes_1(ImageTypes().jinit_ImageTypes_1(l_childNode))
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1("Action Script Output Unknown Node"))
                }
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Action Script Output Node Null"))
        }
        this.setAllowsChildren_1(false)
        this.f_actionScriptOutputJPanel := ImageActionScriptOutputJPanel().jinit_ImageActionScriptOutputJPanel_1(this)
        return this
    }
    jinit_ImageActionScriptOutput_0() {
        this.jinit_BasicProfileActionScriptOutput_1(ImageActionScriptOutput.f_NAME)
        this.initFields_ImageActionScriptOutput()
        this.setImageTypes_1(ImageTypes().jinit_ImageTypes_0())
        this.setAllowsChildren_1(false)
        this.f_actionScriptOutputJPanel := ImageActionScriptOutputJPanel().jinit_ImageActionScriptOutputJPanel_1(this)
        return this
    }
    getActionScriptOutputJPanel_0() {
        return this.f_actionScriptOutputJPanel
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(ImageActionScriptOutputData.f_DISPLAY, Boolean.toString_1(this.isDisplay_0()))
        l_hashMap.put_2(ImageActionScriptOutputData.f_SAVE, Boolean.toString_1(this.isSaved_0()))
        this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, "toHashMap()")
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := super.toXmlNode_1(l_document)
        l_newNode := ModDomHelper.createNodeWithValueNodes_3(l_document, ImageActionScriptOutputData.f_NAME, this.toHashMap_0())
        l_newNode.appendChild_1(this.getImageTypes_0().toXmlNode_1(l_document))
        l_node.appendChild_1(l_newNode)
        return l_node
    }
    process_1(l_frame) {
        ImageActionScriptOutputProcessor.process_2(this, l_frame)
    }
    showDialog_0() {
        this.f_actionScriptOutputJPanel.getCapturedImageActionJDialog_0().setVisible_1(true)
    }
    isSaved_0() {
        return this.f_saved
    }
    setSaved_1(l_saved) {
        this.f_saved := l_saved
    }
    isDisplay_0() {
        return this.f_display
    }
    setDisplay_1(l_display) {
        this.f_display := l_display
    }
    future_toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(" Is Save: ")
        l_stringBuffer.appendboolean_1(this.isSaved_0())
        l_stringBuffer.append_1(" Is Display: ")
        l_stringBuffer.appendboolean_1(this.isDisplay_0())
        l_stringBuffer.append_1(" ")
        l_stringBuffer.append_1(this.getImageTypes_0().toString_0())
        return l_stringBuffer.toString_0()
    }
    log_0() {
        this.f_logUtil.putF_3(this.future_toString_0(), this, "log")
    }
    getImageTypes_0() {
        return this.f_imageTypes
    }
    setImageTypes_1(l_imageTypes) {
        this.f_imageTypes := l_imageTypes
    }
}


