; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile.actions

class GenericProfileActions extends JObject {
    static jinterfaces := " DomNodeInterface DomDocumentMappingInterface "
    f_logUtil := JNull
    f_commonFileStrings := JNull
    f_name := JNull
    f_genericProfileActionsJPanel := JNull
    f_actionsDefaultListModelHelper := JNull
    f_hashMap := JNull
    static f_DEFAULT_PROFILE_ACTIONS_PATH := JNull

    static __New() {
        if (this.Prototype.__Class != "GenericProfileActions")
            return
        GenericProfileActions.f_DEFAULT_PROFILE_ACTIONS_PATH := (GenericProfiles.f_DEFAULT_PROFILES_PATH . "actions/")
    }

    initFields_GenericProfileActions() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonFileStrings := CommonDataFileStrings.getInstance_0()
    }
    jinit_GenericProfileActions_2(l_genericProfileActionsJPanel, l_name) {
        this.jinit_JObject_0()
        this.initFields_GenericProfileActions()
        this.setName_1(l_name)
        this.init_1(l_genericProfileActionsJPanel)
        this.load_0()
        return this
    }
    jinit_GenericProfileActions_3_GenericProfileActionsJPanel_AbPath_String(l_genericProfileActionsJPanel, l_abPath, l_name) {
        this.jinit_JObject_0()
        this.initFields_GenericProfileActions()
        this.setName_1(l_name)
        this.init_1(l_genericProfileActionsJPanel)
        this.load_0()
        return this
    }
    jinit_GenericProfileActions_3_GenericProfileActionsJPanel_FileInputStream_String(l_genericProfileActionsJPanel, l_fileInputStream, l_name) {
        this.jinit_JObject_0()
        this.initFields_GenericProfileActions()
        this.setName_1(l_name)
        this.init_1(l_genericProfileActionsJPanel)
        this.fileInit_1(l_fileInputStream)
        return this
    }
    init_1(l_genericProfileActionsJPanel) {
        this.setGenericProfileActionsJPanel_1(l_genericProfileActionsJPanel)
        this.f_actionsDefaultListModelHelper := DefaultListModelHelper().jinit_DefaultListModelHelper_0()
        this.setHashMap_1(HashMap().jinit_HashMap_0())
    }
    save_0() {
        l_idFile := FileOutputStream().jinit_FileOutputStream_1(((GenericProfileActions.f_DEFAULT_PROFILE_ACTIONS_PATH . this.getName_0()) . this.f_commonFileStrings.f__XML))
        l_idOutData := DataOutputStream().jinit_DataOutputStream_1(l_idFile)
        l_idOutData.writeBytes_1(XmlDocumentHelper.toString_1(this.toXmlDoc_0()))
    }
    getFile_1(l_name) {
        l_fileName := ((GenericProfileActions.f_DEFAULT_PROFILE_ACTIONS_PATH . l_name) . this.f_commonFileStrings.f__XML)
        return JFile().jinit_JFile_1(l_fileName)
    }
    load_0() {
        l_file := this.getFile_1(this.getName_0())
        if (l_file.isFile_0()) {
            l_idFile := FileInputStream().jinit_FileInputStream_1(l_file)
            this.fileInit_1(l_idFile)
        } else {
            this.f_logUtil.putF_3(("No Profile: " . JR.str(l_file.getAbsolutePath_0())), this, "Contructor")
        }
    }
    fileInit_1(l_fileInputStream) {
        l_bytes := JR.newArray(100000, 0)
        l_length := l_fileInputStream.read_1(l_bytes)
        l_data := JString.newString_1(l_bytes)
        l_endIndex := l_data.lastIndexOf_1(JR.charString(62))
        l_document := DomDocumentHelper.create_1(l_data.substring_2(0, JR.i32(l_endIndex + 1)))
        l_nameNodeList := l_document.getElementsByTagName_1(GenericProfileActionsData.f_NAME)
        this.f_logUtil.putF_3(("Number Of Profiles Specified: " . JR.str(l_nameNodeList.getLength_0())), this, "Contructor")
        l_index := 0
        jforN74149 := true
        while ((jforN74149 ? (jforN74149 := false, true) : (l_index++, true)) && ((l_index < l_nameNodeList.getLength_0()))) {
            l_node := l_nameNodeList.item_1(l_index)
            l_nodeList := l_node.getChildNodes_0()
            if ((l_nodeList != JNull)) {
                this.initActions_1(l_nodeList)
            } else {
                throw JR.throwable(Exception().jinit_Exception_1((GenericProfileActionData.f_NAME . " Name Node Node Children")))
            }
        }
        this.f_logUtil.putF_3((("Loaded: " . JR.str(this.getHashMap_0().size_0())) . " Configuration Profile Action(s)"), this, "Contructor")
        this.getDefaultListModelHelper_0().initDefaultModelList_0()
    }
    initActions_1(l_nodeList) {
        l_index := 0
        jforN74582 := true
        while ((jforN74582 ? (jforN74582 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_actionNode := l_nodeList.item_1(l_index)
            if ((l_actionNode != JNull)) {
                l_genericConfigurationProfileAction := GenericProfileAction().jinit_GenericProfileAction_2(this.getGenericProfileActionsJPanel_0().getGenericProfileActionJPanel_0(), l_actionNode)
                this.getHashMap_0().put_2(l_genericConfigurationProfileAction.getName_0(), l_genericConfigurationProfileAction)
                this.getDefaultListModelHelper_0().add_1(l_genericConfigurationProfileAction.getName_0())
            } else {
                throw JR.throwable(Exception().jinit_Exception_1((GenericProfileActionData.f_NAME . " Node Null")))
            }
        }
    }
    getDefaultListModelHelper_0() {
        return this.f_actionsDefaultListModelHelper
    }
    getAction_1(l_string) {
        return this.getHashMap_0().get_1(l_string)
    }
    add_1(l_name) {
        l_genericProfileAction := GenericProfileAction().jinit_GenericProfileAction_1(l_name)
        this.getHashMap_0().put_2(l_genericProfileAction.getName_0(), l_genericProfileAction)
        this.getDefaultListModelHelper_0().add_1(l_genericProfileAction.getName_0())
        this.getDefaultListModelHelper_0().initDefaultModelList_0()
        this.save_0()
    }
    remove_1(l_name) {
        this.getHashMap_0().remove_1(l_name)
        this.getDefaultListModelHelper_0().remove_1(l_name)
        this.getDefaultListModelHelper_0().initDefaultModelList_0()
        this.save_0()
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, "toHashMap()")
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(GenericProfileActionsData.f_NAME)
        l_set := this.getHashMap_0().keySet_0()
        l_actionNameArray := l_set.toArray_0()
        l_size := l_actionNameArray.Length
        l_index := 0
        jforN75922 := true
        while ((jforN75922 ? (jforN75922 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextActionName := l_actionNameArray[l_index + 1]
            l_nextGenericProfileAction := this.getAction_1(l_nextActionName)
            l_node.appendChild_1(l_nextGenericProfileAction.toXmlNode_1(l_document))
        }
        return l_node
    }
    toXmlDoc_0() {
        l_document := DomDocumentHelper.create_0()
        l_node := this.toXmlNode_1(l_document)
        l_document.appendChild_1(l_node)
        return l_document
    }
    getGenericProfileActionsJPanel_0() {
        return this.f_genericProfileActionsJPanel
    }
    setGenericProfileActionsJPanel_1(l_genericProfileActionsJPanel) {
        this.f_genericProfileActionsJPanel := l_genericProfileActionsJPanel
    }
    getHashMap_0() {
        return this.f_hashMap
    }
    setHashMap_1(l_hashMap) {
        this.f_hashMap := l_hashMap
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    jinit_GenericProfileActions_3(a1, a2, a3) {
        if (JR.isA(a1, "GenericProfileActionsJPanel") && JR.isA(a2, "AbPath") && JR.isStr(a3))
            return this.jinit_GenericProfileActions_3_GenericProfileActionsJPanel_AbPath_String(a1, a2, a3)
        if (JR.isA(a1, "GenericProfileActionsJPanel") && JR.isA(a2, "FileInputStream") && JR.isStr(a3))
            return this.jinit_GenericProfileActions_3_GenericProfileActionsJPanel_FileInputStream_String(a1, a2, a3)
        return this.jinit_GenericProfileActions_3_GenericProfileActionsJPanel_AbPath_String(a1, a2, a3)
    }
}


