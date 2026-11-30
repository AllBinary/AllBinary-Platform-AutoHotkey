; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.info

class EmailInfo extends JObject {
    f_logUtil := JNull
    f_basicEmailInfo := JNull
    f_htmlAttachment := JNull
    f_contentBase := JNull

    initFields_EmailInfo() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EmailInfo_1(l_basicEmailInfo) {
        this.jinit_JObject_0()
        this.initFields_EmailInfo()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, l_commonStrings.f_CONSTRUCTOR)
        }
        this.init_3(l_basicEmailInfo, JNull, JNull)
        return this
    }
    jinit_EmailInfo_3(l_basicEmailInfo, l_htmlAttachment, l_contentBase) {
        this.jinit_JObject_0()
        this.initFields_EmailInfo()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, l_commonStrings.f_CONSTRUCTOR)
        }
        this.init_3(l_basicEmailInfo, JNull, JNull)
        return this
    }
    init_3(l_basicEmailInfo, l_htmlAttachment, l_contentBase) {
        this.f_basicEmailInfo := l_basicEmailInfo
        this.f_htmlAttachment := l_htmlAttachment
        this.f_contentBase := l_contentBase
    }
    getBasicEmailInfo_0() {
        return this.f_basicEmailInfo
    }
    getHtmlAttachment_0() {
        return this.f_htmlAttachment
    }
    getContentBase_0() {
        return this.f_contentBase
    }
    toString_0() {
        return ("Email Info: `n " . this.getBasicEmailInfo_0().toString_0())
    }
}


