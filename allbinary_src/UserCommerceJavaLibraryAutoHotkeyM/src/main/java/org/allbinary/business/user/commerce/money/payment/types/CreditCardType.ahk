; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class CreditCardType extends JObject {
    f_name := JNull
    static f_MAXLEN := 19

    initFields_CreditCardType() {
    }
    jinit_CreditCardType_1(l_cardType) {
        this.jinit_JObject_0()
        this.initFields_CreditCardType()
        this.f_name := l_cardType
        return this
    }
    toString_0() {
        return this.f_name
    }
}


