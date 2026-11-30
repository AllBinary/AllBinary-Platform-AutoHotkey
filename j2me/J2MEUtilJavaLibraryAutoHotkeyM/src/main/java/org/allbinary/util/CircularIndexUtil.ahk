; Generated Code Do Not Modify
; package org.allbinary.util

class CircularIndexUtil extends JObject {
    f_index := 0
    f_lastIndex := 0
    f_size := 0
    static f_NULL_CIRCULAR_INDEX_UTIL := JNull

    static __New() {
        if (this.Prototype.__Class != "CircularIndexUtil")
            return
        CircularIndexUtil.f_NULL_CIRCULAR_INDEX_UTIL := CircularIndexUtil().jinit_CircularIndexUtil_2(0, 0)
    }

    initFields_CircularIndexUtil() {
        this.f_index := 0
        this.f_lastIndex := 0
        this.f_size := 0
    }
    jinit_CircularIndexUtil_2(l_index, l_size) {
        this.jinit_JObject_0()
        this.initFields_CircularIndexUtil()
        this.setSize_1(l_size)
        this.setIndex_1(l_index)
        return this
    }
    next_0() {
        if ((this.f_index >= this.f_lastIndex)) {
            this.f_index := 0
        } else {
            this.f_index++
        }
        return this.f_index
    }
    previous_0() {
        if ((this.f_index < 1)) {
            this.f_index := this.f_lastIndex
        } else {
            this.f_index--
        }
        return this.f_index
    }
    setIndex_1(l_index) {
        if ((l_index > this.f_lastIndex)) {
            return
        }
        this.f_index := l_index
    }
    getIndex_0() {
        return this.f_index
    }
    static createInstance_1(l_max) {
        return CircularIndexUtil().jinit_CircularIndexUtil_2(0, l_max)
    }
    static createInstanceAt_2(l_index, l_max) {
        return CircularIndexUtil().jinit_CircularIndexUtil_2(l_index, l_max)
    }
    setSize_1(l_size) {
        this.f_size := l_size
        this.f_lastIndex := JR.i32(l_size - 1)
        this.f_index := 0
    }
    getSize_0() {
        return this.f_size
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_INDEX_LABEL).appendint_1(this.f_index).append_1("lastIndex: ").appendint_1(this.f_lastIndex).append_1("size: ").appendint_1(this.f_size).toString_0()
    }
}


