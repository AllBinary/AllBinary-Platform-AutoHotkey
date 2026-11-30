; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LicenseUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LicenseUtil")
            return
        LicenseUtil.f_instance := LicenseUtil().jinit_LicenseUtil_0()
    }

    initFields_LicenseUtil() {
    }

    jinit_LicenseUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseUtil()
        return this
    }
    static getInstance_0() {
        return LicenseUtil.f_instance
    }
    init_0() {
    }
    isRunning_0() {
        return false
    }
    setRunning_1(l_running) {
    }
    shouldWait_1(l_commandListener) {
        return this.isRunning_0()
    }
}


