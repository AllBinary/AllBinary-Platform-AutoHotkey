; Generated Code Do Not Modify
; package views.generic.user

class UsersView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_userVector := JNull

    initFields_UsersView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UsersView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_UsersView()
        return this
    }
    toXmlNode_1(l_document) {
        try {
            l_usersNode := l_document.createElement_1(UsersData.f_NAME)
            l_size := this.f_userVector.size_0()
            l_index := 0
            jforN73528 := true
            while ((jforN73528 ? (jforN73528 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_userInterface := this.f_userVector.get_1(l_index)
                if ((l_userInterface != JNull)) {
                    l_node := UserDomNode().jinit_UserDomNode_1(l_userInterface).toXmlNode_1(l_document)
                    l_usersNode.appendChild_1(l_node)
                } else {
                    this.f_logUtil.putF_3("UserHelper", this, "toXmlNode")
                }
            }
            return l_usersNode
        } catch Any as jcaughtN73416e {
            jcaughtN73416 := JR.caught(jcaughtN73416e)
            if (JR.instanceOf(jcaughtN73416, "Exception")) {
                l_e := jcaughtN73416
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN73416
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
        } catch Any as jcaughtN74131e {
            jcaughtN74131 := JR.caught(jcaughtN74131e)
            if (JR.instanceOf(jcaughtN74131, "Exception")) {
                l_e := jcaughtN74131
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN74131
            }
        }
    }
}


