; Generated Code Do Not Modify
; package org.allbinary.logic.system.security

class AbKeys extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbKeys")
            return
        AbKeys.f_instance := AbKeys().jinit_AbKeys_0()
    }

    initFields_AbKeys() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return AbKeys.f_instance
    }
    jinit_AbKeys_0() {
        this.jinit_JObject_0()
        this.initFields_AbKeys()
        return this
    }
    getKey_2(l_abeClientInformation, l_keyName) {
        try {
            this.f_logUtil.putF_3(("Getting Key: " . l_keyName), this, "getKey")
            if (((((l_keyName.compareTo_1("DirectX 8") == 0) || (l_keyName.compareTo_1("DirectX") == 0)) || (l_keyName.compareTo_1("Low Level") == 0)) || (l_keyName.compareTo_1("System Drivers") == 0))) {
                return "Temp For Input Library"
            }
            return AbeLicenseInterfaceFactory.getInstance_0().getLicenseInstance_1(l_abeClientInformation).getKey_1(l_keyName)
        } catch Any as jcaughtN68336e {
            jcaughtN68336 := JR.caught(jcaughtN68336e)
            if (JR.instanceOf(jcaughtN68336, "LicensingException")) {
                l_e := jcaughtN68336
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN68336, "Exception")) {
                l_e := jcaughtN68336
            this.f_logUtil.put_4("Licensing Failure", this, "getKey()", l_e)
            throw JR.throwable(LicensingException().jinit_LicensingException_1("Unknown License Failure"))
            } else {
                throw jcaughtN68336
            }
        }
    }
}


