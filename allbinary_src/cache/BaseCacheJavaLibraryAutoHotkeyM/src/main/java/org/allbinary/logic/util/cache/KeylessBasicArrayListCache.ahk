; Generated Code Do Not Modify
; package org.allbinary.logic.util.cache

class KeylessBasicArrayListCache extends IndexedBasicArrayListCache {
    f_logUtil := JNull
    f_basicArrayListUtil := JNull

    initFields_KeylessBasicArrayListCache() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
    }
    jinit_KeylessBasicArrayListCache_0() {
        this.jinit_IndexedBasicArrayListCache_0()
        this.initFields_KeylessBasicArrayListCache()
        return this
    }
    get_0() {
        try {
            if ((this.f_index >= this.f_list.size_0())) {
                this.addDefault_0()
            }
            l_list := this.getAt_1((this.f_index++))
            return l_list
        } catch Any as jcaughtN68066e {
            jcaughtN68066 := JR.caught(jcaughtN68066e)
            if (JR.instanceOf(jcaughtN68066, "Exception")) {
                l_e := jcaughtN68066
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET, l_e)
            return this.f_basicArrayListUtil.getImmutableInstance_0()
            } else {
                throw jcaughtN68066
            }
        }
    }
    clear_0() {
        super.clear_0()
        l_basicArrayList := JNull
        l_index := JR.i32(this.f_list.size_0() - 1)
        jforN68428 := true
        while ((jforN68428 ? (jforN68428 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_basicArrayList := (this.f_list.f_objectArray[l_index + 1])
            l_basicArrayList.clear_0()
        }
    }
    log_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("S: ")
        l_stringBuffer.appendint_1(this.f_list.size_0())
        l_S_LABEL := " s: "
        l_basicArrayList := JNull
        l_index := JR.i32(this.f_list.size_0() - 1)
        jforN68823 := true
        while ((jforN68823 ? (jforN68823 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_stringBuffer.append_1(l_S_LABEL)
            l_basicArrayList := (this.f_list.f_objectArray[l_index + 1])
            l_stringBuffer.appendint_1(l_basicArrayList.size_0())
        }
        return l_stringBuffer.toString_0()
    }
}


