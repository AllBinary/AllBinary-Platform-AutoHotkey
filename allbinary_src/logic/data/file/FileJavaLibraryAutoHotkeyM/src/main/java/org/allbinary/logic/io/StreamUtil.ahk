; Generated Code Do Not Modify
; package org.allbinary.logic.io

class StreamUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StreamUtil")
            return
        StreamUtil.f_instance := StreamUtil().jinit_StreamUtil_0()
    }

    initFields_StreamUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return StreamUtil.f_instance
    }
    jinit_StreamUtil_0() {
        this.jinit_JObject_0()
        this.initFields_StreamUtil()
        return this
    }
    get_3(l_inputStream, l_outputStream, l_buffer) {
        l_len := 0
        while (true) {
            l_len := l_inputStream.read_3(l_buffer, 0, l_buffer.Length)
            if ((l_len != JR.i32(-(1)))) {
            } else {
                break
            }
            l_outputStream.write_3(l_buffer, 0, l_len)
        }
        return l_outputStream
    }
    getByteArray_3(l_inputStream, l_outputStream2, l_byteArray) {
        l_outputStream := l_outputStream2
        try {
            this.get_3(l_inputStream, l_outputStream, l_byteArray)
            return l_outputStream.toByteArray_0()
        } catch Any as jcaughtN69240e {
            jcaughtN69240 := JR.caught(jcaughtN69240e)
            if (JR.instanceOf(jcaughtN69240, "Exception")) {
                l_e := jcaughtN69240
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69240
            }
        } finally {
            this.close_1(l_outputStream)
        }
    }
    close_1(l_closeable) {
        try {
            if ((l_closeable != JNull)) {
                l_closeable.close_0()
            }
            return true
        } catch Any as jcaughtN69512e {
            jcaughtN69512 := JR.caught(jcaughtN69512e)
            if (JR.instanceOf(jcaughtN69512, "Exception")) {
                l_e := jcaughtN69512
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CLOSE, l_e)
            return false
            } else {
                throw jcaughtN69512
            }
        }
    }
}


