; Generated Code Do Not Modify
; package org.allbinary.util

class HashtableUtil extends JObject {
    f_enumerationUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HashtableUtil")
            return
        HashtableUtil.f_instance := HashtableUtil().jinit_HashtableUtil_0()
    }

    initFields_HashtableUtil() {
        this.f_enumerationUtil := EnumerationUtil.getInstance_0()
    }

    jinit_HashtableUtil_0() {
        this.jinit_JObject_0()
        this.initFields_HashtableUtil()
        return this
    }
    static getInstance_0() {
        return HashtableUtil.f_instance
    }
    putAll_2(l_fromHashtable, l_hashtable) {
        l_enumeration := l_fromHashtable.keys_0()
        l_keyCanBeNull := JNull
        l_valueCanBeNull := JNull
        while (this.f_enumerationUtil.hasMoreElements_1(l_enumeration)) {
            l_keyCanBeNull := this.f_enumerationUtil.nextElement_1(l_enumeration)
            l_valueCanBeNull := l_hashtable.get_1(l_keyCanBeNull)
            if ((l_valueCanBeNull == JNull)) {
            } else {
                l_hashtable.put_2(l_keyCanBeNull, l_valueCanBeNull)
            }
        }
    }
    getKeysAsArray_1(l_hashtable) {
        l_objectArray := JR.newArray(l_hashtable.size_0(), JNull)
        l_index := 0
        l_enumeration := l_hashtable.keys_0()
        while (this.f_enumerationUtil.hasMoreElements_1(l_enumeration)) {
            l_objectArray[(l_index++) + 1] := this.f_enumerationUtil.nextElement_1(l_enumeration)
        }
        return l_objectArray
    }
    getKeysAsList_1(l_hashtable) {
        l_list := BasicArrayListS().jinit_BasicArrayListS_1(l_hashtable.size_0())
        l_enumeration := l_hashtable.keys_0()
        while (this.f_enumerationUtil.hasMoreElements_1(l_enumeration)) {
            l_list.add_1(this.f_enumerationUtil.nextElement_1(l_enumeration))
        }
        return l_list
    }
}


