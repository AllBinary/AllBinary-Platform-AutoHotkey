; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.request

class MultipartRequestParams extends RequestParams {
    f_logUtil := JNull
    f_special := false

    initFields_MultipartRequestParams() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_special := false
    }
    jinit_MultipartRequestParams_1_HttpServletRequest(l_request) {
        this.jinit_RequestParams_0()
        this.initFields_MultipartRequestParams()
        this.processMultipartRequest_1(l_request)
        return this
    }
    jinit_MultipartRequestParams_1_PageContext(l_pageContext) {
        this.jinit_RequestParams_0()
        this.initFields_MultipartRequestParams()
        this.processMultipartRequest_1(l_pageContext.getRequest_0())
        return this
    }
    setSpecial_0() {
        this.f_special := true
    }
    processMultipartRequest_1(l_request) {
        try {
            l_specialRequest := StdUtil.getInstance_0().createHashMap_0()
            l_multipartRequestList := AbFileUploadFactory.getInstance_0().getFileItemStreamList_1(l_request)
            if ((l_multipartRequestList != JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    this.f_logUtil.putF_3(("FileItem List Size: " . JR.str(l_multipartRequestList.size_0())), this, "processMultipartRequest()")
                }
                l_fileItemArray := l_multipartRequestList.toArray_0()
                l_size := l_fileItemArray.Length
                l_index := 0
                jforN79142 := true
                while ((jforN79142 ? (jforN79142 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_fileItem := l_fileItemArray[l_index + 1]
                    l_name := l_fileItem.getName_0()
                    if (StringValidationUtil.getInstance_0().isEmpty_1(l_name)) {
                        l_specialRequest.put_2(l_fileItem.getFieldName_0(), l_fileItem.getString_0())
                    } else {
                        l_specialRequest.put_2(l_fileItem.getFieldName_0(), l_fileItem)
                    }
                }
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                    this.f_logUtil.putF_3(("Special Request Data: " . l_specialRequest.toString_0()), this, "processMultipartRequest()")
                }
                this.setSpecial_0()
                this.setMap_1(l_specialRequest)
            }
        } catch Any as jcaughtN78776e {
            jcaughtN78776 := JR.caught(jcaughtN78776e)
            if (JR.instanceOf(jcaughtN78776, "InvalidContentTypeException")) {
                l_e := jcaughtN78776
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
                this.f_logUtil.putF_3("Using Normal RequestParams", this, "processMultipartRequest()")
            }
            super.setMap_1(l_request.getParameterMap_0())
            } else if (JR.instanceOf(jcaughtN78776, "Exception")) {
                l_e := jcaughtN78776
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUESTERROR)) {
                this.f_logUtil.putF_3("Should Not Occur", this, "processMultipartRequest()")
            }
            super.setMap_1(l_request.getParameterMap_0())
            } else {
                throw jcaughtN78776
            }
        }
    }
    toHashMap_0() {
        if (this.f_special) {
            return this.getMap_0()
        } else {
            return super.toHashMap_0()
        }
    }
    jinit_MultipartRequestParams_1(a1) {
        if (JR.isA(a1, "HttpServletRequest"))
            return this.jinit_MultipartRequestParams_1_HttpServletRequest(a1)
        if (JR.isA(a1, "PageContext"))
            return this.jinit_MultipartRequestParams_1_PageContext(a1)
        return this.jinit_MultipartRequestParams_1_HttpServletRequest(a1)
    }
}


