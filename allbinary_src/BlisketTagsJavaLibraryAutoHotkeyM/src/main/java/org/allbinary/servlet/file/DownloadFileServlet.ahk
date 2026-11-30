; Generated Code Do Not Modify
; package org.allbinary.servlet.file

class DownloadFileServlet extends HttpServlet {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_DOWNLOAD := JNull
    f_DEFAULT_BUFFER_SIZE := 0

    initFields_DownloadFileServlet() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_DOWNLOAD := "download"
        this.f_DEFAULT_BUFFER_SIZE := 16384
    }

    jinit_DownloadFileServlet_0() {
        this.jinit_HttpServlet_0()
        this.initFields_DownloadFileServlet()
        return this
    }
    processRequest_2(l_request, l_response) {
        l_inputStream := JNull
        try {
            BlisketServletUtil.getInstance_0().init_1(l_request)
            l_requestPath := l_request.getRequestURI_0()
            if ((l_requestPath == JNull)) {
                l_response.sendError_1(HttpServletResponse.f_SC_NOT_FOUND)
                return
            }
            l_beginIndex := l_requestPath.indexOf_1(this.f_DOWNLOAD)
            l_filePath := StringUtil.getInstance_0().f_EMPTY_STRING
            if ((l_beginIndex >= 0)) {
                l_filePath := l_requestPath.substring_1(JR.i32(l_beginIndex + this.f_DOWNLOAD.length_0()))
            } else {
                l_response.sendError_1(HttpServletResponse.f_SC_NOT_FOUND)
            }
            l_file := AbFile.createAbFile_1((URLGLOBALS.getWebappPath_0() . l_filePath))
            if ((!l_file.exists_0())) {
                l_response.sendError_1(HttpServletResponse.f_SC_NOT_FOUND)
                return
            }
            l_hashMap := StdUtil.getInstance_0().createHashMap_0()
            l_authenticationHelper := AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(l_hashMap, l_request)
            if (l_authenticationHelper.isAuthenticated_0()) {
                if (AuthenticationHelperUtil.getInstance_0().isAuthorized_2(l_authenticationHelper, l_filePath)) {
                    l_inputStream := CloudStreamUtil.getInstance_0().getFile_1(l_file)
                    l_contentType := this.getServletContext_0().getMimeType_1(l_file.getName_0())
                    if ((l_contentType == JNull)) {
                        l_contentType := "application/octet-stream"
                    }
                    l_response.reset_0()
                    l_response.setBufferSize_1(this.f_DEFAULT_BUFFER_SIZE)
                    l_response.setContentType_1(l_contentType)
                    l_response.setHeader_2("Content-Length", JString.valueOf_1(l_file.length_0()))
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("attachment`; filename=`"")
                    l_stringBuffer.append_1(l_file.getName_0())
                    l_stringBuffer.append_1(CommonSeps.getInstance_0().f_QUOTE)
                    l_response.setHeader_2("Content-Disposition", l_stringBuffer.toString_0())
                    StreamUtil.getInstance_0().get_3(l_inputStream, l_response.getOutputStream_0(), JR.newArray(16348, 0))
                } else {
                    l_response.sendError_2(HttpServletResponse.f_SC_UNAUTHORIZED, "You are not Authorized")
                }
            } else {
                l_response.sendError_2(HttpServletResponse.f_SC_UNAUTHORIZED, "Please Login")
            }
        } catch Any as jcaughtN72805e {
            jcaughtN72805 := JR.caught(jcaughtN72805e)
            if (JR.instanceOf(jcaughtN72805, "Exception")) {
                l_e := jcaughtN72805
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "processRequest()", l_e)
            }
            l_response.sendError_1(HttpServletResponse.f_SC_NOT_FOUND)
            } else {
                throw jcaughtN72805
            }
        } finally {
            StreamUtil.getInstance_0().close_1(l_response.getOutputStream_0())
            if ((!StreamUtil.getInstance_0().close_1(l_inputStream))) {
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
        return "Serves Up Cloud Files"
    }
}


