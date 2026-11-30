; Generated Code Do Not Modify
; package org.allbinary.util

class EnumerationUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "EnumerationUtil")
            return
        EnumerationUtil.f_instance := EnumerationUtil().jinit_EnumerationUtil_0()
    }

    initFields_EnumerationUtil() {
    }

    jinit_EnumerationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_EnumerationUtil()
        return this
    }
    static getInstance_0() {
        return EnumerationUtil.f_instance
    }
    hasMoreElements_1(l_enumeration) {
        return l_enumeration.hasMoreElements_0()
    }
    nextElement_1(l_enumeration) {
        return l_enumeration.nextElement_0()
    }
    getAsArray_1(l_enumeration) {
        l_basicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        while (this.hasMoreElements_1(l_enumeration)) {
            l_basicArrayList.add_1(this.nextElement_1(l_enumeration))
        }
        return l_basicArrayList.toArray_0()
    }
}


