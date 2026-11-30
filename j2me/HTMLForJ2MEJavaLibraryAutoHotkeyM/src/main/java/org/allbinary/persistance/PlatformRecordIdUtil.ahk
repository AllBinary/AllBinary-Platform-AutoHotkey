; Generated Code Do Not Modify
; package org.allbinary.persistance

class PlatformRecordIdUtil extends JObject {
    f_PLATFORM_SHORT_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PlatformRecordIdUtil")
            return
        PlatformRecordIdUtil.f_instance := PlatformRecordIdUtil().jinit_PlatformRecordIdUtil_0()
    }

    initFields_PlatformRecordIdUtil() {
        this.f_PLATFORM_SHORT_NAME := "HTML"
    }

    jinit_PlatformRecordIdUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PlatformRecordIdUtil()
        return this
    }
    static getInstance_0() {
        return PlatformRecordIdUtil.f_instance
    }
    getRecordId_2(l_abeClientInformation, l_baseRecordId) {
        return StringMaker().jinit_StringMaker_0().append_1(l_abeClientInformation.toShortString_0()).append_1(CommonSeps.getInstance_0().f_UNDERSCORE).append_1(this.f_PLATFORM_SHORT_NAME).append_1(l_baseRecordId).toString_0()
    }
}


