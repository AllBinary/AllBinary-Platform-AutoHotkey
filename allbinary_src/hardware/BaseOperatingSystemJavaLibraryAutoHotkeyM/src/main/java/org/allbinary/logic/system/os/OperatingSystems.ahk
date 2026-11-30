; Generated Code Do Not Modify
; package org.allbinary.logic.system.os

class OperatingSystems extends JObject {
    f_LINUX := JNull
    f_WINDOWS := JNull
    f_SOLARIS := JNull
    f_WINDOWS2000 := JNull
    f_WINDOWS_NT := JNull
    f_WINDOWS_10 := JNull
    f_WINDOWS_11 := JNull
    f_WINDOWS_VISTA := JNull
    f_WINDOWS_XP := JNull
    f_ANDROID := JNull
    f_HARMONY := JNull
    f_unknownSpecificOSAllowed := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OperatingSystems")
            return
        OperatingSystems.f_instance := OperatingSystems().jinit_OperatingSystems_0()
    }

    initFields_OperatingSystems() {
        this.f_LINUX := "Linux"
        this.f_WINDOWS := "Windows"
        this.f_SOLARIS := "Solaris"
        this.f_WINDOWS2000 := "Windows 2000"
        this.f_WINDOWS_NT := "Windows NT"
        this.f_WINDOWS_10 := "Windows 10"
        this.f_WINDOWS_11 := "Windows 11"
        this.f_WINDOWS_VISTA := "Windows Vista"
        this.f_WINDOWS_XP := "Windows XP"
        this.f_ANDROID := this.f_LINUX
        this.f_HARMONY := "HarmonyOS"
        this.f_unknownSpecificOSAllowed := true
    }
    jinit_OperatingSystems_0() {
        this.jinit_JObject_0()
        this.initFields_OperatingSystems()
        return this
    }
    isUnknownSpecificOSAllowed_0() {
        return this.f_unknownSpecificOSAllowed
    }
    setUnknownSpecificOSAllowed_1(l_aUnknownSpecificOSAllowed) {
        this.f_unknownSpecificOSAllowed := l_aUnknownSpecificOSAllowed
    }
    static getInstance_0() {
        return OperatingSystems.f_instance
    }
}


