; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class CacheType extends JObject {
    f_vendor := JNull
    f_type := JNull

    initFields_CacheType() {
    }
    jinit_CacheType_2(l_vendor, l_type) {
        this.jinit_JObject_0()
        this.initFields_CacheType()
        this.f_vendor := l_vendor
        this.f_type := l_type
        return this
    }
    getVendor_0() {
        return this.f_vendor
    }
    getType_0() {
        return this.f_type
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("CacheType: Vendor: ")
        l_stringBuffer.append_1(this.getVendor_0())
        l_stringBuffer.append_1(" Type: ")
        l_stringBuffer.append_1(this.getType_0())
        return l_stringBuffer.toString_0()
    }
}


