; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.request

class AbResponseHandler extends JObject {
    f_logUtil := JNull

    initFields_AbResponseHandler() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AbResponseHandler_0() {
        this.jinit_JObject_0()
        this.initFields_AbResponseHandler()
        return this
    }
    static sendJspTagRedirect_2(l_pageContext, l_e) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                l_logUtil.put_4("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", l_e)
            }
            AbResponseHandler.sendRedirect_2(l_pageContext, FREEBLISKET_PATH_GLOBALS.getInstance_0().f_ERRORPAGE)
        } catch Any as jcaughtN68176e {
            jcaughtN68176 := JR.caught(jcaughtN68176e)
            if (JR.instanceOf(jcaughtN68176, "Exception")) {
                l_e2 := jcaughtN68176
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LICENSINGERROR)) {
                l_logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", l_e)
            }
            throw JR.throwable(JspTagException().jinit_JspTagException_0())
            } else {
                throw jcaughtN68176
            }
        }
    }
    static sendServletRedirect_2(l_pageContext, l_e) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                l_logUtil.put_4("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", l_e)
            }
            AbResponseHandler.sendRedirect_2(l_pageContext, FREEBLISKET_PATH_GLOBALS.getInstance_0().f_ERRORPAGE)
        } catch Any as jcaughtN68641e {
            jcaughtN68641 := JR.caught(jcaughtN68641e)
            if (JR.instanceOf(jcaughtN68641, "Exception")) {
                l_e2 := jcaughtN68641
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LICENSINGERROR)) {
                l_logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", l_e)
            }
            throw JR.throwable(ServletException().jinit_ServletException_0())
            } else {
                throw jcaughtN68641
            }
        }
    }
    static sendJspTagLicensingRedirect_2(l_pageContext, l_e) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                l_logUtil.put_4("Licensing Exception", "AbResponseHandler", "sendJspTagLicensingRedirect()", l_e)
            }
            AbResponseHandler.sendRedirect_2(l_pageContext, FREEBLISKET_PATH_GLOBALS.getInstance_0().f_LICENSEERRORPAGE)
        } catch Any as jcaughtN69106e {
            jcaughtN69106 := JR.caught(jcaughtN69106e)
            if (JR.instanceOf(jcaughtN69106, "Exception")) {
                l_e2 := jcaughtN69106
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LICENSINGERROR)) {
                l_logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendJspTagLicensingRedirect", l_e)
            }
            throw JR.throwable(JspTagException().jinit_JspTagException_0())
            } else {
                throw jcaughtN69106
            }
        }
    }
    static sendServletLicensingRedirect_2(l_pageContext, l_e) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                l_logUtil.put_4("Licensing Exception", "AbResponseHandler", "sendServletLicensingRedirect()", l_e)
            }
            AbResponseHandler.sendRedirect_2(l_pageContext, FREEBLISKET_PATH_GLOBALS.getInstance_0().f_LICENSEERRORPAGE)
        } catch Any as jcaughtN69571e {
            jcaughtN69571 := JR.caught(jcaughtN69571e)
            if (JR.instanceOf(jcaughtN69571, "Exception")) {
                l_e2 := jcaughtN69571
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_LICENSINGERROR)) {
                l_logUtil.put_4("Exception in Redirect Handling", "AbResponseHandler", "sendServletLicensingRedirect", l_e)
            }
            throw JR.throwable(ServletException().jinit_ServletException_0())
            } else {
                throw jcaughtN69571
            }
        }
    }
    static sendRedirect_2(l_pageContext, l_page) {
        l_request := l_pageContext.getRequest_0()
        l_response := l_pageContext.getResponse_0()
        l_requestDispatcher := l_request.getRequestDispatcher_1(l_page)
        if (l_response.isCommitted_0()) {
            l_response.sendRedirect_1(l_page)
        } else {
            try {
                l_requestDispatcher.forward_2(l_request, l_response)
            } catch Any as jcaughtN70195e {
                jcaughtN70195 := JR.caught(jcaughtN70195e)
                if (JR.instanceOf(jcaughtN70195, "Exception")) {
                    l_e := jcaughtN70195
                l_pageContext.getOut_0().print_1(("Error: " . l_page))
                } else {
                    throw jcaughtN70195
                }
            }
        }
    }
}


