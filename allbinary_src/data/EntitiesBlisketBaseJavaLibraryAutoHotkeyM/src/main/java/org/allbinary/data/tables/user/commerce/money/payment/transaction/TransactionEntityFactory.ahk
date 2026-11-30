; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.commerce.money.payment.transaction

class TransactionEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransactionEntityFactory")
            return
        TransactionEntityFactory.f_instance := TransactionEntityFactory().jinit_TransactionEntityFactory_0()
    }

    initFields_TransactionEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransactionEntityFactory.f_instance
    }
    jinit_TransactionEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransactionEntityFactory()
        return this
    }
    getTransactionEntityInstance_0() {
        try {
            return TransactionEntity().jinit_TransactionEntity_0()
        } catch Any as jcaughtN71127e {
            jcaughtN71127 := JR.caught(jcaughtN71127e)
            if (JR.instanceOf(jcaughtN71127, "Exception")) {
                l_e := jcaughtN71127
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71127
            }
        }
    }
}


