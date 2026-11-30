; Generated Code Do Not Modify
; package org.allbinary.logic.system.security

class AbCryptUtil extends JObject {
    f_streamUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbCryptUtil")
            return
        AbCryptUtil.f_instance := AbCryptUtil().jinit_AbCryptUtil_0()
    }

    initFields_AbCryptUtil() {
        this.f_streamUtil := StreamUtil.getInstance_0()
    }
    static getInstance_0() {
        return AbCryptUtil.f_instance
    }
    jinit_AbCryptUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AbCryptUtil()
        return this
    }
    decrypt_2(l_inputStream, l_key) {
        l_outputStream := JNull
        try {
            l_outputStream := this.f_streamUtil.get_3(l_inputStream, ByteArrayOutputStream().jinit_ByteArrayOutputStream_0(), JR.newArray(16384, 0))
            l_abCrypt := AbCrypt().jinit_AbCrypt_1(KeySpecFactory.getInstance_0().f_DESEDE)
            l_abCrypt.init_1(l_key)
            return l_abCrypt.decrypt_1(l_outputStream.toByteArray_0())
        } finally {
            this.f_streamUtil.close_1(l_outputStream)
            this.f_streamUtil.close_1(l_inputStream)
        }
    }
}


