; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.info

class BasicEmailInfo extends JObject {
    f_logUtil := JNull
    f_subject := JNull
    f_textBody := JNull
    f_emailServerConfigurationInterface := JNull

    initFields_BasicEmailInfo() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicEmailInfo_2(l_subject, l_textBody) {
        this.jinit_JObject_0()
        this.initFields_BasicEmailInfo()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_START, this, l_commonStrings.f_CONSTRUCTOR)
        }
        this.f_subject := l_subject
        this.f_textBody := l_textBody
        return this
    }
    getSubject_0() {
        return this.f_subject
    }
    getTextBody_0() {
        return this.f_textBody
    }
    getEmailServerConfigurationInterface_0() {
        return this.f_emailServerConfigurationInterface
    }
    setEmailServerConfigurationInterface_1(l_emailServerConfigurationInterface) {
        this.f_emailServerConfigurationInterface := l_emailServerConfigurationInterface
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.getEmailServerConfigurationInterface_0().toString_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1("Subject: `n")
        l_stringBuffer.append_1(this.getSubject_0())
        l_stringBuffer.append_1("`nText Body: `n")
        l_stringBuffer.append_1(this.getTextBody_0())
        return l_stringBuffer.toString_0()
    }
    init_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


