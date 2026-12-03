; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway.transaction

class PaymentTransactionInterfaceFactoryInterface extends JObject {

    jinit_PaymentTransactionInterfaceFactoryInterface_0() {
        return this
    }
    getInstance_1(l_orderHistory) {
        throw JR.abstractMethod("getInstance")
    }
    getSaleTransaction_1(l_tenderType) {
        throw JR.abstractMethod("getSaleTransaction")
    }
    getCreditTransaction_1(l_tenderType) {
        throw JR.abstractMethod("getCreditTransaction")
    }
    getAuthorizationTransaction_1(l_tenderType) {
        throw JR.abstractMethod("getAuthorizationTransaction")
    }
    getCaptureDelayedTransaction_1(l_tenderType) {
        throw JR.abstractMethod("getCaptureDelayedTransaction")
    }
    getVoidTransaction_1(l_tenderType) {
        throw JR.abstractMethod("getVoidTransaction")
    }
    getInquiryTransaction_1(l_tenderType) {
        throw JR.abstractMethod("getInquiryTransaction")
    }
}


