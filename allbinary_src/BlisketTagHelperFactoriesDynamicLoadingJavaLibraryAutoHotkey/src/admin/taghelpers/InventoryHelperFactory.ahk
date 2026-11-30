; Generated Code Do Not Modify
; package admin.taghelpers

class InventoryHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.InventoryHelper"
    static f_FACTORYNAME := "InventoryHelperFactory"

    initFields_InventoryHelperFactory() {
    }
    jinit_InventoryHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InventoryHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(InventoryHelperFactory.f_FACTORYNAME, InventoryHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


