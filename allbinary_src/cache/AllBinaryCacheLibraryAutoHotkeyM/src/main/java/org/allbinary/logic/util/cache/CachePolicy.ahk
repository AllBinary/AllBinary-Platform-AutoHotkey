; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class CachePolicy extends JObject {
    f_name := JNull
    f_maxTime := 0
    f_maxSize := 0

    initFields_CachePolicy() {
    }
    jinit_CachePolicy_3(l_name, l_maxTime, l_maxSize) {
        this.jinit_JObject_0()
        this.initFields_CachePolicy()
        this.f_name := l_name
        this.setMaxTime_1(l_maxTime)
        this.setMaxSize_1(l_maxSize)
        return this
    }
    getMaxTime_0() {
        return this.f_maxTime
    }
    setMaxTime_1(l_maxTime) {
        this.f_maxTime := l_maxTime
    }
    getMaxSize_0() {
        return this.f_maxSize
    }
    setMaxSize_1(l_maxSize) {
        this.f_maxSize := l_maxSize
    }
    getName_0() {
        return this.f_name
    }
}


