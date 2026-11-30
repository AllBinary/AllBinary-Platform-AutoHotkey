; Generated Code Do Not Modify
; package servlet.request

class RequestHandler extends HttpServlet {
    f_logUtil := JNull

    initFields_RequestHandler() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_RequestHandler_0() {
        this.jinit_HttpServlet_0()
        this.initFields_RequestHandler()
        return this
    }
    init_1(l_config) {
        super.init_1(l_config)
    }
    destroy_0() {
    }
    processRequest_2(l_request, l_response) {
        try {
            l_response.setContentType_1("text/html")
            l_out := l_response.getWriter_0()
            l_workflowInterface := RequestWorkFlowFactory.getInstance_4(l_request, l_response, this.getServletConfig_0(), this.getServletContext_0())
            if ((l_workflowInterface != JNull)) {
                l_out.print_1(l_workflowInterface.process_0())
            }
            l_out.flush_0()
            l_out.close_0()
        } catch Any as jcaughtN68425e {
            jcaughtN68425 := JR.caught(jcaughtN68425e)
            if (JR.instanceOf(jcaughtN68425, "LicensingException")) {
                l_e := jcaughtN68425
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SERVLETERROR)) {
                this.f_logUtil.put_4("Servlet LicensingException", this, "processRequest()", l_e)
            }
            l_response.sendRedirect_1(this.f_abcs.f_globals.f_URLGLOBALS.f_LICENSEERRORPAGE)
            } else if (JR.instanceOf(jcaughtN68425, "Exception")) {
                l_e := jcaughtN68425
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SERVLETERROR)) {
                this.f_logUtil.put_4("Servlet Exception", this, "processRequest()", l_e)
            }
            l_response.sendRedirect_1(this.f_abcs.f_globals.f_URLGLOBALS.f_ERRORPAGE)
            } else {
                throw jcaughtN68425
            }
        }
    }
    doGet_2(l_request, l_response) {
        this.processRequest_2(l_request, l_response)
    }
    doPost_2(l_request, l_response) {
        this.processRequest_2(l_request, l_response)
    }
    getServletInfo_0() {
        return "WorkFlow Request Handler"
    }
}


