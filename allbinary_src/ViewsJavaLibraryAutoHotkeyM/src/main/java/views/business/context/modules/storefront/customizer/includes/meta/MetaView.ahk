; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.meta

class MetaView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_metasValidation := JNull

    initFields_MetaView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_MetaView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_MetaView()
        this.f_metasValidation := MetasValidation().jinit_MetasValidation_1(this.getWeblisketSession_0().getStoreName_0())
        return this
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this.f_metasValidation)
    }
    toXmlNode_1(l_document) {
        try {
            return this.f_metasValidation.toXmlNode_1(l_document)
        } catch Any as jcaughtN70788e {
            jcaughtN70788 := JR.caught(jcaughtN70788e)
            if (JR.instanceOf(jcaughtN70788, "Exception")) {
                l_e := jcaughtN70788
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70788
            }
        }
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN71060e {
            jcaughtN71060 := JR.caught(jcaughtN71060e)
            if (JR.instanceOf(jcaughtN71060, "Exception")) {
                l_e := jcaughtN71060
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71060
            }
        }
    }
}


