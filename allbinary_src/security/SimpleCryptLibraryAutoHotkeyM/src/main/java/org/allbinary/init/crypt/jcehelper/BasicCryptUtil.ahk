; Generated Code Do Not Modify
; package org.allbinary.init.crypt.jcehelper

class BasicCryptUtil extends JObject {
    f_logUtil := JNull
    f_tsUtil := JNull
    f_XML_START := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicCryptUtil")
            return
        BasicCryptUtil.f_instance := BasicCryptUtil().jinit_BasicCryptUtil_0()
    }

    initFields_BasicCryptUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_XML_START := "<?xml"
    }

    jinit_BasicCryptUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BasicCryptUtil()
        return this
    }
    static getInstance_0() {
        return BasicCryptUtil.f_instance
    }
    getDecryptedInputStream_2(l_inputStream, l_cryptInterface) {
        l_buffer := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
        l_ch := 0
        while (true) {
            l_ch := l_inputStream.read_0()
            if ((l_ch == JR.i32(-(1)))) {
                break
            }
            l_buffer.write_1(l_ch)
        }
        l_decrypted := l_cryptInterface.decrypt_1(l_buffer.toByteArray_0())
        l_decryptedString := JString.newString_1(l_decrypted)
        l_index := l_decryptedString.indexOf_1(this.f_XML_START)
        if ((l_index > 0)) {
            l_decryptedString := l_decryptedString.substring_1(l_index)
        }
        return ByteArrayInputStream().jinit_ByteArrayInputStream_1(this.f_tsUtil.getByteArray_1(l_decryptedString))
    }
}


