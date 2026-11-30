; Generated Code Do Not Modify
; package views.generic.user

class UserView extends HttpStoreComponentView {
    f_logUtil := JNull
    f_user := JNull

    initFields_UserView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UserView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_UserView()
        return this
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(UserDomNode().jinit_UserDomNode_1(this.f_user))
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN70267e {
            jcaughtN70267 := JR.caught(jcaughtN70267e)
            if (JR.instanceOf(jcaughtN70267, "Exception")) {
                l_e := jcaughtN70267
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70267
            }
        }
    }
}


