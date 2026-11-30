; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp

class BasicEmail extends JObject {
    static jinterfaces := " EmailInterface "
    f_email := JNull

    initFields_BasicEmail() {
    }
    jinit_BasicEmail_2(l_emailInfo, l_to) {
        this.jinit_JObject_0()
        this.initFields_BasicEmail()
        l_basicEmailInfo := l_emailInfo.getBasicEmailInfo_0()
        this.f_email := AbEmail().jinit_AbEmail_7(l_basicEmailInfo.getEmailServerConfigurationInterface_0().getSmtpServer_0(), l_basicEmailInfo.getEmailServerConfigurationInterface_0().getAccountName_0(), l_to, l_basicEmailInfo.getSubject_0(), l_basicEmailInfo.getTextBody_0(), l_emailInfo.getHtmlAttachment_0(), l_emailInfo.getContentBase_0())
        return this
    }
    getEmail_0() {
        return this.f_email.getEmail_0()
    }
    getMimeMessage_0() {
        return this.f_email.getMimeMessage_0()
    }
    getDebugInfo_0() {
        return this.f_email.getDebugInfo_0()
    }
    log_0() {
        return this.f_email.log_0()
    }
    toHashMap_0() {
        return this.f_email.toHashMap_0()
    }
    toXmlNode_1(l_document) {
        return this.f_email.toXmlNode_1(l_document)
    }
    toXmlDoc_0() {
        return this.f_email.toXmlDoc_0()
    }
}


