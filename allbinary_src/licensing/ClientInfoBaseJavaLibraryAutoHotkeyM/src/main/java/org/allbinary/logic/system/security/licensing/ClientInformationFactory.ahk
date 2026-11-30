; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class ClientInformationFactory extends JObject {

    initFields_ClientInformationFactory() {
    }

    jinit_ClientInformationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ClientInformationFactory()
        return this
    }
    getInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_logUtil.putF_3(l_commonStrings.f_NOT_IMPLEMENTED, this, l_commonStrings.f_GET_INSTANCE)
        l_stringUtil := StringUtil.getInstance_0()
        return ClientInformation().jinit_ClientInformation_4(l_stringUtil.f_NULL_STRING, l_stringUtil.f_NULL_STRING, l_stringUtil.f_NULL_STRING, l_stringUtil.f_NULL_STRING)
    }
}


