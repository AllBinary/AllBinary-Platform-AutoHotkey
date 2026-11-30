; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class SimpleFileUtil extends JObject {
    f_logUtil := JNull
    f_NULL_WRITER := JNull
    f_NULL_READER := JNull
    f_commonStrings := JNull
    f_nullUtil := JNull
    f_streamUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SimpleFileUtil")
            return
        SimpleFileUtil.f_instance := SimpleFileUtil().jinit_SimpleFileUtil_0()
    }

    initFields_SimpleFileUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_NULL_WRITER := SimpleFileUtil.nullWriter_0()
        this.f_NULL_READER := SimpleFileUtil.nullReader_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_nullUtil := NullUtil.getInstance_0()
        this.f_streamUtil := StreamUtil.getInstance_0()
    }

    jinit_SimpleFileUtil_0() {
        this.jinit_JObject_0()
        this.initFields_SimpleFileUtil()
        return this
    }
    static getInstance_0() {
        return SimpleFileUtil.f_instance
    }
    static nullOutputStream_0() {
        return NullOutputStream.f_NULL_OUTPUT_STREAM
    }
    static nullWriter_0() {
        return NullWriter.f_NULL_WRITER
    }
    static nullReader_0() {
        return NullReader.f_NULL_READER
    }
    loadFileAsList_3(l_inputStream, l_max, l_byteArray1) {
        return this.loadFileAsListReturnLine_4(l_inputStream, l_max, l_byteArray1, 0)
    }
    loadFileAsListReturnLine_4(l_inputStream, l_max, l_byteArray1, l_includeReturnLine) {
        l_stringList := BasicArrayListD().jinit_BasicArrayListD_0()
        if ((l_inputStream == JNull)) {
            return l_stringList
        }
        l_byteArray := this.f_nullUtil.f_NULL_BYTE_ARRAY
        try {
            l_outputStream2 := ByteArrayOutputStream().jinit_ByteArrayOutputStream_1(l_max)
            l_byteArray := this.f_streamUtil.getByteArray_3(l_inputStream, l_outputStream2, l_byteArray1)
            this.f_streamUtil.close_1(l_inputStream)
        } catch Any as jcaughtN70677e {
            jcaughtN70677 := JR.caught(jcaughtN70677e)
            if (JR.instanceOf(jcaughtN70677, "Exception")) {
                l_e := jcaughtN70677
            this.f_streamUtil.close_1(l_inputStream)
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_ADD, l_e)
            } else {
                throw jcaughtN70677
            }
        }
        if ((l_byteArray == JNull)) {
            return l_stringList
        }
        l_size := l_byteArray.Length
        l_index := 0
        l_startIndex := 0
        l_returnLine := 0
        while ((l_index < l_size)) {
            l_startIndex := l_index
            while (((l_index < JR.i32(l_size - 1)) && (l_byteArray[l_index + 1] != JR.i8(10)))) {
                l_index++
            }
            if ((l_includeReturnLine == 0)) {
                if (((l_index > 0) && (l_byteArray[JR.i32(l_index - 1) + 1] == JR.i8(13)))) {
                    l_returnLine := 1
                } else {
                    l_returnLine := 0
                }
            }
            l_s := JString.newString_3(l_byteArray, l_startIndex, (JR.i32(JR.i32(JR.i32(l_index + l_includeReturnLine) - l_returnLine) - l_startIndex)))
            l_stringList.add_1(l_s)
            l_index++
        }
        return l_stringList
    }
    createStringFromArrayOfStrings_1(l_stringArray) {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_size := l_stringArray.Length
        l_index := 0
        jforN71868 := true
        while ((jforN71868 ? (jforN71868 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_stringMaker.append_1(l_stringArray[l_index + 1])
        }
        return l_stringMaker.toString_0()
    }
}


