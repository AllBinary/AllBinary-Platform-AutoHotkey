; Generated Code Do Not Modify
; package org.allbinary

class AndroidUtil extends JObject {
    static f_NULL_ACTIVITY := JNull
    static f_version := 0

    static __New() {
        if (this.Prototype.__Class != "AndroidUtil")
            return
        AndroidUtil.f_NULL_ACTIVITY := Activity().jinit_Activity_0()
        AndroidUtil.f_version := JInteger.parseInt_1(Build.f_VERSION.f_SDK)
    }

    initFields_AndroidUtil() {
    }

    jinit_AndroidUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidUtil()
        return this
    }
    static isMemoryRestrictive_0() {
        if ((AndroidUtil.f_version < 30)) {
            return true
        }
        return false
    }
    static isAndroid_0() {
        return true
    }
}


