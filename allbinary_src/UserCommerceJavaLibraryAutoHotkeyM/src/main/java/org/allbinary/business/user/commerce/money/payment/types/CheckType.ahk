; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class CheckType extends JObject {
    f_types := JNull

    initFields_CheckType() {
        this.f_types := ["Check", "Money Order", "Cashiers Check"]
    }
    jinit_CheckType_0() {
        this.jinit_JObject_0()
        this.initFields_CheckType()
        return this
    }
}


