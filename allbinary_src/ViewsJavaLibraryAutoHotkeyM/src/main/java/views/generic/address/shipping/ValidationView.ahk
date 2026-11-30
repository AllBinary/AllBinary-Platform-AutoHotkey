; Generated Code Do Not Modify
; package views.generic.address.shipping

class ValidationView extends ShippingAddressesView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_ValidationView() {
    }
    jinit_ValidationView_1(l_transformInfoInterface) {
        this.jinit_ShippingAddressesView_1(l_transformInfoInterface)
        this.initFields_ValidationView()
        return this
    }
    isValid_0() {
        l_billingAddressesEntity := ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0())
        this.f_streetAddressList := l_billingAddressesEntity.get_0()
        if ((this.f_streetAddressList == JNull)) {
            return false
        }
        l_size := this.f_streetAddressList.size_0()
        l_index := 0
        jforN72278 := true
        while ((jforN72278 ? (jforN72278 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_streetAddress := this.f_streetAddressList.get_1(l_index)
            if ((JR.eq(l_streetAddress.isValid_0(), false))) {
                this.f_streetAddressList.remove_1(l_streetAddress)
            }
        }
        if ((this.f_streetAddressList.size_0() < 1)) {
            return false
        }
        return true
    }
    validationInfo_0() {
        return "No Shipping Addresses to display.<br />"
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


