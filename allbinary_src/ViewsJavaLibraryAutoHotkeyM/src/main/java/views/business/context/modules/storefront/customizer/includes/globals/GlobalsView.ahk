; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.globals

class GlobalsView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_globalsValidation := JNull

    initFields_GlobalsView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GlobalsView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_GlobalsView()
        this.f_globalsValidation := GlobalsValidation().jinit_GlobalsValidation_1(this.getWeblisketSession_0().getStoreName_0())
        return this
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this.f_globalsValidation)
    }
    toXmlNode_1(l_document) {
        try {
            return this.f_globalsValidation.toXmlNode_1(l_document)
        } catch Any as jcaughtN70783e {
            jcaughtN70783 := JR.caught(jcaughtN70783e)
            if (JR.instanceOf(jcaughtN70783, "Exception")) {
                l_e := jcaughtN70783
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70783
            }
        }
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN71055e {
            jcaughtN71055 := JR.caught(jcaughtN71055e)
            if (JR.instanceOf(jcaughtN71055, "Exception")) {
                l_e := jcaughtN71055
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71055
            }
        }
    }
}


