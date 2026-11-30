; Generated Code Do Not Modify
; package admin.tags

class UserTag extends TableTag {
    f_role := JNull
    f_enable := JNull

    initFields_UserTag() {
    }
    jinit_UserTag_0() {
        this.jinit_TableTag_0()
        this.initFields_UserTag()
        this.setTagHelperFactory_1(UserHelperFactory().jinit_UserHelperFactory_0())
        this.setTagRequestHelperFactory_1(UserHelperFactory().jinit_UserHelperFactory_0())
        return this
    }
    setRole_1(l_value) {
        this.f_role := l_value
        this.getPropertiesHashMap_0().put_2(UserRoleData.f_NAME, this.f_role)
    }
    setEnable_1(l_value) {
        this.f_enable := l_value
        this.getPropertiesHashMap_0().put_2(EntryData.getInstance_0().f_ENABLE, this.f_enable)
    }
    doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                return super.doStartTag_0()
            }
            return JR.getStatic(UserTag, "f_SKIP_BODY")
        } catch Any as jcaughtN67546e {
            jcaughtN67546 := JR.caught(jcaughtN67546e)
            if (JR.instanceOf(jcaughtN67546, "Exception")) {
                l_e := jcaughtN67546
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(UserTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN67546
            }
        }
    }
}


