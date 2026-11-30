; Generated Code Do Not Modify
; package org.allbinary

class J2SEUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "J2SEUtil")
            return
        J2SEUtil.f_instance := J2SEUtil().jinit_J2SEUtil_0()
    }

    initFields_J2SEUtil() {
    }

    jinit_J2SEUtil_0() {
        this.jinit_JObject_0()
        this.initFields_J2SEUtil()
        return this
    }
    static getInstance_0() {
        return J2SEUtil.f_instance
    }
    getHashMapAsArray_1(l_hashMap) {
        l_objectArray := l_hashMap.keySet_0().toArray_0()
        return l_objectArray
    }
    getMapAsArray_1(l_map) {
        l_objectArray := l_map.keySet_0().toArray_0()
        return l_objectArray
    }
    getSetAsArray_1(l_set) {
        l_objectArray := l_set.toArray_0()
        return l_objectArray
    }
}


