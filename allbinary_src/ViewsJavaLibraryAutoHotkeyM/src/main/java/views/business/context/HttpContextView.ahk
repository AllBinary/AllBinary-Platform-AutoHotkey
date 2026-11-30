; Generated Code Do Not Modify
; package views.business.context

class HttpContextView extends HttpComponentView {
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_HttpContextView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_HttpContextView_1(l_transformInfoInterface) {
        this.jinit_HttpComponentView_1(l_transformInfoInterface)
        this.initFields_HttpContextView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.setTransformDocumentInterface_1(TransformHttpRequestDocumentFactory.getInstance_2(this.getPageContext_0(), this.getWeblisketSession_0()))
        return this
    }
    view_0() {
        try {
            this.toXmlDoc_0()
            l_success := XmlDocumentHelper.toString_1(this.getDoc_0())
            l_result := ContextTransformer().jinit_ContextTransformer_2(this.f_abeClientInformation, this.getTransformInfoInterface_0()).translate_1(l_success)
            return l_result
        } catch Any as jcaughtN70461e {
            jcaughtN70461 := JR.caught(jcaughtN70461e)
            if (JR.instanceOf(jcaughtN70461, "Exception")) {
                l_e := jcaughtN70461
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70461
            }
        }
    }
}


