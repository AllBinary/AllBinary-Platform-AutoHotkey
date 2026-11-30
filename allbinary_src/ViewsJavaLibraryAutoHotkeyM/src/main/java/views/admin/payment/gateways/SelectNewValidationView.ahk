; Generated Code Do Not Modify
; package views.admin.payment.gateways

class SelectNewValidationView extends HttpStoreComponentView {
    static jinterfaces := " ValidationComponentInterface "

    initFields_SelectNewValidationView() {
    }
    jinit_SelectNewValidationView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_SelectNewValidationView()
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
        throw JR.throwable(Exception().jinit_Exception_1("validationInfo"))
    }
    toXmlDoc_0() {
        return JNull
    }
    toXmlNode_1(l_document) {
        return JNull
    }
    view_0() {
        return SelectNewView().jinit_SelectNewView_1(this.getTransformInfoInterface_0()).view_0()
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


