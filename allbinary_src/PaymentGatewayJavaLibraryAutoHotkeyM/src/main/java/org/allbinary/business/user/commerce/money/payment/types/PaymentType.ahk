; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class PaymentType extends JObject {
    f_basicPaymentType := JNull
    f_paymentTransactionInterfaceFactoryInterface := JNull
    f_paymentProcessorInterfaceFactoryInterface := JNull

    initFields_PaymentType() {
    }
    jinit_PaymentType_1(l_basicPaymentType) {
        this.jinit_JObject_0()
        this.initFields_PaymentType()
        this.f_basicPaymentType := l_basicPaymentType
        this.f_paymentTransactionInterfaceFactoryInterface := JNull
        this.f_paymentProcessorInterfaceFactoryInterface := JNull
        PaymentTypeUtil.getInstance_0().add_1(this)
        return this
    }
    jinit_PaymentType_3(l_basicPaymentType, l_paymentTransactionInterfaceFactoryInterface, l_paymentProcessorInterfaceFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_PaymentType()
        this.f_basicPaymentType := l_basicPaymentType
        this.f_paymentTransactionInterfaceFactoryInterface := l_paymentTransactionInterfaceFactoryInterface
        this.f_paymentProcessorInterfaceFactoryInterface := l_paymentProcessorInterfaceFactoryInterface
        PaymentTypeUtil.getInstance_0().add_1(this)
        return this
    }
    getPaymentTransactionInterfaceFactoryInterface_0() {
        if ((this.f_paymentTransactionInterfaceFactoryInterface == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("PaymentTransactionInterfaceFactoryInterface is Null"))
        }
        return this.f_paymentTransactionInterfaceFactoryInterface
    }
    getPaymentProcessorInterfaceFactoryInterface_0() {
        if ((this.f_paymentProcessorInterfaceFactoryInterface == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("PaymentProcessorInterfaceFactoryInterface is Null"))
        }
        return this.f_paymentProcessorInterfaceFactoryInterface
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.addAllList_1(this.getBasicPaymentType_0().toVector_0())
        if ((this.f_paymentTransactionInterfaceFactoryInterface != JNull)) {
            l_vector.add_1(JR.getClass(this.f_paymentTransactionInterfaceFactoryInterface).getName_0())
        }
        if ((this.f_paymentProcessorInterfaceFactoryInterface != JNull)) {
            l_vector.add_1(JR.getClass(this.f_paymentProcessorInterfaceFactoryInterface).getName_0())
        }
        return l_vector
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.putAll_1(this.getBasicPaymentType_0().toHashMap_0())
        if ((this.f_paymentTransactionInterfaceFactoryInterface != JNull)) {
            l_hashMap.put_2(PaymentGatewayData.f_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE.toString_0(), JR.getClass(this.f_paymentTransactionInterfaceFactoryInterface).getName_0())
        }
        if ((this.f_paymentProcessorInterfaceFactoryInterface != JNull)) {
            l_hashMap.put_2(PaymentGatewayData.f_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE.toString_0(), JR.getClass(this.f_paymentProcessorInterfaceFactoryInterface).getName_0())
        }
        return l_hashMap
    }
    getBasicPaymentType_0() {
        return this.f_basicPaymentType
    }
}


