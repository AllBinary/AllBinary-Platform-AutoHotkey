; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.file.upload

class AbFileItem extends JObject {
    static jinterfaces := " FileItem "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_name := JNull
    f_fieldName := JNull
    f_byteArray := JNull

    initFields_AbFileItem() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_AbFileItem_3(l_name, l_fieldName, l_byteArray) {
        this.jinit_JObject_0()
        this.initFields_AbFileItem()
        this.f_name := l_name
        this.f_fieldName := l_fieldName
        this.f_byteArray := l_byteArray
        return this
    }
    getInputStream_0() {
        throw JR.throwable(IOException().jinit_IOException_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    getContentType_0() {
        return JNull
    }
    getName_0() {
        return this.f_name
    }
    isInMemory_0() {
        return true
    }
    getSize_0() {
        return this.f_byteArray.Length
    }
    get_0() {
        return this.f_byteArray
    }
    getString_1(l_encoding) {
        return JString.newString_2(this.f_byteArray, l_encoding)
    }
    getString_0() {
        try {
            return FileItemUtil.getInstance_0().getString_1(this.f_byteArray)
        } catch Any as jcaughtN72070e {
            jcaughtN72070 := JR.caught(jcaughtN72070e)
            if (JR.instanceOf(jcaughtN72070, "Exception")) {
                l_e := jcaughtN72070
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getString", l_e)
            }
            return StringUtil.getInstance_0().f_EMPTY_STRING
            } else {
                throw jcaughtN72070
            }
        }
    }
    write_1_File(l_file) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    write_1_AbFile(l_file) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    delete_0() {
        ForcedLogUtil.log_2(this.f_commonStrings.f_NOT_IMPLEMENTED, "delete()")
    }
    getFieldName_0() {
        return this.f_fieldName
    }
    setFieldName_1(l_name) {
        this.f_fieldName := l_name
    }
    isFormField_0() {
        if (StringValidationUtil.getInstance_0().isEmpty_1(this.f_fieldName)) {
            return false
        } else {
            return true
        }
    }
    setFormField_1(l_state) {
    }
    getOutputStream_0() {
        throw JR.throwable(IOException().jinit_IOException_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    getHeaders_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    setHeaders_1(l_fih) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    write_1(a1) {
        if (JR.isA(a1, "JFile"))
            return this.write_1_File(a1)
        if (JR.isA(a1, "AbFile"))
            return this.write_1_AbFile(a1)
        return this.write_1_File(a1)
    }
}


