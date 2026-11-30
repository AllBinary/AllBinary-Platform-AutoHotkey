; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGatewayInterfaceFactory extends JObject {
    static jinterfaces := " PaymentGatewayInterfaceFactoryInterface "
    f_logUtil := JNull

    initFields_PaymentGatewayInterfaceFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentGatewayInterfaceFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentGatewayInterfaceFactory()
        return this
    }
    getInstance_1_HttpServletRequest(l_httpServletRequest) {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENT)) {
                this.f_logUtil.putF_3("Getting", this, l_commonStrings.f_GET_INSTANCE)
            }
            return this.getInstance_1(RequestParams().jinit_RequestParams_1(l_httpServletRequest).toHashMap_0())
        } catch Any as jcaughtN70580e {
            jcaughtN70580 := JR.caught(jcaughtN70580e)
            if (JR.instanceOf(jcaughtN70580, "Exception")) {
                l_e := jcaughtN70580
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENTERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getInstance(HttpServletRequest)", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70580
            }
        }
    }
    getInstance_1_BasicPaymentType(l_paymentType) {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(PaymentGatewayData.f_NAME.toString_0(), l_paymentType.getName_0())
        return this.getInstance_1(l_hashMap)
    }
    getInstance_1_HashMap(l_hashMap) {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            l_gatewayName := l_hashMap.get_1(PaymentGatewayData.f_NAME.toString_0())
            l_paymentType := BasicPaymentTypeUtil.getInstance_0().get_1(l_gatewayName)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENT)) {
                this.f_logUtil.putF_3(((("Getting PaymentGatewayInterface for PaymentType: " . l_paymentType.getName_0()) . " with: ") . JR.str(l_hashMap)), this, l_commonStrings.f_GET_INSTANCE)
            }
            l_paymentGatewayInterfaceFactoryInterface := l_paymentType.getPaymentGatewayInterfaceFactoryInterface_0()
            return l_paymentGatewayInterfaceFactoryInterface.getInstance_1(l_hashMap)
        } catch Any as jcaughtN71227e {
            jcaughtN71227 := JR.caught(jcaughtN71227e)
            if (JR.instanceOf(jcaughtN71227, "Exception")) {
                l_e := jcaughtN71227
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENTERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71227
            }
        }
    }
    getInstance_1(a1) {
        if (JR.isA(a1, "HttpServletRequest"))
            return this.getInstance_1_HttpServletRequest(a1)
        if (JR.isA(a1, "BasicPaymentType"))
            return this.getInstance_1_BasicPaymentType(a1)
        if (JR.isA(a1, "HashMap"))
            return this.getInstance_1_HashMap(a1)
        return this.getInstance_1_HttpServletRequest(a1)
    }
}


