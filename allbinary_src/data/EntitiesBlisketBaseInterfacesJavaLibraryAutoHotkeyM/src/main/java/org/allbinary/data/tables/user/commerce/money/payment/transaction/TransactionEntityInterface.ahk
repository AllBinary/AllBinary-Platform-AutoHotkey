; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.money.payment.transaction

class TransactionEntityInterface extends JObject {
    static jinterfaces := " BasicDataTableInterface "

    jinit_TransactionEntityInterface_0() {
        return this
    }
    remove_2(l_userName, l_orderNumber) {
        throw JR.abstractMethod("remove")
    }
    add_3(l_userName, l_orderNumber, l_paymentTransactionInterface) {
        throw JR.abstractMethod("add")
    }
}


