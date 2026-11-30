; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayMapping extends JObject {
    static jinterfaces := " TableMappingInterface "
    f_paymentGatewayInterface := JNull

    initFields_PaymentGatewayMapping() {
    }
    jinit_PaymentGatewayMapping_1(l_paymentGatewayInterface) {
        this.jinit_JObject_0()
        this.initFields_PaymentGatewayMapping()
        this.f_paymentGatewayInterface := l_paymentGatewayInterface
        return this
    }
    toHashMap_0() {
        return this.f_paymentGatewayInterface.toHashMap_1(false)
    }
    toVector_0() {
        return this.f_paymentGatewayInterface.toVector_1(false)
    }
    getKey_0() {
        return this.f_paymentGatewayInterface.getKey_0()
    }
}


