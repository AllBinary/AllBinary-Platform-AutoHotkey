; Generated Code Do Not Modify
; package admin.taghelpers

class CustomLoaderHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.CustomLoaderHelper"
    static f_FACTORYNAME := "CustomLoaderHelperFactory"

    initFields_CustomLoaderHelperFactory() {
    }
    jinit_CustomLoaderHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CustomLoaderHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        l_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
        return HelperFactory.getInstance_5(l_abeClientInformation, CustomLoaderHelperFactory.f_FACTORYNAME, CustomLoaderHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
    getInstance_1(l_abeClientInformation) {
        return HelperFactory.getInstance_3(l_abeClientInformation, CustomLoaderHelperFactory.f_FACTORYNAME, CustomLoaderHelperFactory.f_CLASSNAME)
    }
}


