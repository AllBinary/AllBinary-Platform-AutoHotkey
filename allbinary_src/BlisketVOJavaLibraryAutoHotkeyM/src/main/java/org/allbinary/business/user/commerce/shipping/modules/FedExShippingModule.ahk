; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.shipping.modules

class FedExShippingModule extends JObject {
    static jinterfaces := " ShippingInterface "
    f_name := JNull
    f_description := JNull

    initFields_FedExShippingModule() {
        this.f_name := "FedEx"
        this.f_description := "Fast Mail"
    }
    jinit_FedExShippingModule_0() {
        this.jinit_JObject_0()
        this.initFields_FedExShippingModule()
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


