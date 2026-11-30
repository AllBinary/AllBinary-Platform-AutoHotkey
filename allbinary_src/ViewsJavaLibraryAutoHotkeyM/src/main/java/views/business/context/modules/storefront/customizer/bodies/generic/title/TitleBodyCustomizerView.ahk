; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.bodies.generic.title

class TitleBodyCustomizerView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_titleBody := JNull
    static f_NAME := "None"

    initFields_TitleBodyCustomizerView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TitleBodyCustomizerView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_TitleBodyCustomizerView()
        return this
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this.f_titleBody)
        this.addDomNodeInterface_1(this)
    }
    toXmlNode_1(l_document) {
        l_pageName := TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(this.getTransformInfoInterface_0().getName_0(), this.getWeblisketSession_0().getStoreName_0())
        if (StringValidationUtil.getInstance_0().isEmpty_1(l_pageName)) {
            l_pageName := TitleBodyCustomizerView.f_NAME
        }
        return ModDomHelper.createNameValueNodes_3(l_document, PageData.getInstance_0().f_NAME, l_pageName)
    }
    view_0() {
        try {
            l_success := XmlDocumentHelper.toString_1(this.getDoc_0())
            l_result := StoreTransformer().jinit_StoreTransformer_2(this.f_abeClientInformation, this.getTransformInfoInterface_0()).translate_1(l_success)
            return StringEscapeUtils.unescapeHtml3_1(l_result)
        } catch Any as jcaughtN72177e {
            jcaughtN72177 := JR.caught(jcaughtN72177e)
            if (JR.instanceOf(jcaughtN72177, "Exception")) {
                l_e := jcaughtN72177
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN72177
            }
        }
    }
}


