; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class CreditCardTypeFactory extends JObject {
    f_VISA := JNull
    f_MASTERCARD := JNull
    f_DISCOVER := JNull
    f_AMERICANEXPRESS := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CreditCardTypeFactory")
            return
        CreditCardTypeFactory.f_instance := CreditCardTypeFactory().jinit_CreditCardTypeFactory_0()
    }

    initFields_CreditCardTypeFactory() {
        this.f_VISA := CreditCardType().jinit_CreditCardType_1("Visa")
        this.f_MASTERCARD := CreditCardType().jinit_CreditCardType_1("MasterCard")
        this.f_DISCOVER := CreditCardType().jinit_CreditCardType_1("Discover")
        this.f_AMERICANEXPRESS := CreditCardType().jinit_CreditCardType_1("AMX")
    }

    jinit_CreditCardTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CreditCardTypeFactory()
        return this
    }
    static getInstance_0() {
        return CreditCardTypeFactory.f_instance
    }
}


