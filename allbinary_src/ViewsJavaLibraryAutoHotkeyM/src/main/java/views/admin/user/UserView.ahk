; Generated Code Do Not Modify
; package views.admin.user

class UserView extends HttpContextView {
    f_logUtil := JNull
    f_user := JNull

    initFields_UserView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UserView_1(l_transformInfoInterface) {
        this.jinit_HttpContextView_1(l_transformInfoInterface)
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
        } catch Any as jcaughtN70230e {
            jcaughtN70230 := JR.caught(jcaughtN70230e)
            if (JR.instanceOf(jcaughtN70230, "Exception")) {
                l_e := jcaughtN70230
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70230
            }
        }
    }
}


