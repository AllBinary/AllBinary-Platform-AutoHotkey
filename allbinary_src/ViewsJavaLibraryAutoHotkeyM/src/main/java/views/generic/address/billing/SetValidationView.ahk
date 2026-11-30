; Generated Code Do Not Modify
; package views.generic.address.billing

class SetValidationView extends BillingAddressView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_SetValidationView() {
    }
    jinit_SetValidationView_1(l_transformInfoInterface) {
        this.jinit_BillingAddressView_1(l_transformInfoInterface)
        this.initFields_SetValidationView()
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


