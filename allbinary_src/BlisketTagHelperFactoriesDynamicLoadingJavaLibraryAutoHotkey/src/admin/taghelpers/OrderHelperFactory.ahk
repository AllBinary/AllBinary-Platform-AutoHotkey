; Generated Code Do Not Modify
; package admin.taghelpers

class OrderHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.OrderHelper"
    static f_FACTORYNAME := "OrderHelperFactory"

    initFields_OrderHelperFactory() {
    }
    jinit_OrderHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OrderHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(OrderHelperFactory.f_FACTORYNAME, OrderHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


