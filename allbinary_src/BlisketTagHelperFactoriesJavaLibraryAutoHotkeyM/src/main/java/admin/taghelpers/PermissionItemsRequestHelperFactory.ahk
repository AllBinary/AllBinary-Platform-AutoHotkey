; Generated Code Do Not Modify
; package admin.taghelpers

class PermissionItemsRequestHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_PermissionItemsRequestHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PermissionItemsRequestHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_PermissionItemsRequestHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return PermissionItemsRequestHelper().jinit_PermissionItemsRequestHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68771e {
            jcaughtN68771 := JR.caught(jcaughtN68771e)
            if (JR.instanceOf(jcaughtN68771, "Exception")) {
                l_e := jcaughtN68771
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68771
            }
        }
    }
}


