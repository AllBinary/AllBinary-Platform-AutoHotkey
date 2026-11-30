; Generated Code Do Not Modify
; package org.allbinary.logic.system.hardware

class HardwareFactory extends JObject {
    f_logUtil := JNull
    f_tsUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HardwareFactory")
            return
        HardwareFactory.f_instance := HardwareFactory().jinit_HardwareFactory_0()
    }

    initFields_HardwareFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
    }
    static getInstance_0() {
        return HardwareFactory.f_instance
    }
    jinit_HardwareFactory_0() {
        this.jinit_JObject_0()
        this.initFields_HardwareFactory()
        return this
    }
    getInstance_1(l_os) {
        try {
            l_operatingSystems := OperatingSystems.getInstance_0()
            if ((this.f_tsUtil.compareTo_2(l_os.getName_0(), l_operatingSystems.f_ANDROID) == 0)) {
                return AndroidHardware().jinit_AndroidHardware_0()
            } else if ((this.f_tsUtil.compareTo_2(l_os.getName_0(), l_operatingSystems.f_HARMONY) == 0)) {
                return AndroidHardware().jinit_AndroidHardware_0()
            }
            throw JR.throwable(Exception().jinit_Exception_1(("No Hardware Imp for: " . l_os.getName_0())))
        } catch Any as jcaughtN68704e {
            jcaughtN68704 := JR.caught(jcaughtN68704e)
            if (JR.instanceOf(jcaughtN68704, "Exception")) {
                l_e := jcaughtN68704
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4("Ignoring Exception Returning NoHardware", this, l_commonStrings.f_GET_INSTANCE, l_e)
            return NoHardware().jinit_NoHardware_0()
            } else {
                throw jcaughtN68704
            }
        }
    }
}


