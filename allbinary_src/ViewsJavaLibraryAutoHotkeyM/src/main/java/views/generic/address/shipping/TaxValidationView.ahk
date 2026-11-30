; Generated Code Do Not Modify
; package views.generic.address.shipping

class TaxValidationView extends ShippingAddressView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_TaxValidationView() {
    }
    jinit_TaxValidationView_1(l_transformInfoInterface) {
        this.jinit_ShippingAddressView_1(l_transformInfoInterface)
        this.initFields_TaxValidationView()
        return this
    }
    isValid_0() {
        l_billingAddressesEntity := ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0())
        l_streetAddressList := l_billingAddressesEntity.get_0()
        if ((l_streetAddressList == JNull)) {
            return false
        }
        l_size := l_streetAddressList.size_0()
        l_index := 0
        jforN72584 := true
        while ((jforN72584 ? (jforN72584 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_aStreetAddress := l_streetAddressList.get_1(l_index)
            if ((l_aStreetAddress.getName_0().compareTo_1(ShippingAddressData.f_TAX) == 0)) {
                this.f_streetAddress := l_aStreetAddress
                return true
            }
        }
        return false
    }
    validationInfo_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


