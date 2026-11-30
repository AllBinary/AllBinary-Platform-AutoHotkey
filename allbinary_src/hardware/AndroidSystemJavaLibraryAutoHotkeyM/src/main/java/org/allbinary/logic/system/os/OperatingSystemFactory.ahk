; Generated Code Do Not Modify
; package org.allbinary.logic.system.os

class OperatingSystemFactory extends JObject {
    f_logUtil := JNull
    f_genericOperatingSystem := JNull
    f_hasDetected := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OperatingSystemFactory")
            return
        OperatingSystemFactory.f_instance := OperatingSystemFactory().jinit_OperatingSystemFactory_0()
    }

    initFields_OperatingSystemFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_genericOperatingSystem := NoOperatingSystem.f_NO_OPERATING_SYSTEM
        this.f_hasDetected := false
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
            l_systemProperties := SystemProperties.getInstance_0()
            l_osName := l_systemProperties.getName_0()
            if ((!this.f_hasDetected)) {
                this.f_hasDetected := true
                if ((l_osName.indexOf_1(OperatingSystems.getInstance_0().f_ANDROID) >= 0)) {
                    this.f_logUtil.putF_3("Found a Android OS", this, l_commonStrings.f_GET_INSTANCE)
                    this.f_genericOperatingSystem := AndroidOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
                    this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Operating System Info: ").append_1(this.f_genericOperatingSystem.toString_0()).toString_0(), this, l_commonStrings.f_GET_INSTANCE)
                } else if ((l_osName.indexOf_1(OperatingSystems.getInstance_0().f_HARMONY) >= 0)) {
                    this.f_logUtil.putF_3("Found a Harmony OS", this, l_commonStrings.f_GET_INSTANCE)
                    this.f_genericOperatingSystem := AndroidOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
                    this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Operating System Info: ").append_1(this.f_genericOperatingSystem.toString_0()).toString_0(), this, l_commonStrings.f_GET_INSTANCE)
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1("OS Not Supported: ").append_1(l_osName).toString_0()))
                }
            }
        } catch Any as jcaughtN68410e {
            jcaughtN68410 := JR.caught(jcaughtN68410e)
            if (JR.instanceOf(jcaughtN68410, "Exception")) {
                l_e := jcaughtN68410
            this.f_genericOperatingSystem := NoOperatingSystem.f_NO_OPERATING_SYSTEM
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            } else {
                throw jcaughtN68410
            }
        }
        return this.f_genericOperatingSystem
    }
}


