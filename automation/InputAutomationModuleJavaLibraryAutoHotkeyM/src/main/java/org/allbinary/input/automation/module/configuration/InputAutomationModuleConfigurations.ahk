; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.configuration

class InputAutomationModuleConfigurations extends JObject {
    f_logUtil := JNull
    f_hashMap := JNull

    initFields_InputAutomationModuleConfigurations() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_File(l_abeClientInformation, l_file) {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleConfigurations()
        this.setHashMap_1(HashMap().jinit_HashMap_0())
        l_bytes := JR.newArray(100000, 0)
        l_idFile := FileInputStream().jinit_FileInputStream_1(l_file)
        l_length := l_idFile.read_1(l_bytes)
        l_data := JString.newString_1(l_bytes)
        l_endIndex := l_data.lastIndexOf_1(JR.charString(62))
        l_document := DomDocumentHelper.create_1(l_data.substring_2(0, JR.i32(l_endIndex + 1)))
        l_nodeList := l_document.getElementsByTagName_1(NewInputAutomationModulesData.f_NAME)
        if ((l_nodeList.getLength_0() > 0)) {
            l_nameNodeList := l_document.getElementsByTagName_1(InputAutomationModuleData.f_NAME)
            this.f_logUtil.putF_3(("Number Of Module(s) Specified: " . JR.str(l_nameNodeList.getLength_0())), this, "Contructor")
            l_index := 0
            jforN78290 := true
            while ((jforN78290 ? (jforN78290 := false, true) : (l_index++, true)) && ((l_index < l_nameNodeList.getLength_0()))) {
                l_node := l_nameNodeList.item_1(l_index)
                this.add_1(InputAutomationModuleConfiguration().jinit_InputAutomationModuleConfiguration_2(l_abeClientInformation, l_node))
            }
        }
        return this
    }
    jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_Document(l_abeClientInformation, l_document) {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleConfigurations()
        this.setHashMap_1(HashMap().jinit_HashMap_0())
        l_nameNodeList := l_document.getElementsByTagName_1(InputAutomationModuleData.f_NAME)
        this.f_logUtil.putF_3(("Number Of Module(s) Specified: " . JR.str(l_nameNodeList.getLength_0())), this, "Contructor")
        l_index := 0
        jforN78727 := true
        while ((jforN78727 ? (jforN78727 := false, true) : (l_index++, true)) && ((l_index < l_nameNodeList.getLength_0()))) {
            l_node := l_nameNodeList.item_1(l_index)
            this.add_1(InputAutomationModuleConfiguration().jinit_InputAutomationModuleConfiguration_2(l_abeClientInformation, l_node))
        }
        return this
    }
    jinit_InputAutomationModuleConfigurations_1(l_inputAutomationModuleConfigurationList) {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleConfigurations()
        this.setHashMap_1(HashMap().jinit_HashMap_0())
        l_size := l_inputAutomationModuleConfigurationList.size_0()
        l_inputAutomationModuleConfiguration := JNull
        l_index := 0
        jforN79100 := true
        while ((jforN79100 ? (jforN79100 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_inputAutomationModuleConfiguration := l_inputAutomationModuleConfigurationList.get_1(l_index)
            this.add_1(l_inputAutomationModuleConfiguration)
        }
        return this
    }
    jinit_InputAutomationModuleConfigurations_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationModuleConfigurations()
        this.setHashMap_1(HashMap().jinit_HashMap_0())
        return this
    }
    add_1(l_inputAutomationModuleConfiguration) {
        this.getHashMap_0().put_2(l_inputAutomationModuleConfiguration.getClassName_0(), l_inputAutomationModuleConfiguration)
    }
    remove_1(l_inputAutomationModuleConfiguration) {
        this.getHashMap_0().remove_1(l_inputAutomationModuleConfiguration.getClassName_0())
    }
    getHashMap_0() {
        return this.f_hashMap
    }
    setHashMap_1(l_hashMap) {
        this.f_hashMap := l_hashMap
    }
    jinit_InputAutomationModuleConfigurations_2(a1, a2) {
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "JFile"))
            return this.jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_File(a1, a2)
        if (JR.isA(a1, "AbeClientInformationInterface") && JR.isA(a2, "Document"))
            return this.jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_Document(a1, a2)
        return this.jinit_InputAutomationModuleConfigurations_2_AbeClientInformationInterface_File(a1, a2)
    }
}


