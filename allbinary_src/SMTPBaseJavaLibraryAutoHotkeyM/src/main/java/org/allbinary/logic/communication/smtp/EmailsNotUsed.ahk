; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp

class EmailsNotUsed extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_emailInfoVector := JNull

    initFields_EmailsNotUsed() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_EmailsNotUsed_0() {
        this.jinit_JObject_0()
        this.initFields_EmailsNotUsed()
        this.f_emailInfoVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    toXmlNode_1(l_document) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENT)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "toXmlNode")
            }
            l_node := l_document.createElement_1(EmailData.f_NAME)
            l_size := this.f_emailInfoVector.size_0()
            l_index := 0
            jforN70770 := true
            while ((jforN70770 ? (jforN70770 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_email := this.f_emailInfoVector.get_1(l_index)
                l_emailNode := l_email.toXmlNode_1(l_document)
                if ((l_emailNode != JNull)) {
                    l_node.appendChild_1(l_emailNode)
                }
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENT)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_END, this, "toXmlNode()")
            }
            return l_node
        } catch Any as jcaughtN70537e {
            jcaughtN70537 := JR.caught(jcaughtN70537e)
            if (JR.instanceOf(jcaughtN70537, "Exception")) {
                l_e := jcaughtN70537
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlNode()", l_e)
            }
            l_error := "Error Processing Order.  Please contact us if error persists.<p/>"
            return BasicErrorNodeUtil.get_2(l_document, l_error)
            } else {
                throw jcaughtN70537
            }
        }
    }
}


