; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.money.payment.gateway

class PaymentGatewayEntityInterface extends JObject {
    static jinterfaces := " BasicDataTableInterface "

    jinit_PaymentGatewayEntityInterface_0() {
        return this
    }
    getPaymentGatewayInterface_2(l_storeName, l_paymentType) {
        throw JR.abstractMethod("getPaymentGatewayInterface")
    }
    findPaymentTypeVectorByStore_1(l_storeName) {
        throw JR.abstractMethod("findPaymentTypeVectorByStore")
    }
    remove_2(l_storeName, l_paymentType) {
        throw JR.abstractMethod("remove")
    }
    add_1(l_paymentGatewayInterface) {
        throw JR.abstractMethod("add")
    }
    update_1(l_paymentGatewayInterface) {
        throw JR.abstractMethod("update")
    }
}


