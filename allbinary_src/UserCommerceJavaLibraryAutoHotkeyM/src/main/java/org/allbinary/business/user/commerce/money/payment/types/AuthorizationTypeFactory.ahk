; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.types

class AuthorizationTypeFactory extends JObject {
    f_NONE := JNull
    f_VOICE := JNull
    f_RETINAL := JNull
    f_IMAGE := JNull
    f_DNA := JNull
    f_PRINT := JNull
    f_CHIP := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AuthorizationTypeFactory")
            return
        AuthorizationTypeFactory.f_instance := AuthorizationTypeFactory().jinit_AuthorizationTypeFactory_0()
    }

    initFields_AuthorizationTypeFactory() {
        this.f_NONE := AuthorizationType().jinit_AuthorizationType_1("None")
        this.f_VOICE := AuthorizationType().jinit_AuthorizationType_1("Voice")
        this.f_RETINAL := AuthorizationType().jinit_AuthorizationType_1("Retinal")
        this.f_IMAGE := AuthorizationType().jinit_AuthorizationType_1("Image")
        this.f_DNA := AuthorizationType().jinit_AuthorizationType_1("DNA")
        this.f_PRINT := AuthorizationType().jinit_AuthorizationType_1("Print")
        this.f_CHIP := AuthorizationType().jinit_AuthorizationType_1("Chip")
    }

    jinit_AuthorizationTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AuthorizationTypeFactory()
        return this
    }
    static getInstance_0() {
        return AuthorizationTypeFactory.f_instance
    }
}


