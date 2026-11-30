; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.file.upload

class AbFileUploadFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbFileUploadFactory")
            return
        AbFileUploadFactory.f_instance := AbFileUploadFactory().jinit_AbFileUploadFactory_0()
    }

    initFields_AbFileUploadFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return AbFileUploadFactory.f_instance
    }
    jinit_AbFileUploadFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AbFileUploadFactory()
        return this
    }
    getFileItemStreamList_1(l_httpServletRequest) {
        try {
            l_fileUpload := AbFileUpload().jinit_AbFileUpload_1(AbFileItemFactory().jinit_AbFileItemFactory_0())
            l_iterator := l_fileUpload.getItemIterator_1(l_httpServletRequest)
            l_items := ArrayList().jinit_ArrayList_0()
            while (l_iterator.hasNext_0()) {
                l_fileItemStream := l_iterator.next_0()
                HttpFileUploadUtil.log_1(l_fileItemStream)
                l_fileItem := AbFileItem().jinit_AbFileItem_3(l_fileItemStream.getName_0(), l_fileItemStream.getFieldName_0(), FileItemUtil.getInstance_0().getBytes_1(l_fileItemStream))
                l_items.add_1(l_fileItem)
            }
            return l_items
        } catch Any as jcaughtN77747e {
            jcaughtN77747 := JR.caught(jcaughtN77747e)
            if (JR.instanceOf(jcaughtN77747, "Exception")) {
                l_e := jcaughtN77747
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "get()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN77747
            }
        }
    }
    getFileItemList_1(l_httpServletRequest) {
        try {
            l_abFileUpload := AbFileUpload().jinit_AbFileUpload_1(AbFileItemFactory().jinit_AbFileItemFactory_0())
            return l_abFileUpload.parseRequest_1(l_httpServletRequest)
        } catch Any as jcaughtN78432e {
            jcaughtN78432 := JR.caught(jcaughtN78432e)
            if (JR.instanceOf(jcaughtN78432, "Exception")) {
                l_e := jcaughtN78432
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "get()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN78432
            }
        }
    }
}


