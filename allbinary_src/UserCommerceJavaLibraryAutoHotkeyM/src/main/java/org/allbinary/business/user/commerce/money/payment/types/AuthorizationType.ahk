; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class AuthorizationType extends JObject {
    f_name := JNull

    initFields_AuthorizationType() {
    }
    jinit_AuthorizationType_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_AuthorizationType()
        this.f_name := l_name
        return this
    }
    toString_0() {
        return this.f_name
    }
}


