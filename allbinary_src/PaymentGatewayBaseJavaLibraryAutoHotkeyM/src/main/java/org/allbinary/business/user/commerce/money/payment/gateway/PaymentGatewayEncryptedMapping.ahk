; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayEncryptedMapping extends JObject {
    static jinterfaces := " TableMappingInterface "
    f_paymentGatewayInterface := JNull

    initFields_PaymentGatewayEncryptedMapping() {
    }
    jinit_PaymentGatewayEncryptedMapping_1(l_paymentGatewayInterface) {
        this.jinit_JObject_0()
        this.initFields_PaymentGatewayEncryptedMapping()
        this.f_paymentGatewayInterface := l_paymentGatewayInterface
        return this
    }
    toHashMap_0() {
        return this.f_paymentGatewayInterface.toHashMap_1(true)
    }
    toVector_0() {
        return this.f_paymentGatewayInterface.toVector_1(true)
    }
    getKey_0() {
        return this.f_paymentGatewayInterface.getKey_0()
    }
}


