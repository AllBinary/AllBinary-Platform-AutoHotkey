; Generated Code Do Not Modify
; package admin.taghelpers

class QuoteHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.QuoteHelper"
    static f_FACTORYNAME := "QuoteHelperFactory"

    initFields_QuoteHelperFactory() {
    }
    jinit_QuoteHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_QuoteHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(QuoteHelperFactory.f_FACTORYNAME, QuoteHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


