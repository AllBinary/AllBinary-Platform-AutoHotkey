; Generated Code Do Not Modify
; package org.allbinary.business.user.modules.admin.configuration

class AdminConfiguration extends JObject {
    static jinterfaces := " AdminConfigurationInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_contextConfigurationInterface := JNull

    initFields_AdminConfiguration() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_AdminConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_AdminConfiguration()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_contextConfigurationInterface := ContextConfigurationInterfaceFactory.getInstance_0().getInstance_1(AdminConfigurationData.f_CONTEXTNAME)
        return this
    }
    jinit_AdminConfiguration_1_HttpServletRequest(l_request) {
        this.jinit_JObject_0()
        this.initFields_AdminConfiguration()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.getFormData_1(RequestParams().jinit_RequestParams_1(l_request).toHashMap_0())
        return this
    }
    jinit_AdminConfiguration_1_HashMap(l_storeHashMap) {
        this.jinit_JObject_0()
        this.initFields_AdminConfiguration()
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        this.getFormData_1(l_storeHashMap)
        return this
    }
    getFormData_1(l_storeHashMap) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getFormData")
        this.setContextConfigurationInterface_1(ContextConfiguration().jinit_ContextConfiguration_1(l_storeHashMap))
    }
    write_0() {
        l_contextConfigurationDomDocumentMapping := ContextConfigurationDomDocumentMapping().jinit_ContextConfigurationDomDocumentMapping_1(this.getContextConfigurationInterface_0())
        l_cryptFileWriter := CryptFileWriter().jinit_CryptFileWriter_2(ContextConfigurationData.getInstance_0().f_UNCRYPTED_EXTENSION, ContextConfigurationData.getInstance_0().f_ENCRYPTED_EXTENSION)
        l_cryptFileWriter.write_2(ContextConfigurationPathUtil.getAbPath_1(AdminConfigurationData.f_CONTEXTNAME), l_contextConfigurationDomDocumentMapping.toXmlDoc_0())
    }
    getContextConfigurationInterface_0() {
        return this.f_contextConfigurationInterface
    }
    setContextConfigurationInterface_1(l_contextConfigurationInterface) {
        this.f_contextConfigurationInterface := l_contextConfigurationInterface
    }
    jinit_AdminConfiguration_1(a1) {
        if (JR.isA(a1, "HttpServletRequest"))
            return this.jinit_AdminConfiguration_1_HttpServletRequest(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_AdminConfiguration_1_HashMap(a1)
        return this.jinit_AdminConfiguration_1_HttpServletRequest(a1)
    }
}


