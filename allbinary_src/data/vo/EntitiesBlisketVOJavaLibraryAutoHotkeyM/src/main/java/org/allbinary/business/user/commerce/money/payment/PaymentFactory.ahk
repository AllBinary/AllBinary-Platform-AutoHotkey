; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment

class PaymentFactory extends JObject {

    initFields_PaymentFactory() {
    }
    jinit_PaymentFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentFactory()
        return this
    }
    static getInstance_1(l_request) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return Payment().jinit_Payment_1(l_request)
        } catch Any as jcaughtN68881e {
            jcaughtN68881 := JR.caught(jcaughtN68881e)
            if (JR.instanceOf(jcaughtN68881, "Exception")) {
                l_e := jcaughtN68881
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "PaymentFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68881
            }
        }
    }
}


