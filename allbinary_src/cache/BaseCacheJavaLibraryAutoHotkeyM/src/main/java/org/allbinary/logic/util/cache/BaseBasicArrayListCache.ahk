; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class BaseBasicArrayListCache extends JObject {
    f_list := JNull

    initFields_BaseBasicArrayListCache() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_BaseBasicArrayListCache_0() {
        this.jinit_JObject_0()
        this.initFields_BaseBasicArrayListCache()
        return this
    }
    log_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("S: ")
        l_stringBuffer.appendint_1(this.f_list.size_0())
        return l_stringBuffer.toString_0()
    }
}


