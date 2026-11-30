; Generated Code Do Not Modify
; package admin.tags

class BasicTextEmailTag extends CustomTagSupport {
    f_logUtil := JNull
    f_subject := JNull
    f_body := JNull

    initFields_BasicTextEmailTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicTextEmailTag_0() {
        this.jinit_CustomTagSupport_0()
        this.initFields_BasicTextEmailTag()
        return this
    }
    setSubject_1(l_value) {
        this.f_subject := l_value
    }
    setBody_1(l_value) {
        this.f_body := l_value
    }
    send_0() {
        try {
            l_propertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
            l_propertiesHashMap.put_2("Subject", this.f_subject)
            l_propertiesHashMap.put_2("Body", this.f_body)
            l_anyType := BasicTextEmailHelperFactory().jinit_BasicTextEmailHelperFactory_0().getInstance_2(l_propertiesHashMap, this.f_pageContext)
            l_method := JR.getClass(l_anyType).getMethod_2("send", JNull)
            l_method.invoke_2(l_anyType, JNull)
            return "Email Sent"
        } catch Any as jcaughtN70232e {
            jcaughtN70232 := JR.caught(jcaughtN70232e)
            if (JR.instanceOf(jcaughtN70232, "Exception")) {
                l_e := jcaughtN70232
            l_error := "Failed to Send Email."
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "send()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN70232
            }
        }
    }
    doStartTag_0() {
        try {
            this.f_pageContext.getOut_0().print_1(this.send_0())
            return JR.getStatic(BasicTextEmailTag, "f_SKIP_BODY")
        } catch Any as jcaughtN70769e {
            jcaughtN70769 := JR.caught(jcaughtN70769e)
            if (JR.instanceOf(jcaughtN70769, "Exception")) {
                l_e := jcaughtN70769
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(BasicTextEmailTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN70769
            }
        }
    }
}


