; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentProcessHelper extends TagHelper {
    f_paymentProcessorComponent := JNull

    initFields_PaymentProcessHelper() {
    }
    jinit_PaymentProcessHelper_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_PaymentProcessHelper()
        l_transformInfoInterface := TransformInfoHttpFactory.getInstance_2(l_propertiesHashMap, l_pageContext)
        this.f_paymentProcessorComponent := PaymentProcessorComponent().jinit_PaymentProcessorComponent_1(l_transformInfoInterface)
        return this
    }
    process_0() {
        return this.f_paymentProcessorComponent.view_0()
    }
}


