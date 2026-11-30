; Generated Code Do Not Modify
; package org.allbinary.servlet

class MagicalImageServlet extends HttpServlet {
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_MagicalImageServlet() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_MagicalImageServlet_0() {
        this.jinit_HttpServlet_0()
        this.initFields_MagicalImageServlet()
        return this
    }
    processRequest_2(l_request, l_response) {
        l_inputStream := JNull
        try {
            BlisketServletUtil.getInstance_0().init_1(l_request)
            l_requestURI := l_request.getRequestURI_0()
            l_file := AbFile.createAbFile_1((URLGLOBALS.getWebappPath_0() . l_requestURI))
            l_inputStream := CloudStreamUtil.getInstance_0().getFileAnyWhere_1(l_file)
            l_outputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_1(8000)
            l_byteArray := StreamUtil.getInstance_0().getByteArray_3(l_inputStream, l_outputStream, JR.newArray(16384, 0))
            l_response.setContentType_1("image/jpeg`;charset=utf-8")
            l_response.getOutputStream_0().write_1(l_byteArray)
        } catch Any as jcaughtN71283e {
            jcaughtN71283 := JR.caught(jcaughtN71283e)
            if (JR.instanceOf(jcaughtN71283, "Exception")) {
                l_e := jcaughtN71283
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "processRequest()", l_e)
            }
            } else {
                throw jcaughtN71283
            }
        } finally {
            StreamUtil.getInstance_0().close_1(l_response.getOutputStream_0())
            if ((!StreamUtil.getInstance_0().close_1(l_inputStream))) {
                l_response.sendError_1(HttpServletResponse.f_SC_NOT_FOUND)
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
        return "Serves Up Image From Local or Cloud"
    }
}


