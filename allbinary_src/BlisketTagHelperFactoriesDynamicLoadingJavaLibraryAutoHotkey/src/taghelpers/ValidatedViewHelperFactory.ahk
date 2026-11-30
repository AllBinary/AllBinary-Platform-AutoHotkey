; Generated Code Do Not Modify
; package taghelpers

class ValidatedViewHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "taghelpers.ValidationViewHelper"
    static f_FACTORYNAME := "taghelpers.ValidationViewHelperFactory"

    initFields_ValidatedViewHelperFactory() {
    }
    jinit_ValidatedViewHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ValidatedViewHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(ValidatedViewHelperFactory.f_FACTORYNAME, ValidatedViewHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


