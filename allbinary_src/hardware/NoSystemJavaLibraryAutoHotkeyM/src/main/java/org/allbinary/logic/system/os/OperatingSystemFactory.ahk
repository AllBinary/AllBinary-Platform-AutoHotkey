; Generated Code Do Not Modify
; package org.allbinary.logic.system.os

class OperatingSystemFactory extends JObject {
    f_logUtil := JNull
    f_genericOperatingSystem := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OperatingSystemFactory")
            return
        OperatingSystemFactory.f_instance := OperatingSystemFactory().jinit_OperatingSystemFactory_0()
    }

    initFields_OperatingSystemFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_genericOperatingSystem := NoOperatingSystem.f_NO_OPERATING_SYSTEM
    }
    static getInstance_0() {
        return OperatingSystemFactory.f_instance
    }
    jinit_OperatingSystemFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OperatingSystemFactory()
        return this
    }
    getOperatingSystemInstance_0() {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            l_osString := StringMaker().jinit_StringMaker_0().append_1("OperatingSystem Info: ").append_1(this.f_genericOperatingSystem.toString_0()).toString_0()
            System.f_out.println_1(l_osString)
            this.f_logUtil.putF_3(l_osString, this, l_commonStrings.f_GET_INSTANCE)
        } catch Any as jcaughtN68089e {
            jcaughtN68089 := JR.caught(jcaughtN68089e)
            if (JR.instanceOf(jcaughtN68089, "Exception")) {
                l_e := jcaughtN68089
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            } else {
                throw jcaughtN68089
            }
        }
        return this.f_genericOperatingSystem
    }
}


