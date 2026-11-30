; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.hedges.header

class TopBarView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_heading := JNull

    initFields_TopBarView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TopBarView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_TopBarView()
        return this
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this)
    }
    toXmlNode_1(l_document) {
        try {
            return this.f_heading.toXmlNode_1(l_document)
        } catch Any as jcaughtN70546e {
            jcaughtN70546 := JR.caught(jcaughtN70546e)
            if (JR.instanceOf(jcaughtN70546, "Exception")) {
                l_e := jcaughtN70546
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70546
            }
        }
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN70818e {
            jcaughtN70818 := JR.caught(jcaughtN70818e)
            if (JR.instanceOf(jcaughtN70818, "Exception")) {
                l_e := jcaughtN70818
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70818
            }
        }
    }
}


