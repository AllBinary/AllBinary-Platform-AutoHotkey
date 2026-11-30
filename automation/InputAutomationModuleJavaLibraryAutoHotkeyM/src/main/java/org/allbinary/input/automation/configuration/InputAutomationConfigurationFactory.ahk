; Generated Code Do Not Modify
; package org.allbinary.input.automation.configuration

class InputAutomationConfigurationFactory extends JObject {
    f_logUtil := JNull
    f_inputAutomationConfiguration := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InputAutomationConfigurationFactory")
            return
        InputAutomationConfigurationFactory.f_instance := InputAutomationConfigurationFactory().jinit_InputAutomationConfigurationFactory_0()
    }

    initFields_InputAutomationConfigurationFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_inputAutomationConfiguration := JNull
    }
    static getInstance_0() {
        return InputAutomationConfigurationFactory.f_instance
    }
    jinit_InputAutomationConfigurationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationConfigurationFactory()
        return this
    }
    init_1(l_abeClientInformation) {
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_INPUT_AUTOMATION_CONFIGURATION := "InputAutomationConfiguration"
        l_file := InputAutomationConfiguration.getFile_0()
        if (l_file.isFile_0()) {
            l_logUtil.putF_3("LoadingConfiguration", l_INPUT_AUTOMATION_CONFIGURATION, l_commonStrings.f_INIT)
            l_jaxbContext := JAXBContext.newInstance_1(InputAutomationConfiguration)
            l_unmarshaller := l_jaxbContext.createUnmarshaller_0()
            l_root := l_unmarshaller.unmarshal_2(StreamSource().jinit_StreamSource_1(FileInputStream().jinit_FileInputStream_1(l_file)), InputAutomationConfiguration)
            this.f_inputAutomationConfiguration := l_root.getValue_0()
            l_inputAutomationModuleConfigurationList := this.f_inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0()
            l_logUtil.putF_3(((("isInstalled: " . JR.boolString(this.f_inputAutomationConfiguration.isInstalled_0())) . " inputAutomationModuleConfigurationList: ") . JR.str(l_inputAutomationModuleConfigurationList)), l_INPUT_AUTOMATION_CONFIGURATION, l_commonStrings.f_INIT)
            if ((l_inputAutomationModuleConfigurationList != JNull)) {
                l_size := l_inputAutomationModuleConfigurationList.size_0()
                l_inputAutomationModuleConfiguration := JNull
                l_index := 0
                jforN78310 := true
                while ((jforN78310 ? (jforN78310 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_inputAutomationModuleConfiguration := l_inputAutomationModuleConfigurationList.get_1(l_index)
                    l_inputAutomationModuleConfiguration.init_1(l_abeClientInformation)
                }
            }
            l_logUtil.putF_3("LoadedConfiguration", l_INPUT_AUTOMATION_CONFIGURATION, l_commonStrings.f_INIT)
        } else {
            l_logUtil.putF_3("New Configuration", l_INPUT_AUTOMATION_CONFIGURATION, l_commonStrings.f_INIT)
            this.f_inputAutomationConfiguration := InputAutomationConfiguration().jinit_InputAutomationConfiguration_0()
        }
    }
}


