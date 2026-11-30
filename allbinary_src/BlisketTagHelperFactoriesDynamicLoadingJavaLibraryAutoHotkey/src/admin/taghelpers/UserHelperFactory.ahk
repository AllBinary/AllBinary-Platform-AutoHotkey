; Generated Code Do Not Modify
; package admin.taghelpers

class UserHelperFactory extends JObject {
    static jinterfaces := " TagHelperFactoryInterface "
    static f_CLASSNAME := "admin.taghelpers.UserHelper"
    static f_FACTORYNAME := "UserHelperFactory"

    initFields_UserHelperFactory() {
    }
    jinit_UserHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_UserHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        return HelperFactory.getInstance_4(UserHelperFactory.f_FACTORYNAME, UserHelperFactory.f_CLASSNAME, l_hashMap, l_pageContext)
    }
}


