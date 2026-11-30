; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class CacheTypeFactory extends JObject {
    f_NO_CACHE := JNull
    f_CACHE := JNull
    f_SET := JNull
    f_CACHE_VECTOR := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CacheTypeFactory")
            return
        CacheTypeFactory.f_instance := CacheTypeFactory().jinit_CacheTypeFactory_0()
    }

    initFields_CacheTypeFactory() {
        this.f_NO_CACHE := CacheType().jinit_CacheType_2(StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_CACHE := CacheType().jinit_CacheType_2(StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING)
        this.f_SET := CacheType().jinit_CacheType_2(StringUtil.getInstance_0().f_EMPTY_STRING, "Set")
        this.f_CACHE_VECTOR := CacheType().jinit_CacheType_2(StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING)
    }

    jinit_CacheTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CacheTypeFactory()
        return this
    }
    static getInstance_0() {
        return CacheTypeFactory.f_instance
    }
}


