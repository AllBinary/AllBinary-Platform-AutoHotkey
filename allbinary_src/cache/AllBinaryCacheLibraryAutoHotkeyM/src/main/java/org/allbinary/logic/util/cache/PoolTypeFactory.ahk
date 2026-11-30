; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class PoolTypeFactory extends JObject {
    f_VECTOR_POOL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PoolTypeFactory")
            return
        PoolTypeFactory.f_instance := PoolTypeFactory().jinit_PoolTypeFactory_0()
    }

    initFields_PoolTypeFactory() {
        this.f_VECTOR_POOL := PoolType().jinit_PoolType_1(CacheTypeFactory.getInstance_0().f_NO_CACHE)
    }

    jinit_PoolTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PoolTypeFactory()
        return this
    }
    static getInstance_0() {
        return PoolTypeFactory.f_instance
    }
}


