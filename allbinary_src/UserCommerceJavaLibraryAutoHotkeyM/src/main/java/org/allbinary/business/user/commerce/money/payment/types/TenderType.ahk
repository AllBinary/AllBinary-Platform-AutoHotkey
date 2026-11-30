; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class TenderType extends JObject {
    f_name := JNull

    initFields_TenderType() {
    }
    jinit_TenderType_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_TenderType()
        this.f_name := l_name
        return this
    }
    isEqual_1(l_tenderType) {
        if ((this.toString_0().compareTo_1(l_tenderType.toString_0()) == 0)) {
            return true
        } else {
            return false
        }
    }
    toString_0() {
        return this.f_name
    }
}


