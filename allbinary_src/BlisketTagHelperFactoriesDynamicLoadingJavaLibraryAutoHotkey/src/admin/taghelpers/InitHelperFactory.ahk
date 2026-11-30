; Generated Code Do Not Modify
; package admin.taghelpers

class InitHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.InitHelper"
    static f_FACTORYNAME := "InitHelperFactory"

    initFields_InitHelperFactory() {
    }
    jinit_InitHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InitHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(InitHelperFactory.f_FACTORYNAME, InitHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


