; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing.registration

class RegistrationConfiguration extends JObject {
    f_registrationCode := JNull
    f_NAME := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "RegistrationConfiguration")
            return
        RegistrationConfiguration.f_SINGLETON := RegistrationConfiguration().jinit_RegistrationConfiguration_0()
    }

    initFields_RegistrationConfiguration() {
        this.f_registrationCode := "No Registration Code"
        this.f_NAME := "registrationid"
    }
    jinit_RegistrationConfiguration_0() {
        this.jinit_JObject_0()
        this.initFields_RegistrationConfiguration()
        return this
    }
    static getInstance_0() {
        return RegistrationConfiguration.f_SINGLETON
    }
    read_0() {
    }
    write_0() {
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1("Registration Code: ").append_1(this.getRegistrationCode_0()).toString_0()
    }
    setRegistrationCode_1(l_registrationCode) {
        this.f_registrationCode := l_registrationCode
    }
    getRegistrationCode_0() {
        return this.f_registrationCode
    }
}


