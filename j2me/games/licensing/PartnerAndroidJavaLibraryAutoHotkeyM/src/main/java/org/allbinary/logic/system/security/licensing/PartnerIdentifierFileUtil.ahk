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
            l_inputStream := l_resourceUtil.getResourceAsStream_1(this.f_FILE_NAME)
            l_inputStreamReader := InputStreamReader().jinit_InputStreamReader_1(l_inputStream)
            l_chars := JR.newArray(30, 0)
            l_size := l_inputStreamReader.read_1(l_chars)
            l_partnerString := StringUtil.getInstance_0().f_EMPTY_STRING
            if ((l_size > 0)) {
                l_partnerString := JString.newString_3(l_chars, 0, l_size)
            }
            l_inputStreamReader.close_0()
            return l_partnerString
        } catch Any as jcaughtN69623e {
            jcaughtN69623 := JR.caught(jcaughtN69623e)
            if (JR.instanceOf(jcaughtN69623, "Exception")) {
                l_e := jcaughtN69623
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET, l_e)
            return StringUtil.getInstance_0().f_NULL_STRING
            } else {
                throw jcaughtN69623
            }
        }
    }
}


