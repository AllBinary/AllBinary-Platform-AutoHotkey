; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware

class SystemHardwareFactory extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_hardwareInterface := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SystemHardwareFactory")
            return
        SystemHardwareFactory.f_instance := SystemHardwareFactory().jinit_SystemHardwareFactory_0()
    }

    initFields_SystemHardwareFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_hardwareInterface := NoHardware.getInstance_0()
    }
    static getInstance_0() {
        return SystemHardwareFactory.f_instance
    }
    jinit_SystemHardwareFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SystemHardwareFactory()
        return this
    }
    getInstance_1(l_operatingSystemInterface) {
        try {
            if ((JR.eq(this.f_hardwareInterface, NoHardware.getInstance_0()))) {
                this.f_hardwareInterface := HardwareFactory.getInstance_0().getInstance_1(l_operatingSystemInterface)
            }
            this.f_logUtil.putF_3("Found Hardware", this, this.f_commonStrings.f_CONSTRUCTOR)
        } catch Any as jcaughtN68506e {
            jcaughtN68506 := JR.caught(jcaughtN68506e)
            if (JR.instanceOf(jcaughtN68506, "Exception")) {
                l_e := jcaughtN68506
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN68506
            }
        }
        return this.f_hardwareInterface
    }
    static static_toString_0() {
        l_systemHardwareFactory := SystemHardwareFactory.getInstance_0()
        l_osBuffer := StringMaker().jinit_StringMaker_0()
        l_osBuffer.append_1("Hardware Info: `n")
        if ((l_systemHardwareFactory.f_hardwareInterface != JNull)) {
            l_osBuffer.append_1(l_systemHardwareFactory.f_hardwareInterface.toString_0())
        } else {
            l_osBuffer.append_1(StringUtil.getInstance_0().f_NULL_STRING)
        }
        return l_osBuffer.toString_0()
    }
}


