; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.money.payment

class PaymentEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PaymentEntityFactory")
            return
        PaymentEntityFactory.f_instance := PaymentEntityFactory().jinit_PaymentEntityFactory_0()
    }

    initFields_PaymentEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return PaymentEntityFactory.f_instance
    }
    jinit_PaymentEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentEntityFactory()
        return this
    }
    getPaymentEntityInstance_0() {
        try {
            return PaymentEntity().jinit_PaymentEntity_0()
        } catch Any as jcaughtN71268e {
            jcaughtN71268 := JR.caught(jcaughtN71268e)
            if (JR.instanceOf(jcaughtN71268, "Exception")) {
                l_e := jcaughtN71268
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71268
            }
        }
    }
}


