; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.file.upload

class HttpFileUploadUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HttpFileUploadUtil")
            return
        HttpFileUploadUtil.f_instance := HttpFileUploadUtil().jinit_HttpFileUploadUtil_0()
    }

    initFields_HttpFileUploadUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return HttpFileUploadUtil.f_instance
    }
    jinit_HttpFileUploadUtil_0() {
        this.jinit_JObject_0()
        this.initFields_HttpFileUploadUtil()
        return this
    }
    isValid_1(l_anyType) {
        if (((l_anyType != JNull) && (!(JR.instanceOf(l_anyType, "JString"))))) {
            if (JR.instanceOf(l_anyType, "FileItem")) {
                return true
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(("Object Not Instance Of FileItem but is: " . ClassUtil.viewAll_2(l_anyType, CommonSeps.getInstance_0().f_NEW_LINE))))
            }
        }
        return false
    }
    static log_1_FileItemStream(l_fileItem) {
        l_logUtil := LogUtil.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringBuffer.append_1("FileItem Log:")
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1("Content Type:")
        l_stringBuffer.append_1(l_fileItem.getContentType_0())
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1("Field Name:")
        l_stringBuffer.append_1(l_fileItem.getFieldName_0())
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1("Name:")
        l_stringBuffer.append_1(l_fileItem.getName_0())
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1("Size:")
        l_stringBuffer.append_1(" Not Calculated Yet")
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTP)) {
            l_logUtil.putF_3(l_stringBuffer.toString_0(), HttpFileUploadUtil.getInstance_0(), "log()")
        }
    }
    static log_1_FileItem(l_fileItem) {
        l_logUtil := LogUtil.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringBuffer.append_1("FileItem Log:")
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1("Content Type:")
        l_stringBuffer.append_1(l_fileItem.getContentType_0())
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1("Field Name:")
        l_stringBuffer.append_1(l_fileItem.getFieldName_0())
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1("Name:")
        l_stringBuffer.append_1(l_fileItem.getName_0())
        l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        l_stringBuffer.append_1("Size:")
        l_stringBuffer.appendlong_1(JR.d2l(l_fileItem.getSize_0()))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            l_logUtil.putF_3(l_stringBuffer.toString_0(), HttpFileUploadUtil.getInstance_0(), "log()")
        }
    }
    static log_1(a1) {
        if (JR.isA(a1, "FileItemStream"))
            return this.log_1_FileItemStream(a1)
        if (JR.isA(a1, "FileItem"))
            return this.log_1_FileItem(a1)
        return this.log_1_FileItemStream(a1)
    }
}


