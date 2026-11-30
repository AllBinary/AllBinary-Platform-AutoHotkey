; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class TenderTypeFactory extends JObject {
    f_CREDITCARD := JNull
    f_CHECK := JNull
    f_ACH := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TenderTypeFactory")
            return
        TenderTypeFactory.f_instance := TenderTypeFactory().jinit_TenderTypeFactory_0()
    }

    initFields_TenderTypeFactory() {
        this.f_CREDITCARD := TenderType().jinit_TenderType_1("Credit Card")
        this.f_CHECK := TenderType().jinit_TenderType_1("Check")
        this.f_ACH := TenderType().jinit_TenderType_1("Ach")
    }

    jinit_TenderTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TenderTypeFactory()
        return this
    }
    static getInstance_0() {
        return TenderTypeFactory.f_instance
    }
}


