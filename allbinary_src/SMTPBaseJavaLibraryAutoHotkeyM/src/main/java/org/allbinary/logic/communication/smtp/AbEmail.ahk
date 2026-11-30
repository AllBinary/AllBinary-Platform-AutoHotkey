; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp

class AbEmail extends JObject {
    static jinterfaces := " EmailInterface "
    f_email := JNull

    initFields_AbEmail() {
    }
    jinit_AbEmail_7(l_server, l_from, l_to, l_subject, l_textBody, l_htmlAttachment, l_contentBase) {
        this.jinit_JObject_0()
        this.initFields_AbEmail()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
            this.f_email := Email().jinit_Email_8(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase, true)
        } else {
            this.f_email := Email().jinit_Email_7(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase)
        }
        return this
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
    getEmail_0() {
        return this.f_email
    }
    toXmlDoc_0() {
        return this.f_email.toXmlDoc_0()
    }
}


