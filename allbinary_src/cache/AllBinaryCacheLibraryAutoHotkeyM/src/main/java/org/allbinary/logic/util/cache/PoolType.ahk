; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class PoolType extends JObject {
    f_cacheType := JNull

    initFields_PoolType() {
    }
    jinit_PoolType_1(l_cacheType) {
        this.jinit_JObject_0()
        this.initFields_PoolType()
        this.f_cacheType := l_cacheType
        return this
    }
    getCacheType_0() {
        return this.f_cacheType
    }
    toString_0() {
        l_POOL_TYPE := "PoolType: "
        return (l_POOL_TYPE . this.getCacheType_0().toString_0())
    }
}


