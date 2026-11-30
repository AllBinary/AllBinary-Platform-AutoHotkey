; Generated Code Do Not Modify
; package views.admin.workflow

class WorkFlowView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_workFlowInterface := JNull

    initFields_WorkFlowView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_WorkFlowView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_WorkFlowView()
        return this
    }
    toXmlNode_1(l_document) {
        try {
            return JNull
        } catch Any as jcaughtN70212e {
            jcaughtN70212 := JR.caught(jcaughtN70212e)
            if (JR.instanceOf(jcaughtN70212, "Exception")) {
                l_e := jcaughtN70212
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlNode()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70212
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
        } catch Any as jcaughtN70504e {
            jcaughtN70504 := JR.caught(jcaughtN70504e)
            if (JR.instanceOf(jcaughtN70504, "Exception")) {
                l_e := jcaughtN70504
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70504
            }
        }
    }
}


