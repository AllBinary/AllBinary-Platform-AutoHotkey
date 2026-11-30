; Generated Code Do Not Modify
; package org.allbinary.layer

class AllBinaryLayerCircularPool extends BaseCircularPool {

    initFields_AllBinaryLayerCircularPool() {
    }
    jinit_AllBinaryLayerCircularPool_0() {
        this.jinit_BaseCircularPool_0()
        this.initFields_AllBinaryLayerCircularPool()
        return this
    }
    initAllBinaryLayerCircularPool_2(l_allbinaryLayerFactoryInterface, l_total) {
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(l_total)
        this.f_OBJECT_ARRAY := JR.newArray(l_total, JNull)
        l_localIndex := 0
        jforN66938 := true
        while ((jforN66938 ? (jforN66938 := false, true) : (l_localIndex++, true)) && ((l_localIndex < l_total))) {
            this.f_OBJECT_ARRAY[l_localIndex + 1] := l_allbinaryLayerFactoryInterface.getInstance_0()
        }
    }
}


