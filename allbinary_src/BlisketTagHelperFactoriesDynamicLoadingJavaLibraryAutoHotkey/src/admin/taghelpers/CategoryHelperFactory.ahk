; Generated Code Do Not Modify
; package admin.taghelpers

class CategoryHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.CategoryHelper"
    static f_FACTORYNAME := "CategoryHelperFactory"

    initFields_CategoryHelperFactory() {
    }
    jinit_CategoryHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CategoryHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(CategoryHelperFactory.f_FACTORYNAME, CategoryHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


