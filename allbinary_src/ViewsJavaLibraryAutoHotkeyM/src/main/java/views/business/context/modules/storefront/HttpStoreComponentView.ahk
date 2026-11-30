; Generated Code Do Not Modify
; package views.business.context.modules.storefront

class HttpStoreComponentView extends HttpComponentView {
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_HttpStoreComponentView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_HttpStoreComponentView_1(l_transformInfoInterface) {
        this.jinit_HttpComponentView_1(l_transformInfoInterface)
        this.initFields_HttpStoreComponentView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.setTransformDocumentInterface_1(TransformStoreDocumentFactory.getInstance_2(this.getPageContext_0(), this.getWeblisketSession_0()))
        return this
    }
    view_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "view")
            }
            this.toXmlDoc_0()
            l_success := XmlDocumentHelper.toString_1(this.getDoc_0())
            l_result := StoreTransformer().jinit_StoreTransformer_2(this.f_abeClientInformation, this.getTransformInfoInterface_0()).translate_1(l_success)
            return l_result
        } catch Any as jcaughtN70477e {
            jcaughtN70477 := JR.caught(jcaughtN70477e)
            if (JR.instanceOf(jcaughtN70477, "Exception")) {
                l_e := jcaughtN70477
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70477
            }
        }
    }
}


