; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.shipping.modules

class UpsShippingModule extends JObject {
    static jinterfaces := " ShippingInterface "
    f_name := JNull
    f_description := JNull

    initFields_UpsShippingModule() {
        this.f_name := "UPS"
        this.f_description := "Brown Mail"
    }
    jinit_UpsShippingModule_0() {
        this.jinit_JObject_0()
        this.initFields_UpsShippingModule()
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


