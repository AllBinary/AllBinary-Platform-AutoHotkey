; Generated Code Do Not Modify
; package org.allbinary.logic

class NullUtil extends JObject {
    f_NULL_OBJECT := JNull
    f_NULL_CLASS := JNull
    f_NULL_OBJECT_ARRAY := JNull
    f_NULL_CHAR_ARRAY := JNull
    f_NULL_BYTE_ARRAY := JNull
    f_NULL_SHORT_ARRAY_ARRAY := JNull
    f_NULL_INT_ARRAY := JNull
    f_NULL_INT_ARRAY_ARRAY := JNull
    f_NULL_INT_ARRAY_ARRAY_ARRAY := JNull
    f_NULL_FLOAT_ARRAY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NullUtil")
            return
        NullUtil.f_instance := NullUtil().jinit_NullUtil_0()
    }

    initFields_NullUtil() {
        this.f_NULL_OBJECT := JObject().jinit_JObject_0()
        this.f_NULL_CLASS := JR.getClass(this.f_NULL_OBJECT)
        this.f_NULL_OBJECT_ARRAY := JR.newArray(0, JNull)
        this.f_NULL_CHAR_ARRAY := JR.newArray(0, 0)
        this.f_NULL_BYTE_ARRAY := JR.newArray(0, 0)
        this.f_NULL_SHORT_ARRAY_ARRAY := JR.newArray2(0, 0, 0)
        this.f_NULL_INT_ARRAY := JR.newArray(0, 0)
        this.f_NULL_INT_ARRAY_ARRAY := JR.newArray2(0, 0, 0)
        this.f_NULL_INT_ARRAY_ARRAY_ARRAY := JR.newArray3(0, 0, 0, 0)
        this.f_NULL_FLOAT_ARRAY := JR.newArray(0, 0.0)
    }

    jinit_NullUtil_0() {
        this.jinit_JObject_0()
        this.initFields_NullUtil()
        return this
    }
    static getInstance_0() {
        return NullUtil.f_instance
    }
}


