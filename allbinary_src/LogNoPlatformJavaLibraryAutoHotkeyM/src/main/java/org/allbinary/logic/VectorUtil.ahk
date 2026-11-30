; Generated Code Do Not Modify
; package org.allbinary.logic

class VectorUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "VectorUtil")
            return
        VectorUtil.f_instance := VectorUtil().jinit_VectorUtil_0()
    }

    initFields_VectorUtil() {
    }

    jinit_VectorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_VectorUtil()
        return this
    }
    static getInstance_0() {
        return VectorUtil.f_instance
    }
    getSize_1(l_anyType) {
        l_vector := l_anyType
        return l_vector.size_0()
    }
    elementAt_2(l_anyType, l_index) {
        l_vector := l_anyType
        return l_vector.elementAt_1(l_index)
    }
}


