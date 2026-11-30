; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentProcessHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.PaymentProcessHelper"
    static f_FACTORYNAME := "PaymentProcessFactory"

    initFields_PaymentProcessHelperFactory() {
    }
    jinit_PaymentProcessHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentProcessHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(PaymentProcessHelperFactory.f_FACTORYNAME, PaymentProcessHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


