; Generated Code Do Not Modify
; package org.allbinary.bundle.logic.system.loader

class CryptServiceFactory extends JObject {
    static jinterfaces := " ServiceFactory "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_cryptService := JNull

    initFields_CryptServiceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_cryptService := CryptService().jinit_CryptService_0()
    }
    jinit_CryptServiceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CryptServiceFactory()
        return this
    }
    getService_2(l_bundle, l_registration) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getService")
        return this.f_cryptService
    }
    ungetService_3(l_bundle, l_registration, l_service) {
    }
}


