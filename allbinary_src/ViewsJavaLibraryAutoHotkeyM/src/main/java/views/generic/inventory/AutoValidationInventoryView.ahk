; Generated Code Do Not Modify
; package views.generic.inventory

class AutoValidationInventoryView extends InventoryView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_AutoValidationInventoryView() {
    }
    jinit_AutoValidationInventoryView_1(l_transformInfoInterface) {
        this.jinit_InventoryView_1(l_transformInfoInterface)
        this.initFields_AutoValidationInventoryView()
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
        return JNull
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


