; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class BaseCircularPool extends JObject {
    f_circularIndexUtil := JNull
    f_OBJECT_ARRAY := JNull

    initFields_BaseCircularPool() {
        this.f_circularIndexUtil := CircularIndexUtil.f_NULL_CIRCULAR_INDEX_UTIL
        this.f_OBJECT_ARRAY := NullUtil.getInstance_0().f_NULL_OBJECT_ARRAY
    }

    jinit_BaseCircularPool_0() {
        this.jinit_JObject_0()
        this.initFields_BaseCircularPool()
        return this
    }
    getNextInstance_0() {
        l_anyType := this.f_OBJECT_ARRAY[this.f_circularIndexUtil.getIndex_0() + 1]
        this.f_circularIndexUtil.next_0()
        return l_anyType
    }
    init_1(l_allBinaryObjectFactoryInterface) {
        this.f_circularIndexUtil.setIndex_1(0)
        l_size := this.f_circularIndexUtil.getSize_0()
        l_index := 0
        jforN66715 := true
        while ((jforN66715 ? (jforN66715 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_OBJECT_ARRAY[l_index + 1] := l_allBinaryObjectFactoryInterface.getInstance_0()
        }
    }
    getInstance_1(l_index) {
        return this.f_OBJECT_ARRAY[l_index + 1]
    }
}


