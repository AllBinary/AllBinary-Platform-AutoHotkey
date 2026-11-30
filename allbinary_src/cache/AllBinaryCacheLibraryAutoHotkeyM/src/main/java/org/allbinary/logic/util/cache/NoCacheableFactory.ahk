; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class NoCacheableFactory extends JObject {
    static jinterfaces := " CacheableInterfaceFactoryInterface "

    initFields_NoCacheableFactory() {
    }
    jinit_NoCacheableFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NoCacheableFactory()
        return this
    }
    getInstance_1(l_key) {
        throw JR.throwable(Exception().jinit_Exception_1("This Factory Does Not"))
    }
}


