; Generated Code Do Not Modify
; package org.allbinary.graphics

class GPointCircularPool extends BaseCircularPool {

    initFields_GPointCircularPool() {
    }
    jinit_GPointCircularPool_1(l_size) {
        this.jinit_BaseCircularPool_0()
        this.initFields_GPointCircularPool()
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(l_size)
        this.f_OBJECT_ARRAY := JR.newArray(l_size, JNull)
        l_index := JR.i32(l_size - 1)
        jforN66448 := true
        while ((jforN66448 ? (jforN66448 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_OBJECT_ARRAY[l_index + 1] := CustomGPoint.getInstance3_2(0, 0)
        }
        return this
    }
}


