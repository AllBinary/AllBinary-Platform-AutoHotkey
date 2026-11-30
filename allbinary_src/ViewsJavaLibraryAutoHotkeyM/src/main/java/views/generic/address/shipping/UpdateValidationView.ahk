; Generated Code Do Not Modify
; package views.generic.address.shipping

class UpdateValidationView extends ShippingAddressView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_UpdateValidationView() {
    }
    jinit_UpdateValidationView_1(l_transformInfoInterface) {
        this.jinit_ShippingAddressView_1(l_transformInfoInterface)
        this.initFields_UpdateValidationView()
        return this
    }
    isValid_0() {
        this.f_streetAddress := StreetAddress().jinit_StreetAddress_1(this.getRequest_0())
        if ((JR.eq(this.f_streetAddress.isValid_0(), false))) {
            return false
        }
        return this.f_streetAddress.isValid_0()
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


