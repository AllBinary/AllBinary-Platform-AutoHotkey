; Generated Code Do Not Modify
; package views.generic.basket

class ValidationView extends BasketView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_ValidationView() {
    }
    jinit_ValidationView_1(l_transformInfoInterface) {
        this.jinit_BasketView_1(l_transformInfoInterface)
        this.initFields_ValidationView()
        return this
    }
    isValid_0() {
        return true
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    validationInfo_0() {
        return MESSAGES.f_CONTACTADMIN
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


