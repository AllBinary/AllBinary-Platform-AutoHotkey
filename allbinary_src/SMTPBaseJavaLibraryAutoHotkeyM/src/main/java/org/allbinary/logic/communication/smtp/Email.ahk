; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp

class Email extends JObject {
    static jinterfaces := " EmailInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_msg := JNull
    f_properties := JNull
    f_bs := JNull
    f_isDebug := false
    static f_DEBUG := "mail.debug"
    static f_SMTP_HOST := "mail.smtp.host"
    static f_SMTP_PORT := "mail.smtp.port"
    static f_SMTP_USER := "mail.smtp.user"
    static f_SMTP_RETURN_ADDRESS := "mail.from"
    static f_SMTP_LOCAL_HOST := "mail.smtp.localhost"

    initFields_Email() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_Email_7(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase) {
        this.jinit_JObject_0()
        this.initFields_Email()
        this.f_isDebug := false
        this.init_7(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase)
        return this
    }
    jinit_Email_8(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase, l_isDebug) {
        this.jinit_JObject_0()
        this.initFields_Email()
        this.f_isDebug := l_isDebug
        this.init_7(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase)
        return this
    }
    init_7(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase) {
        try {
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            l_mimeBodyParts := JR.newArray(((!l_stringValidationUtil.isEmpty_1(l_htmlAttachment)) ? 2 : 1), JNull)
            l_mimeBodyParts[1] := MimeBodyPart().jinit_MimeBodyPart_0()
            l_mimeBodyParts[1].setText_1(l_textBody)
            if ((!l_stringValidationUtil.isEmpty_1(l_htmlAttachment))) {
                l_internetHeaders := InternetHeaders().jinit_InternetHeaders_0()
                l_internetHeaders.addHeader_2("Content-Type", "text/html")
                if ((!l_stringValidationUtil.isEmpty_1(l_contentBase))) {
                    l_internetHeaders.addHeader_2("Content-Base", l_contentBase)
                }
                l_mimeBodyParts[2] := MimeBodyPart().jinit_MimeBodyPart_2(l_internetHeaders, l_htmlAttachment.getBytes_0())
            }
            this.init_8(l_server, JNull, [InternetAddress().jinit_InternetAddress_1(l_from)], [InternetAddress().jinit_InternetAddress_1(l_to)], JNull, JNull, l_subject, l_mimeBodyParts)
        } catch Any as jcaughtN73853e {
            jcaughtN73853 := JR.caught(jcaughtN73853e)
            if (JR.instanceOf(jcaughtN73853, "Exception")) {
                l_e := jcaughtN73853
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "emailConstructor", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN73853
            }
        }
    }
    init_8(l_server, l_authenticator, l_addresses_from, l_addresses_to, l_addresses_cc, l_addresses_bcc, l_subject, l_mimeBodyParts) {
        this.f_properties := Properties().jinit_Properties_0()
        this.f_properties.put_2(Email.f_SMTP_HOST, l_server)
        try {
            l_hostName := StringUtil.getInstance_0().f_EMPTY_STRING
            if (StringValidationUtil.getInstance_0().isEmpty_1(l_hostName)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                    this.f_logUtil.putF_3("Unable to get HostName so using fake", this, "init()")
                }
                this.f_properties.put_2(Email.f_SMTP_LOCAL_HOST, "FakeHostName")
            }
        } catch Any as jcaughtN74979e {
            jcaughtN74979 := JR.caught(jcaughtN74979e)
            if (JR.instanceOf(jcaughtN74979, "Exception")) {
                l_e := jcaughtN74979
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                this.f_logUtil.put_4("Continuing on Exception: Unable to get HostName", this, "init()", l_e)
            }
            this.f_properties.put_2(Email.f_SMTP_LOCAL_HOST, "FakeHostName")
            } else {
                throw jcaughtN74979
            }
        }
        if (this.f_isDebug) {
            this.f_properties.put_2(Email.f_DEBUG, "true")
        }
        l_session := Session.getInstance_2(this.f_properties, l_authenticator)
        if (this.f_isDebug) {
            l_session.setDebug_1(true)
            this.f_bs := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            l_printStream := PrintStream().jinit_PrintStream_1(this.f_bs)
            l_session.setDebugOut_1(l_printStream)
        }
        this.f_msg := MimeMessage().jinit_MimeMessage_1(l_session)
        this.f_msg.addFrom_1(l_addresses_from)
        this.f_msg.setRecipients_2(Message.f_RecipientType.f_TO, l_addresses_to)
        this.f_msg.setRecipients_2(Message.f_RecipientType.f_CC, l_addresses_cc)
        this.f_msg.setRecipients_2(Message.f_RecipientType.f_BCC, l_addresses_bcc)
        this.f_msg.setSubject_1(l_subject)
        l_mimeMultipart := MimeMultipart().jinit_MimeMultipart_0()
        l_i := 0
        jforN76042 := true
        while ((jforN76042 ? (jforN76042 := false, true) : (l_i++, true)) && ((l_i < l_mimeBodyParts.Length))) {
            l_mimeMultipart.addBodyPart_1(l_mimeBodyParts[l_i + 1])
        }
        this.f_msg.setContent_1(l_mimeMultipart)
    }
    getMimeMessage_0() {
        return this.f_msg
    }
    getDebugInfo_0() {
        if (this.f_isDebug) {
            return ("More Logging Before This To Standard Out: " . JR.str(JString.newString_1(this.f_bs.toString_0())))
        } else {
            return "Debugging Is Off"
        }
    }
    log_0() {
        return ("`nHashMap: " . this.toHashMap_0().toString_0())
    }
    toHashMap_0() {
        try {
            l_hashMap := StdUtil.getInstance_0().createHashMap_0()
            l_hashMap.put_2(EmailData.f_SERVER, this.f_properties.get_1(Email.f_SMTP_HOST))
            l_addresses := this.f_msg.getFrom_0()
            if ((l_addresses != JNull)) {
                l_index := 0
                jforN76864 := true
                while ((jforN76864 ? (jforN76864 := false, true) : (l_index++, true)) && ((l_index < l_addresses.Length))) {
                    l_hashMap.put_2(EmailData.f_FROM, l_addresses[l_index + 1].toString_0())
                }
            }
            l_addresses := this.f_msg.getRecipients_1(Message.f_RecipientType.f_TO)
            if ((l_addresses != JNull)) {
                l_index := 0
                jforN77103 := true
                while ((jforN77103 ? (jforN77103 := false, true) : (l_index++, true)) && ((l_index < l_addresses.Length))) {
                    l_hashMap.put_2(EmailData.f_TO, l_addresses[l_index + 1].toString_0())
                }
            }
            l_addresses := this.f_msg.getRecipients_1(Message.f_RecipientType.f_CC)
            if ((l_addresses != JNull)) {
                l_index := 0
                jforN77342 := true
                while ((jforN77342 ? (jforN77342 := false, true) : (l_index++, true)) && ((l_index < l_addresses.Length))) {
                    l_hashMap.put_2(EmailData.f_CC, l_addresses[l_index + 1].toString_0())
                }
            }
            l_addresses := this.f_msg.getRecipients_1(Message.f_RecipientType.f_BCC)
            if ((l_addresses != JNull)) {
                l_index := 0
                jforN77581 := true
                while ((jforN77581 ? (jforN77581 := false, true) : (l_index++, true)) && ((l_index < l_addresses.Length))) {
                    l_hashMap.put_2(EmailData.f_BCC, l_addresses[l_index + 1].toString_0())
                }
            }
            l_hashMap.put_2(EmailData.f_SUBJECT, this.f_msg.getSubject_0())
            l_mimeMultipart := this.f_msg.getContent_0()
            if ((l_mimeMultipart != JNull)) {
                l_index := 0
                jforN77870 := true
                while ((jforN77870 ? (jforN77870 := false, true) : (l_index++, true)) && ((l_index < l_mimeMultipart.getCount_0()))) {
                    l_content := l_mimeMultipart.getBodyPart_1(l_index).getContent_0()
                    l_hashMap.put_2(EmailData.f_CONTENT, l_content)
                }
            }
            return l_hashMap
        } catch Any as jcaughtN76641e {
            jcaughtN76641 := JR.caught(jcaughtN76641e)
            if (JR.instanceOf(jcaughtN76641, "Exception")) {
                l_e := jcaughtN76641
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toHashMap()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN76641
            }
        }
    }
    toXmlNode_1(l_document) {
        l_node := ModDomHelper.createNameValueNodes_3(l_document, EmailData.f_NAME, this.toHashMap_0())
        return l_node
    }
    toXmlDoc_0() {
        throw JR.throwable(Exception().jinit_Exception_1(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED))
    }
}


