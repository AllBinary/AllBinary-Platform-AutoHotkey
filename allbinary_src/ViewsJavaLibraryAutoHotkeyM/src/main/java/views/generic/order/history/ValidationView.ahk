; Generated Code Do Not Modify
; package views.generic.order.history

class ValidationView extends OrderHistoryView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_ValidationView() {
    }
    jinit_ValidationView_1(l_transformInfoInterface) {
        this.jinit_OrderHistoryView_1(l_transformInfoInterface)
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


