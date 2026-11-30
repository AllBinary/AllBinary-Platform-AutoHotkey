; Generated Code Do Not Modify
; package org.allbinary.logic.util.event

class AllBinaryEventCircularPool extends BaseCircularPool {

    initFields_AllBinaryEventCircularPool() {
    }
    jinit_AllBinaryEventCircularPool_1(l_max) {
        this.jinit_BaseCircularPool_0()
        this.initFields_AllBinaryEventCircularPool()
        this.f_OBJECT_ARRAY := JR.newArray(l_max, JNull)
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(l_max)
        return this
    }
    initAllBinaryEventCircularPool_1(l_allBinaryEventObjectFactoryInterface) {
        this.f_circularIndexUtil.setIndex_1(0)
        l_size := this.f_circularIndexUtil.getSize_0()
        l_index := 0
        jforN66458 := true
        while ((jforN66458 ? (jforN66458 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_OBJECT_ARRAY[l_index + 1] := l_allBinaryEventObjectFactoryInterface.getInstance_0()
        }
    }
}


