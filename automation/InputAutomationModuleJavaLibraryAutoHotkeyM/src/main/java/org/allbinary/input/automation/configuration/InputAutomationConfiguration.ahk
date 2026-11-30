; Generated Code Do Not Modify
; package org.allbinary.input.automation.configuration

class InputAutomationConfiguration extends JObject {
    f_logUtil := JNull
    f_installed := false
    f_inputAutomationModuleConfigurationList := JNull
    static f_FILENAME := "InputAutomationConfig.xml"

    initFields_InputAutomationConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_InputAutomationConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_InputAutomationConfiguration()
        return this
    }
    static getFile_0() {
        return JFile().jinit_JFile_1(InputAutomationConfiguration.f_FILENAME)
    }
    isInstalled_0() {
        return this.f_installed
    }
    setInstalled_1(l_installed) {
        this.f_installed := l_installed
        this.f_logUtil.putF_3(("Installed: " . JR.boolString(l_installed)), this, "setIntalled")
    }
    getInputAutomationModuleConfigurationList_0() {
        return this.f_inputAutomationModuleConfigurationList
    }
    save_0() {
        l_document := DomDocumentHelper.create_0()
        l_file := JFile().jinit_JFile_1(InputAutomationConfiguration.f_FILENAME)
        FileUtil.getInstance_0().copy_2(AbPath().jinit_AbPath_2(l_file.getAbsolutePath_0(), StringUtil.getInstance_0().f_EMPTY_STRING), AbPath().jinit_AbPath_2((l_file.getAbsolutePath_0() . ".bak.xml"), StringUtil.getInstance_0().f_EMPTY_STRING))
        l_jaxbContext := JAXBContext.newInstance_1(InputAutomationConfiguration)
        l_marshaller := l_jaxbContext.createMarshaller_0()
        l_marshaller.setProperty_2(Marshaller.f_JAXB_FORMATTED_OUTPUT, true)
        l_marshaller.marshal_2(this, l_document)
        DomDocumentFileHelper.save_2(FileWrapperUtil.wrapFile_1(l_file), l_document)
    }
}


