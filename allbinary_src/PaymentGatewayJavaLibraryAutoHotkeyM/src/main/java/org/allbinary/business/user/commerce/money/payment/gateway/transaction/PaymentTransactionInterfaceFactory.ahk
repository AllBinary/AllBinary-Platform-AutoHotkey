; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway.transaction

class PaymentTransactionInterfaceFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PaymentTransactionInterfaceFactory")
            return
        PaymentTransactionInterfaceFactory.f_instance := PaymentTransactionInterfaceFactory().jinit_PaymentTransactionInterfaceFactory_0()
    }

    initFields_PaymentTransactionInterfaceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return PaymentTransactionInterfaceFactory.f_instance
    }
    jinit_PaymentTransactionInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentTransactionInterfaceFactory()
        return this
    }
    getInstance_1(l_orderReview) {
        try {
            l_gatewayName := l_orderReview.getPaymentMethod_0()
            if ((l_gatewayName != JNull)) {
                l_paymentType := PaymentTypeUtil.getInstance_0().get_1(l_gatewayName)
                l_paymentTransactionInterfaceFactoryInterface := l_paymentType.getPaymentTransactionInterfaceFactoryInterface_0()
                l_paymentTransactionInterface := l_paymentTransactionInterfaceFactoryInterface.getInstance_1(l_orderReview)
                return l_paymentTransactionInterface
            }
            throw JR.throwable(Exception().jinit_Exception_1((("Failed to create PaymentTransactionInterface: " . "GatewayName is: ") . l_gatewayName)))
        } catch Any as jcaughtN70630e {
            jcaughtN70630 := JR.caught(jcaughtN70630e)
            if (JR.instanceOf(jcaughtN70630, "Exception")) {
                l_e := jcaughtN70630
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENTERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4("Failed to generate test data", this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70630
            }
        }
    }
}


