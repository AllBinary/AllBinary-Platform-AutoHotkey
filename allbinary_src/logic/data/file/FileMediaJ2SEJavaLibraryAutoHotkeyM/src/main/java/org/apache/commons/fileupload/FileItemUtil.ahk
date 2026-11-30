; Generated Code Do Not Modify
; package org.apache.commons.fileupload

class FileItemUtil extends JObject {
    f_logUtil := JNull
    f_DEFAULT_CHARSET := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FileItemUtil")
            return
        FileItemUtil.f_instance := FileItemUtil().jinit_FileItemUtil_0()
    }

    initFields_FileItemUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_DEFAULT_CHARSET := "ISO-8859-1"
    }

    jinit_FileItemUtil_0() {
        this.jinit_JObject_0()
        this.initFields_FileItemUtil()
        return this
    }
    static getInstance_0() {
        return FileItemUtil.f_instance
    }
    getString_1_byteA(l_byteArray) {
        return JString.newString_2(l_byteArray, this.f_DEFAULT_CHARSET)
    }
    getString_1_FileItemStream(l_fileItem) {
        return JString.newString_2(this.getBytes_1(l_fileItem), this.f_DEFAULT_CHARSET)
    }
    getBytes_1(l_fileItem) {
        l_streamUtil := StreamUtil.getInstance_0()
        l_inputStream := JNull
        l_outputStream := JNull
        try {
            l_inputStream := l_fileItem.openStream_0()
            l_outputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
            if (l_fileItem.isFormField_0()) {
                this.f_logUtil.putF_3(("FileItemStream FieldName: " . JR.str(l_fileItem.getFieldName_0())), this, "write()")
            } else {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Uploaded File FieldName: ")
                l_stringBuffer.append_1(l_fileItem.getFieldName_0())
                l_stringBuffer.append_1(" name = ")
                l_stringBuffer.append_1(l_fileItem.getName_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "write()")
            }
            l_outputStream := l_streamUtil.get_3(l_inputStream, l_outputStream, JR.newArray(16384, 0))
            return l_outputStream.toByteArray_0()
        } finally {
            l_streamUtil.close_1(l_outputStream)
            l_streamUtil.close_1(l_inputStream)
        }
    }
    write_2(l_fileItem, l_file) {
        l_fileItem.write_1(AbFileNativeUtil.get_1(l_file))
    }
    getString_1(a1) {
        if (JR.isArr(a1))
            return this.getString_1_byteA(a1)
        if (JR.isA(a1, "FileItemStream"))
            return this.getString_1_FileItemStream(a1)
        return this.getString_1_byteA(a1)
    }
}


