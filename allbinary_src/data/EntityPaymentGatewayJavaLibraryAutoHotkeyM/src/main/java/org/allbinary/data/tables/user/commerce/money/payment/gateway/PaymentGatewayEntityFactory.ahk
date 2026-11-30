; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.money.payment.gateway

class PaymentGatewayEntityFactory extends JObject {

    initFields_PaymentGatewayEntityFactory() {
    }
    jinit_PaymentGatewayEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentGatewayEntityFactory()
        return this
    }
    static getInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return PaymentGatewayEntity().jinit_PaymentGatewayEntity_0()
        } catch Any as jcaughtN71492e {
            jcaughtN71492 := JR.caught(jcaughtN71492e)
            if (JR.instanceOf(jcaughtN71492, "Exception")) {
                l_e := jcaughtN71492
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "PaymentGatewayEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71492
            }
        }
    }
}


