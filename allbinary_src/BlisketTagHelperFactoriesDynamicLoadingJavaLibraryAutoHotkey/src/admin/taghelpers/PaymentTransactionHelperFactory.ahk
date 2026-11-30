; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentTransactionHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.PaymentTransactionHelper"
    static f_FACTORYNAME := "PaymentTransactionFactory"

    initFields_PaymentTransactionHelperFactory() {
    }
    jinit_PaymentTransactionHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentTransactionHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(PaymentTransactionHelperFactory.f_FACTORYNAME, PaymentTransactionHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


