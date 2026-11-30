; Generated Code Do Not Modify
; package views.generic.address.billing

class ValidationView extends BillingAddressesView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_ValidationView() {
    }
    jinit_ValidationView_1(l_transformInfoInterface) {
        this.jinit_BillingAddressesView_1(l_transformInfoInterface)
        this.initFields_ValidationView()
        return this
    }
    isValid_0() {
        l_billingAddressesEntity := BillingAddressesEntity().jinit_BillingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0())
        this.f_streetAddresses := l_billingAddressesEntity.get_0()
        if ((this.f_streetAddresses == JNull)) {
            return false
        }
        if ((this.f_streetAddresses.size_0() < 1)) {
            return false
        }
        return true
    }
    validationInfo_0() {
        return "No Billing Addresses to display.<br />"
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


