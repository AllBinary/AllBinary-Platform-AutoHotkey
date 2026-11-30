; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class LockedUtil extends JObject {
    static jinterfaces := " LockedUtilInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LockedUtil")
            return
        LockedUtil.f_instance := LockedUtil().jinit_LockedUtil_0()
    }

    initFields_LockedUtil() {
    }

    jinit_LockedUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LockedUtil()
        return this
    }
    static getInstance_0() {
        return LockedUtil.f_instance
    }
    isLocked_0() {
        return false
    }
    isLockedFeature_1(l_lockableFeatrue) {
        return false
    }
}


