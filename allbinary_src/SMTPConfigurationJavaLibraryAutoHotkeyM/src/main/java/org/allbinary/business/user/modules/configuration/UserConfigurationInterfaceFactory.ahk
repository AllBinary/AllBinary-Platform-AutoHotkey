; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.configuration

class UserConfigurationInterfaceFactory extends JObject {
    static f_configurationName := "DefaultUserConfiguration"

    initFields_UserConfigurationInterfaceFactory() {
    }
    jinit_UserConfigurationInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_UserConfigurationInterfaceFactory()
        return this
    }
    static getInstance_1_Document(l_document) {
        l_configurationNode := DomSearchHelper.getNode_2(UserConfigurationData.f_NAME, l_document.getChildNodes_0())
        return UserConfigurationView().jinit_UserConfigurationView_1(l_configurationNode).getUserConfigurationInterface_0()
    }
    static getInstance_1_UserRole(l_userRole) {
        l_abPath := AbPath().jinit_AbPath_2((URLGLOBALS.getMainPath_0() . FREEBLISKET_PATH_GLOBALS.getInstance_0().f_USERCONFIGURATIONPATH), (((UserConfigurationInterfaceFactory.f_configurationName . l_userRole.toString_0()) . AbPathData.getInstance_0().f_EXTENSION_SEP) . UserConfigurationData.f_UNCRYPTED_EXTENSION))
        l_documentString := CryptFileReader().jinit_CryptFileReader_2(UserConfigurationData.f_UNCRYPTED_EXTENSION, UserConfigurationData.f_ENCRYPTED_EXTENSION).get_1(l_abPath)
        l_document := DomDocumentHelper.create_1(l_documentString)
        return UserConfigurationInterfaceFactory.getInstance_1(l_document)
    }
    static getInstance_0() {
        return UserConfiguration().jinit_UserConfiguration_0()
    }
    static getInstance_1(a1) {
        if (JR.isA(a1, "Document"))
            return this.getInstance_1_Document(a1)
        if (JR.isA(a1, "UserRole"))
            return this.getInstance_1_UserRole(a1)
        return this.getInstance_1_Document(a1)
    }
}


