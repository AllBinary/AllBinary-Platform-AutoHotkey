; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class CachePolicyFactory extends JObject {
    f_NAME := JNull
    f_MAX_TIME_THOUSAND_MAX := JNull
    f_THIRTY_MINUTES_TEN_THOUSAND_MAX := JNull
    f_THIRTY_MINUTES_FIFTY_THOUSAND_MAX := JNull
    f_ONE_MINUTE_FIVE_MAX := JNull
    f_ONE_MINUTE_TEN_MAX := JNull
    f_ONE_MINUTE_ONE_HUNDRED_MAX := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CachePolicyFactory")
            return
        CachePolicyFactory.f_instance := CachePolicyFactory().jinit_CachePolicyFactory_0()
    }

    initFields_CachePolicyFactory() {
        this.f_NAME := "lru"
        this.f_MAX_TIME_THOUSAND_MAX := CachePolicy().jinit_CachePolicy_3(this.f_NAME, Long.f_MAX_VALUE, 1000)
        this.f_THIRTY_MINUTES_TEN_THOUSAND_MAX := CachePolicy().jinit_CachePolicy_3(this.f_NAME, JR.i32(JR.i32(1000 * 60) * 30), 10000)
        this.f_THIRTY_MINUTES_FIFTY_THOUSAND_MAX := CachePolicy().jinit_CachePolicy_3(this.f_NAME, JR.i32(JR.i32(1000 * 60) * 30), 100000)
        this.f_ONE_MINUTE_FIVE_MAX := CachePolicy().jinit_CachePolicy_3(this.f_NAME, JR.i32(JR.i32(1000 * 60) * 1), 5)
        this.f_ONE_MINUTE_TEN_MAX := CachePolicy().jinit_CachePolicy_3(this.f_NAME, JR.i32(JR.i32(1000 * 60) * 1), 10)
        this.f_ONE_MINUTE_ONE_HUNDRED_MAX := CachePolicy().jinit_CachePolicy_3(this.f_NAME, JR.i32(JR.i32(1000 * 60) * 1), 100)
    }

    jinit_CachePolicyFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CachePolicyFactory()
        return this
    }
    static getInstance_0() {
        return CachePolicyFactory.f_instance
    }
}


