; Generated Code Do Not Modify
; package admin.taghelpers

class CustomItemsHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.CustomItemsHelper"
    static f_FACTORYNAME := "CustomItemselperFactory"

    initFields_CustomItemsHelperFactory() {
    }
    jinit_CustomItemsHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CustomItemsHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(CustomItemsHelperFactory.f_FACTORYNAME, CustomItemsHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


