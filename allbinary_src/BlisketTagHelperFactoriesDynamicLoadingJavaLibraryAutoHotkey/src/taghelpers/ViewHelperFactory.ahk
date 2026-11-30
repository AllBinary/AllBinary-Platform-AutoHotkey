; Generated Code Do Not Modify
; package taghelpers

class ViewHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "taghelpers.ViewHelper"
    static f_FACTORYNAME := "taghelpers.ViewHelperFactory"

    initFields_ViewHelperFactory() {
    }
    jinit_ViewHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ViewHelperFactory()
        return this
    }
    getInstance_2(l_propertiesHashMap, l_pageContext) {
        return HelperFactory.getInstance_4(ViewHelperFactory.f_FACTORYNAME, ViewHelperFactory.f_CLASSNAME, l_propertiesHashMap, l_pageContext)
    }
}


