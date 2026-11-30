; Generated Code Do Not Modify
; package views.admin.user

class UsersView extends HttpContextView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_userVector := JNull

    initFields_UsersView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UsersView_1(l_transformInfoInterface) {
        this.jinit_HttpContextView_1(l_transformInfoInterface)
        this.initFields_UsersView()
        return this
    }
    toXmlNode_1(l_document) {
        try {
            l_usersNode := l_document.createElement_1(UsersData.f_NAME)
            l_size := this.f_userVector.size_0()
            l_index := 0
            jforN73491 := true
            while ((jforN73491 ? (jforN73491 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_userInterface := this.f_userVector.get_1(l_index)
                if ((l_userInterface != JNull)) {
                    l_node := UserDomNode().jinit_UserDomNode_1(l_userInterface).toXmlNode_1(l_document)
                    l_usersNode.appendChild_1(l_node)
                } else {
                    this.f_logUtil.putF_3("UserHelper", this, "toXmlNode")
                }
            }
            return l_usersNode
        } catch Any as jcaughtN73379e {
            jcaughtN73379 := JR.caught(jcaughtN73379e)
            if (JR.instanceOf(jcaughtN73379, "Exception")) {
                l_e := jcaughtN73379
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN73379
            }
        }
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN74090e {
            jcaughtN74090 := JR.caught(jcaughtN74090e)
            if (JR.instanceOf(jcaughtN74090, "Exception")) {
                l_e := jcaughtN74090
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN74090
            }
        }
    }
}


