; Generated Code Do Not Modify
; package org.allbinary.android

class AndroidInfoFactory extends JObject {
    f_version := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidInfoFactory")
            return
        AndroidInfoFactory.f_instance := AndroidInfoFactory().jinit_AndroidInfoFactory_0()
    }

    initFields_AndroidInfoFactory() {
        this.f_version := JInteger.parseInt_1(Build.f_VERSION.f_SDK)
    }

    jinit_AndroidInfoFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidInfoFactory()
        return this
    }
    static getInstance_0() {
        return AndroidInfoFactory.f_instance
    }
    getVersion_0() {
        return this.f_version
    }
}


