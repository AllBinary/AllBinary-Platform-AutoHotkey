; Generated Code Do Not Modify
; package views.generic.address.shipping

class DeleteValidationView extends ShippingAddressView {
    static jinterfaces := " ValidationComponentInterface "
    f_value := JNull

    initFields_DeleteValidationView() {
    }
    jinit_DeleteValidationView_1(l_transformInfoInterface) {
        this.jinit_ShippingAddressView_1(l_transformInfoInterface)
        this.initFields_DeleteValidationView()
        l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
        this.f_value := l_httpTransformInfoInterface.getPageContext_0().getRequest_0().getParameter_1(StreetAddressData.f_ID)
        return this
    }
    isValid_0() {
        if ((this.getWeblisketSession_0().getUserName_0() != JNull)) {
            return false
        }
        l_billingAddressesEntity := ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0())
        this.f_streetAddress := l_billingAddressesEntity.get_1(this.f_value)
        if ((this.f_streetAddress == JNull)) {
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


