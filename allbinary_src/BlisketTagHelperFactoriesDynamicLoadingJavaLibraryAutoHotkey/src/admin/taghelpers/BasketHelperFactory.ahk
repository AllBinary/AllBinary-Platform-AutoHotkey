; Generated Code Do Not Modify
; package admin.taghelpers

class BasketHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.BasketHelper"
    static f_FACTORYNAME := "BasketHelperFactory"

    initFields_BasketHelperFactory() {
    }
    jinit_BasketHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasketHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(BasketHelperFactory.f_FACTORYNAME, BasketHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


