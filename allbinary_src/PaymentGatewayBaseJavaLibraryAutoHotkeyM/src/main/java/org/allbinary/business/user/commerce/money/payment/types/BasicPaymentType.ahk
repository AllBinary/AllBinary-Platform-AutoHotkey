; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class BasicPaymentType extends JObject {
    f_name := JNull
    f_value := JNull
    f_paymentGatewayInterfaceFactoryInterface := JNull
    f_paymentGatewayDomNodeFactoryInterface := JNull

    initFields_BasicPaymentType() {
    }
    jinit_BasicPaymentType_1(l_paymentMethod) {
        this.jinit_JObject_0()
        this.initFields_BasicPaymentType()
        this.init_1(l_paymentMethod)
        return this
    }
    jinit_BasicPaymentType_3(l_paymentMethod, l_paymentGatewayInterfaceFactoryInterface, l_paymentGatewayDomNodeFactoryInterface) {
        this.jinit_JObject_0()
        this.initFields_BasicPaymentType()
        this.init_1(l_paymentMethod)
        this.f_paymentGatewayInterfaceFactoryInterface := l_paymentGatewayInterfaceFactoryInterface
        this.f_paymentGatewayDomNodeFactoryInterface := l_paymentGatewayDomNodeFactoryInterface
        return this
    }
    init_1(l_paymentMethod) {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_UNDERSCORE := "_"
        l_hashMap.put_2(CommonSeps.getInstance_0().f_SPACE, l_UNDERSCORE)
        l_hashMap.put_2(AbPathData.getInstance_0().f_EXTENSION_SEP, l_UNDERSCORE)
        l_hashMap.put_2("-", l_UNDERSCORE)
        l_replace := Replace().jinit_Replace_1(l_hashMap)
        this.f_name := l_replace.all_1(l_paymentMethod)
        this.f_value := l_paymentMethod
        BasicPaymentTypeUtil.getInstance_0().add_1(this)
    }
    getName_0() {
        return this.f_name
    }
    getValue_0() {
        return this.f_value
    }
    getPaymentGatewayInterfaceFactoryInterface_0() {
        if ((this.f_paymentGatewayInterfaceFactoryInterface == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("PaymentGatewayInterfaceFactoryInterface is Null"))
        }
        return this.f_paymentGatewayInterfaceFactoryInterface
    }
    getPaymentGatewayDomNodeFactoryInterface_0() {
        if ((this.f_paymentGatewayDomNodeFactoryInterface == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("PaymentGatewayDomNodeFactoryInterface is Null"))
        }
        return this.f_paymentGatewayDomNodeFactoryInterface
    }
    getKey_0() {
        return this.getName_0()
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(this.f_name)
        l_vector.add_1(this.f_value)
        return l_vector
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(PaymentGatewayData.f_NAME.toString_0(), this.f_name)
        l_hashMap.put_2(PaymentGatewayData.f_VALUE.toString_0(), this.f_value)
        return l_hashMap
    }
    toString_0() {
        return this.f_name
    }
}


