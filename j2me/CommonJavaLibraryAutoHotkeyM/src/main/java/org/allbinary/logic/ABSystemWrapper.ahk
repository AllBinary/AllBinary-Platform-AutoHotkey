; Generated Code Do Not Modify
; package org.allbinary.logic

class ABSystemWrapper extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ABSystemWrapper")
            return
        ABSystemWrapper.f_instance := ABSystemWrapper().jinit_ABSystemWrapper_0()
    }

    initFields_ABSystemWrapper() {
    }

    jinit_ABSystemWrapper_0() {
        this.jinit_JObject_0()
        this.initFields_ABSystemWrapper()
        return this
    }
    static getInstance_0() {
        return ABSystemWrapper.f_instance
    }
    arraycopy_5(l_src, l_srcPos, l_dest, l_destPos, l_length) {
        System.arraycopy_5(l_src, l_srcPos, l_dest, l_destPos, l_length)
    }
    currentTimeMillis_0() {
        return System.currentTimeMillis_0()
    }
}


