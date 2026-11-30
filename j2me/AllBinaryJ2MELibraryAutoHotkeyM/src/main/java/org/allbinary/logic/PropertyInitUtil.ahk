; Generated Code Do Not Modify
; package org.allbinary.logic

class PropertyInitUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PropertyInitUtil")
            return
        PropertyInitUtil.f_instance := PropertyInitUtil().jinit_PropertyInitUtil_0()
    }

    initFields_PropertyInitUtil() {
    }

    jinit_PropertyInitUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PropertyInitUtil()
        return this
    }
    static getInstance_1(l_value) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_logUtil := LogUtil.getInstance_0()
        l_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("PropertyInitUtil: ").appendint_1(l_value).toString_0(), l_logUtil, l_commonStrings.f_CONSTRUCTOR)
        return PropertyInitUtil.f_instance
    }
}


