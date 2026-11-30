; Generated Code Do Not Modify
; package org.allbinary.util

class BasicArrayListS extends BasicArrayList {

    initFields_BasicArrayListS() {
    }
    jinit_BasicArrayListS_1(l_size) {
        this.jinit_BasicArrayList_1(NullUtil.getInstance_0().f_NULL_OBJECT_ARRAY)
        this.initFields_BasicArrayListS()
        if ((l_size < 0)) {
            throw JR.throwable(IllegalArgumentException().jinit_IllegalArgumentException_1(StringMaker().jinit_StringMaker_0().append_1("Init Size Exception: ").appendint_1(l_size).toString_0()))
        }
        this.f_objectArray := JR.newArray(l_size, JNull)
        return this
    }
}


