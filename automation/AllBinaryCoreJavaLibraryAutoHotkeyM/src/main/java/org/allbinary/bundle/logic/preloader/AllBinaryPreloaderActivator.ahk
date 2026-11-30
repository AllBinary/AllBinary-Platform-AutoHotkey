; Generated Code Do Not Modify
; package org.allbinary.bundle.logic.preloader

class AllBinaryPreloaderActivator extends JObject {
    static jinterfaces := " BundleActivator "
    f_logUtil := JNull
    f_commonStrings := JNull
    static f_context := JNull
    static f_CRYPT_REGISTRY_NAME := "bundle.abcs.logic.system.loader.CryptService"

    initFields_AllBinaryPreloaderActivator() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_AllBinaryPreloaderActivator_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinaryPreloaderActivator()
        return this
    }
    static getBundleContext_0() {
        return AllBinaryPreloaderActivator.f_context
    }
    start_1(l_context) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "start")
            AllBinaryPreloaderActivator.f_context := l_context
            this.registerAsService_0()
        } catch Any as jcaughtN69282e {
            jcaughtN69282 := JR.caught(jcaughtN69282e)
            if (JR.instanceOf(jcaughtN69282, "Exception")) {
                l_e := jcaughtN69282
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "start", l_e)
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69282
            }
        }
    }
    registerAsService_0() {
        l_properties := StdUtil.getInstance_0().createHashtable_0()
        l_serviceRegistration := AllBinaryPreloaderActivator.f_context.registerService_3(AllBinaryPreloaderActivator.f_CRYPT_REGISTRY_NAME, CryptServiceFactory().jinit_CryptServiceFactory_0(), l_properties)
        l_serviceReference := l_serviceRegistration.getReference_0()
        l_serviceReference := AllBinaryPreloaderActivator.f_context.getServiceReference_1(AllBinaryPreloaderActivator.f_CRYPT_REGISTRY_NAME)
        if ((l_serviceReference == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("No Such Service Reference"))
        }
    }
    stop_1(l_context) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "stop")
    }
}


