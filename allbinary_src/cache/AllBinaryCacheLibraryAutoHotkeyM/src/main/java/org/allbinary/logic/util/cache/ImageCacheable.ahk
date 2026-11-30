; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class ImageCacheable extends JObject {
    f_name := JNull

    initFields_ImageCacheable() {
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_ImageCacheable_2(l_name, l_anyType) {
        this.jinit_JObject_0()
        this.initFields_ImageCacheable()
        return this
    }
    getKey_0() {
        return this.f_name
    }
    toString_0() {
        return this.f_name
    }
}


