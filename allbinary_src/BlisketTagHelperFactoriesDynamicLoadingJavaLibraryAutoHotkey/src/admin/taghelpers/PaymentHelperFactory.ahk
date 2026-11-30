; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.PaymentHelper"
    static f_FACTORYNAME := "PaymentHelperFactory"

    initFields_PaymentHelperFactory() {
    }
    jinit_PaymentHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(PaymentHelperFactory.f_FACTORYNAME, PaymentHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


