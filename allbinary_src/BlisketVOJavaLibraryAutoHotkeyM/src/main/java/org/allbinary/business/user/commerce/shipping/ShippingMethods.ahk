; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.shipping

class ShippingMethods extends JObject {
    static jinterfaces := " ShippingMethodsInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_shippingVector := JNull
    f_defaultShippingMethodInterface := JNull

    initFields_ShippingMethods() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ShippingMethods_2(l_abeClientInformation, l_storeFrontInterface) {
        this.jinit_JObject_0()
        this.initFields_ShippingMethods()
        this.f_defaultShippingMethodInterface := ShippingMethodsFactory().jinit_ShippingMethodsFactory_2(l_abeClientInformation, l_storeFrontInterface).getDefaultInstance_0()
        this.f_shippingVector := ShippingMethodsFactory().jinit_ShippingMethodsFactory_2(l_abeClientInformation, l_storeFrontInterface).getInstance_0()
        return this
    }
    get_0() {
        return this.f_shippingVector
    }
    getShippingInterface_1(l_name) {
        l_shipping := JNull
        l_size := this.f_shippingVector.size_0()
        l_index := 0
        jforN70390 := true
        while ((jforN70390 ? (jforN70390 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_shipping := this.f_shippingVector.get_1(l_index)
            if ((l_name.compareTo_1(l_shipping.getName_0()) == 0)) {
                return l_shipping
            }
        }
        l_error := ("Error Finding Shipping: " . l_name)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SHIPPINGERROR)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_EXCEPTION, this, "getShippingInterface(String name)")
        }
        throw JR.throwable(Exception().jinit_Exception_1(l_error))
    }
    getDefault_0() {
        return this.f_defaultShippingMethodInterface
    }
}


