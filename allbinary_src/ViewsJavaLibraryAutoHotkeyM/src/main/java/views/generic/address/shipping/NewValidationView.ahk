; Generated Code Do Not Modify
; package views.generic.address.shipping

class NewValidationView extends ShippingAddressView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_NewValidationView() {
    }
    jinit_NewValidationView_1(l_transformInfoInterface) {
        this.jinit_ShippingAddressView_1(l_transformInfoInterface)
        this.initFields_NewValidationView()
        return this
    }
    isValid_0() {
        this.f_streetAddress := StreetAddress().jinit_StreetAddress_0()
        return true
    }
    validationInfo_0() {
        return "Please contact the administrator."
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


