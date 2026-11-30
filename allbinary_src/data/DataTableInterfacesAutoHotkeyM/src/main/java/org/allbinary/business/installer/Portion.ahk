; Generated Code Do Not Modify
; package org.allbinary.business.installer

class Portion extends JObject {
    f_current := JNull
    f_total := JNull

    initFields_Portion() {
    }
    jinit_Portion_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_Portion()
        this.f_current := l_hashMap.get_1("current")
        this.f_total := l_hashMap.get_1("total")
        return this
    }
    getCurrent_0() {
        return this.f_current
    }
    getTotal_0() {
        return this.f_total
    }
}


