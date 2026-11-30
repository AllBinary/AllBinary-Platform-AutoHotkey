; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class PartnerIdentifierFileUtil extends JObject {
    f_logUtil := JNull
    f_FILE_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PartnerIdentifierFileUtil")
            return
        PartnerIdentifierFileUtil.f_instance := PartnerIdentifierFileUtil().jinit_PartnerIdentifierFileUtil_0()
    }

    initFields_PartnerIdentifierFileUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_FILE_NAME := "partner.txt"
    }

    jinit_PartnerIdentifierFileUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PartnerIdentifierFileUtil()
        return this
    }
    static getInstance_0() {
        return PartnerIdentifierFileUtil.f_instance
    }
    get_0() {
        try {
            l_resourceUtil := ResourceUtil.getInstance_0()
            l_partnerString := StringUtil.getInstance_0().f_EMPTY_STRING
            return l_partnerString
        } catch Any as jcaughtN68549e {
            jcaughtN68549 := JR.caught(jcaughtN68549e)
            if (JR.instanceOf(jcaughtN68549, "Exception")) {
                l_e := jcaughtN68549
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET, l_e)
            return StringUtil.getInstance_0().f_NULL_STRING
            } else {
                throw jcaughtN68549
            }
        }
    }
}


