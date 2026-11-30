; Generated Code Do Not Modify
; package views.generic.address.shipping

class SelectValidationView extends ShippingAddressView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_SelectValidationView() {
    }
    jinit_SelectValidationView_1(l_transformInfoInterface) {
        this.jinit_ShippingAddressView_1(l_transformInfoInterface)
        this.initFields_SelectValidationView()
        return this
    }
    isValid_0() {
        return true
    }
    validationInfo_0() {
        return MESSAGES.f_CONTACTADMIN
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


