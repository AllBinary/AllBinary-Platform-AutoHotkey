; Generated Code Do Not Modify
; package org.allbinary.business.context.configuration

class ContextConfigurationInterfaceFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ContextConfigurationInterfaceFactory")
            return
        ContextConfigurationInterfaceFactory.f_instance := ContextConfigurationInterfaceFactory().jinit_ContextConfigurationInterfaceFactory_0()
    }

    initFields_ContextConfigurationInterfaceFactory() {
    }
    static getInstance_0() {
        return ContextConfigurationInterfaceFactory.f_instance
    }
    jinit_ContextConfigurationInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ContextConfigurationInterfaceFactory()
        return this
    }
    getInstance_1_Document(l_document) {
        l_contextConfigurationData := ContextConfigurationData.getInstance_0()
        l_contextConfigurationNode := DomSearchHelper.getNode_2(l_contextConfigurationData.f_NAME, l_document.getChildNodes_0())
        return ContextConfigurationView().jinit_ContextConfigurationView_1(l_contextConfigurationNode).getContextConfigurationInterface_0()
    }
    getInstance_1_String(l_contextName) {
        l_abPath := ContextConfigurationPathUtil.getAbPath_1(l_contextName)
        l_contextConfigurationData := ContextConfigurationData.getInstance_0()
        l_documentString := CryptFileReader().jinit_CryptFileReader_2(l_contextConfigurationData.f_UNCRYPTED_EXTENSION, l_contextConfigurationData.f_ENCRYPTED_EXTENSION).get_1(l_abPath)
        l_document := DomDocumentHelper.create_1(l_documentString)
        return this.getInstance_1(l_document)
    }
    getInstance_1(a1) {
        if (JR.isStr(a1))
            return this.getInstance_1_String(a1)
        if (JR.isA(a1, "Document"))
            return this.getInstance_1_Document(a1)
        return this.getInstance_1_String(a1)
    }
}


