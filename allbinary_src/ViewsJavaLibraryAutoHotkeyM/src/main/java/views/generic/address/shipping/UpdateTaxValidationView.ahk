; Generated Code Do Not Modify
; package views.generic.address.shipping

class UpdateTaxValidationView extends ShippingAddressView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_UpdateTaxValidationView() {
    }
    jinit_UpdateTaxValidationView_1(l_transformInfoInterface) {
        this.jinit_ShippingAddressView_1(l_transformInfoInterface)
        this.initFields_UpdateTaxValidationView()
        return this
    }
    isValid_0() {
        this.f_streetAddress := StreetAddress().jinit_StreetAddress_1(this.getRequest_0())
        l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getTransformInfoInterface_0().getStoreName_0())
        if ((JR.eq(TaxFactory.getInstance_0().getInstance_2(this.f_abeClientInformation, l_storeFrontInterface).isValid_2(this.f_streetAddress, l_storeFrontInterface), false))) {
            return false
        }
        l_billingAddressesEntity := ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0())
        l_streetAddressList := l_billingAddressesEntity.get_0()
        if ((l_streetAddressList == JNull)) {
            return false
        }
        l_count := 0
        l_size := l_streetAddressList.size_0()
        l_index := 0
        jforN74079 := true
        while ((jforN74079 ? (jforN74079 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_aStreetAddress := l_streetAddressList.get_1(l_index)
            if ((l_aStreetAddress.getName_0().compareTo_1(ShippingAddressData.f_TAX) == 0)) {
                l_count++
            }
        }
        if ((l_count != 1)) {
            return false
        }
        return true
    }
    validationInfo_0() {
        return "Unable to update tax location."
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


