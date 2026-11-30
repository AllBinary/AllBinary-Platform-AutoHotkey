; Generated Code Do Not Modify
; package views.generic.address.shipping

class AddValidationView extends ShippingAddressView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_AddValidationView() {
    }
    jinit_AddValidationView_1(l_transformInfoInterface) {
        this.jinit_ShippingAddressView_1(l_transformInfoInterface)
        this.initFields_AddValidationView()
        return this
    }
    isValid_0() {
        this.f_streetAddress := StreetAddress().jinit_StreetAddress_1(this.getRequest_0())
        if ((JR.eq(this.f_streetAddress.isValid_0(), false))) {
            return false
        }
        return true
    }
    validationInfo_0() {
        return this.f_streetAddress.validationInfo_0()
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


