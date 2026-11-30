; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.shipping.modules

class UspsShippingModule extends JObject {
    static jinterfaces := " ShippingInterface "
    f_name := JNull
    f_description := JNull

    initFields_UspsShippingModule() {
        this.f_name := "USPS"
        this.f_description := "Snail Mail"
    }
    jinit_UspsShippingModule_0() {
        this.jinit_JObject_0()
        this.initFields_UspsShippingModule()
        return this
    }
    getCost_1(l_order) {
        return Money().jinit_Money_0()
    }
    getDescription_0() {
        return this.f_description
    }
    getName_0() {
        return this.f_name
    }
}


