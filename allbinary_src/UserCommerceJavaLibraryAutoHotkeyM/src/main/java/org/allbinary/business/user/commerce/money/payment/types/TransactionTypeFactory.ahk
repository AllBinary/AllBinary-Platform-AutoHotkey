; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class TransactionTypeFactory extends JObject {
    f_SALE := JNull
    f_CREDIT := JNull
    f_AUTHORIZATION := JNull
    f_DELAYEDCAPTURE := JNull
    f_VOID := JNull
    f_INQUIRY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransactionTypeFactory")
            return
        TransactionTypeFactory.f_instance := TransactionTypeFactory().jinit_TransactionTypeFactory_0()
    }

    initFields_TransactionTypeFactory() {
        this.f_SALE := TransactionType().jinit_TransactionType_1("Sale")
        this.f_CREDIT := TransactionType().jinit_TransactionType_1("Credit")
        this.f_AUTHORIZATION := TransactionType().jinit_TransactionType_1("Authorization")
        this.f_DELAYEDCAPTURE := TransactionType().jinit_TransactionType_1("Delayed Capture")
        this.f_VOID := TransactionType().jinit_TransactionType_1("Void")
        this.f_INQUIRY := TransactionType().jinit_TransactionType_1("Inquiry")
    }

    jinit_TransactionTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransactionTypeFactory()
        return this
    }
    static getInstance_0() {
        return TransactionTypeFactory.f_instance
    }
}


