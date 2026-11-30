; Generated Code Do Not Modify
; package org.allbinary.util

class ImmutableBasicArrayList extends BasicArrayListS {
    f_name := JNull

    initFields_ImmutableBasicArrayList() {
    }
    jinit_ImmutableBasicArrayList_2(l_name, l_size) {
        this.jinit_BasicArrayListS_1(l_size)
        this.initFields_ImmutableBasicArrayList()
        this.f_name := l_name
        return this
    }
    add_1(l_e) {
        ForcedLogUtil.log_2(this.f_name, this)
        return true
    }
    addAt_2(l_index, l_element) {
        ForcedLogUtil.log_2(this.f_name, this)
    }
    toString_0() {
        return this.f_name
    }
}


