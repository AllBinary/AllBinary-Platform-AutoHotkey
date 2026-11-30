; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.money.payment.transaction

class TransactionResultEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransactionResultEntityFactory")
            return
        TransactionResultEntityFactory.f_instance := TransactionResultEntityFactory().jinit_TransactionResultEntityFactory_0()
    }

    initFields_TransactionResultEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransactionResultEntityFactory.f_instance
    }
    jinit_TransactionResultEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransactionResultEntityFactory()
        return this
    }
    getTransactionResultEntityInstance_0() {
        try {
            return TransactionResultEntity().jinit_TransactionResultEntity_0()
        } catch Any as jcaughtN71285e {
            jcaughtN71285 := JR.caught(jcaughtN71285e)
            if (JR.instanceOf(jcaughtN71285, "Exception")) {
                l_e := jcaughtN71285
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71285
            }
        }
    }
}


