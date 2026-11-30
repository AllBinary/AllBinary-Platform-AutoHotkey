; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway.processor

class PaymentProcessorInterfaceFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PaymentProcessorInterfaceFactory")
            return
        PaymentProcessorInterfaceFactory.f_instance := PaymentProcessorInterfaceFactory().jinit_PaymentProcessorInterfaceFactory_0()
    }

    initFields_PaymentProcessorInterfaceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return PaymentProcessorInterfaceFactory.f_instance
    }
    jinit_PaymentProcessorInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentProcessorInterfaceFactory()
        return this
    }
    getInstance_1(l_transformInfoInterface) {
        try {
            l_paymentTransactionInterface := PaymentTransactionInterfaceRequestFactory.getInstance_0().getInstance_1(l_transformInfoInterface)
            l_gatewayName := l_paymentTransactionInterface.getOrderHistory_0().getPaymentMethod_0()
            if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_gatewayName))) {
                l_paymentType := PaymentTypeUtil.getInstance_0().get_1(l_gatewayName)
                l_paymentProcessorInterfaceFactoryInterface := l_paymentType.getPaymentProcessorInterfaceFactoryInterface_0()
                return l_paymentProcessorInterfaceFactoryInterface.getInstance_2(l_transformInfoInterface, l_paymentTransactionInterface)
            }
            throw JR.throwable(Exception().jinit_Exception_1("Error Getting PaymentProcessorInterface"))
        } catch Any as jcaughtN70682e {
            jcaughtN70682 := JR.caught(jcaughtN70682e)
            if (JR.instanceOf(jcaughtN70682, "Exception")) {
                l_e := jcaughtN70682
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENTERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70682
            }
        }
    }
}


