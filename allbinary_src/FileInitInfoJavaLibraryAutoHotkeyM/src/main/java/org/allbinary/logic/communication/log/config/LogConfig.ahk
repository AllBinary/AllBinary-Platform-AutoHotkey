; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config

class LogConfig extends JObject {
    f_isEnabled := false
    f_name := JNull
    f_description := JNull
    f_path := JNull
    f_fileName := JNull

    initFields_LogConfig() {
    }
    jinit_LogConfig_4(l_aName, l_aDescription, l_aPath, l_aFileName) {
        this.jinit_JObject_0()
        this.initFields_LogConfig()
        this.f_isEnabled := false
        this.f_name := l_aName
        this.f_description := l_aDescription
        this.f_path := l_aPath
        this.f_fileName := l_aFileName
        return this
    }
    jinit_LogConfig_1(l_node) {
        this.jinit_JObject_0()
        this.initFields_LogConfig()
        l_enabledValueNode := DomSearchHelper.getNode_2(EntryData.getInstance_0().f_ENABLE, l_node.getChildNodes_0())
        l_isEnabledString := DomNodeHelper.getTextNodeValue_1(l_enabledValueNode)
        this.f_isEnabled := BooleanUtil.getInstance_0().getFromString_1(l_isEnabledString)
        l_logConfigData := LogConfigData.getInstance_0()
        l_nameValueNode := DomSearchHelper.getNode_2(l_logConfigData.f_NAME, l_node.getChildNodes_0())
        this.f_name := DomNodeHelper.getTextNodeValue_1(l_nameValueNode)
        l_descriptionValueNode := DomSearchHelper.getNode_2(l_logConfigData.f_DESCRIPTION, l_node.getChildNodes_0())
        this.f_description := DomNodeHelper.getTextNodeValue_1(l_descriptionValueNode)
        l_fileValueNode := DomSearchHelper.getNode_2(l_logConfigData.f_FILE, l_node.getChildNodes_0())
        this.f_fileName := DomNodeHelper.getTextNodeValue_1(l_fileValueNode)
        return this
    }
    getName_0() {
        return this.f_name
    }
    isEnabled_0() {
        return this.f_isEnabled
    }
    enable_0() {
        this.f_isEnabled := true
    }
    disable_0() {
        this.f_isEnabled := false
    }
    getDescription_0() {
        return this.f_description
    }
    getFileName_0() {
        return this.f_fileName
    }
    setName_1(l_value) {
        this.f_name := l_value
    }
    setDescription_1(l_value) {
        this.f_description := l_value
    }
    setPath_1(l_value) {
        this.f_path := l_value
    }
    setFileName_1(l_value) {
        this.f_fileName := l_value
    }
    getDoc_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        l_stringBuffer.append_1(PATH_GLOBALS.getInstance_0().f_INIT_PATH)
        l_stringBuffer.append_1(this.getFileName_0())
        l_file := AbFile.createAbFile_1(l_stringBuffer.toString_0())
        l_document := DomDocumentHelper.create_1(AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(l_file))
        return l_document
    }
    getTypeVector_0() {
        l_logKeyVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_document := this.getDoc_0()
        l_logConfigTypesNodeList := l_document.getElementsByTagName_1(LogConfigTypesData.getInstance_0().f_NAME)
        l_logConfigTypesNode := l_logConfigTypesNodeList.item_1(0)
        l_logConfigTypeNodeVector := DomSearchHelper.getAllNodes_2(LogConfigTypeData.getInstance_0().f_NAME, l_logConfigTypesNode.getChildNodes_0())
        l_size := l_logConfigTypeNodeVector.size_0()
        l_i := 0
        jforN73100 := true
        while ((jforN73100 ? (jforN73100 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_node := l_logConfigTypeNodeVector.get_1(l_i)
            l_logType := LogConfigTypes.getInstance_1(l_node)
            l_logKeyVector.add_1(l_logType)
        }
        return l_logKeyVector
    }
}


