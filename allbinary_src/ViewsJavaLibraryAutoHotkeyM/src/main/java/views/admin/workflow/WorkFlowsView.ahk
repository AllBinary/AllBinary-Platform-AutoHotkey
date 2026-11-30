; Generated Code Do Not Modify
; package views.admin.workflow

class WorkFlowsView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_workFlowsVector := JNull

    initFields_WorkFlowsView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_WorkFlowsView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_WorkFlowsView()
        this.f_workFlowsVector := WorkFlowEntityFactory.getInstance_0().create2_0().get_1(this.getWeblisketSession_0().getStoreName_0())
        return this
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN71383e {
            jcaughtN71383 := JR.caught(jcaughtN71383e)
            if (JR.instanceOf(jcaughtN71383, "Exception")) {
                l_e := jcaughtN71383
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71383
            }
        }
    }
    toXmlNode_1(l_document) {
        try {
            l_node := l_document.createElement_1(WorkFlowData.getInstance_0().f_WORKFLOWS)
            l_size := this.f_workFlowsVector.size_0()
            l_index := 0
            jforN71758 := true
            while ((jforN71758 ? (jforN71758 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_workFlowInterface := this.f_workFlowsVector.get_1(l_index)
            }
            return l_node
        } catch Any as jcaughtN71631e {
            jcaughtN71631 := JR.caught(jcaughtN71631e)
            if (JR.instanceOf(jcaughtN71631, "Exception")) {
                l_e := jcaughtN71631
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlNode()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71631
            }
        }
    }
}


