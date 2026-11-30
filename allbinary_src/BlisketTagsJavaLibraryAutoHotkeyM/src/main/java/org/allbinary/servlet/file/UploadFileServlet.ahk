; Generated Code Do Not Modify
; package org.allbinary.servlet.file

class UploadFileServlet extends HttpServlet {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_requestHashMap := JNull
    f_fileName := JNull

    initFields_UploadFileServlet() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_UploadFileServlet_0() {
        this.jinit_HttpServlet_0()
        this.initFields_UploadFileServlet()
        return this
    }
    processRequest_2(l_request, l_response) {
        l_isError := false
        l_inputStream := JNull
        try {
            BlisketServletUtil.getInstance_0().init_1(l_request)
            this.f_requestHashMap := MultipartRequestParams().jinit_MultipartRequestParams_1(l_request).toHashMap_0()
            l_filePath := this.f_requestHashMap.get_1(FileUploadData.getInstance_0().f_UPLOAD_TO_FILE_PATH)
            if ((l_filePath == JNull)) {
                l_isError := true
                l_response.sendError_1(HttpServletResponse.f_SC_NOT_FOUND)
                return
            }
            l_hashMap := StdUtil.getInstance_0().createHashMap_0()
            l_authenticationHelper := AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(l_hashMap, l_request)
            if (l_authenticationHelper.isAuthenticated_0()) {
                if (AuthenticationHelperUtil.getInstance_0().isAuthorized_2(l_authenticationHelper, l_filePath)) {
                    this.saveFile_1(l_filePath)
                    l_response.setContentType_1("text/plain")
                    l_response.getOutputStream_0().write_1("OK!".getBytes_0())
                } else {
                    l_isError := true
                    l_response.sendError_2(HttpServletResponse.f_SC_UNAUTHORIZED, "You are not Authorized")
                }
            } else {
                l_isError := true
                l_response.sendError_2(HttpServletResponse.f_SC_UNAUTHORIZED, "Please Login")
            }
        } catch Any as jcaughtN73401e {
            jcaughtN73401 := JR.caught(jcaughtN73401e)
            if (JR.instanceOf(jcaughtN73401, "Exception")) {
                l_e := jcaughtN73401
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "processRequest()", l_e)
            }
            l_isError := true
            l_response.sendError_1(HttpServletResponse.f_SC_NOT_FOUND)
            } else {
                throw jcaughtN73401
            }
        } finally {
            if ((!l_isError)) {
                StreamUtil.getInstance_0().close_1(l_response.getOutputStream_0())
            }
            if ((!StreamUtil.getInstance_0().close_1(l_inputStream))) {
            }
        }
    }
    saveFile_1(l_filePath) {
        l_fileOutputStream := JNull
        try {
            l_fileItem := this.f_requestHashMap.get_1(FileUploadData.getInstance_0().f_FILE_DATA)
            if (((l_fileItem != JNull) && (l_fileItem.getSize_0() > 1))) {
                this.f_fileName := HttpRequestUtil.getInstance_0().generateFileName_1(l_fileItem.getName_0())
                if ((l_filePath.endsWith_1("/") || l_filePath.endsWith_1("\"))) {
                    l_filePath := (l_filePath . this.f_fileName)
                }
                l_file := AbFile.createAbFile_1((URLGLOBALS.getWebappPath_0() . l_filePath))
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("Uploaded File: ")
                    l_stringBuffer.append_1(this.f_fileName)
                    l_stringBuffer.append_1(" New File: ")
                    l_stringBuffer.append_1(l_file.getPath_0())
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "saveFile()")
                }
                HttpFileUploadUtil.log_1(l_fileItem)
                l_byteArray := l_fileItem.get_0()
                if (l_file.isFile_0()) {
                    l_file.delete_0()
                    l_file.createNewFile_0()
                }
                l_fileOutputStream := AbFileOutputStream.createFromAbFile_1(l_file)
                l_fileOutputStream.write_1(l_byteArray)
            }
        } finally {
            if ((l_fileOutputStream != JNull)) {
                l_fileOutputStream.close_0()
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
        return "Upload Cloud Files"
    }
}


