; Generated Code Do Not Modify
; package org.allbinary.logic

class StdUtil extends JObject {
    f_EMPTY_VECTOR := JNull
    f_NULL_TABLE := JNull
    f_NULL_MAP := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StdUtil")
            return
        StdUtil.f_instance := StdUtil().jinit_StdUtil_0()
    }

    initFields_StdUtil() {
        this.f_EMPTY_VECTOR := this.createVector_0()
        this.f_NULL_TABLE := this.createHashtable_0()
        this.f_NULL_MAP := this.createHashMap_0()
    }

    jinit_StdUtil_0() {
        this.jinit_JObject_0()
        this.initFields_StdUtil()
        return this
    }
    static getInstance_0() {
        return StdUtil.f_instance
    }
    createStack_0() {
        return ABStack().jinit_ABStack_0()
    }
    createVector_0() {
        return ABVector().jinit_ABVector_0()
    }
    createHashtable_0() {
        return ABHashtable().jinit_ABHashtable_0()
    }
    createHashMap_0() {
        return ABHashMap().jinit_ABHashMap_0()
    }
}


