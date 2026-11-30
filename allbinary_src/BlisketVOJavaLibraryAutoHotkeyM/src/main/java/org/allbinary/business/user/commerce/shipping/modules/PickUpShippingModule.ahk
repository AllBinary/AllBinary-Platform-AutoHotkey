; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.shipping.modules

class PickUpShippingModule extends JObject {
    static jinterfaces := " ShippingInterface "
    f_commonStrings := JNull
    f_name := JNull
    f_description := JNull

    initFields_PickUpShippingModule() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_name := "No Shipping (For Pickup Orders Only)"
        this.f_description := "This shipping method is for pickup orders only."
    }
    jinit_PickUpShippingModule_0() {
        this.jinit_JObject_0()
        this.initFields_PickUpShippingModule()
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


