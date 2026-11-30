; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class TransactionType extends JObject {
    f_name := JNull

    initFields_TransactionType() {
    }
    jinit_TransactionType_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_TransactionType()
        this.f_name := l_name
        return this
    }
    isEqual_1(l_transactionType) {
        if ((this.toString_0().compareTo_1(l_transactionType.toString_0()) == 0)) {
            return true
        } else {
            return false
        }
    }
    toString_0() {
        return this.f_name
    }
}


