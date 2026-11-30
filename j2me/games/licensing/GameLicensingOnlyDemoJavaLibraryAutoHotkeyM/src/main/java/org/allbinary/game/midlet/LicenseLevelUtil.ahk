; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class LicenseLevelUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LicenseLevelUtil")
            return
        LicenseLevelUtil.f_instance := LicenseLevelUtil().jinit_LicenseLevelUtil_0()
    }

    initFields_LicenseLevelUtil() {
    }

    jinit_LicenseLevelUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseLevelUtil()
        return this
    }
    static getInstance_0() {
        return LicenseLevelUtil.f_instance
    }
    getMaxLevel_2(l_maxLevel, l_demoLevel) {
        return l_demoLevel
    }
}


