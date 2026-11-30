; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.crypt.jcehelper

class BasicCrypt extends JObject {
    static jinterfaces := " CryptInterface "
    f_byteUtil := JNull
    f_key := JNull

    initFields_BasicCrypt() {
        this.f_byteUtil := ByteUtil.getInstance_0()
    }
    jinit_BasicCrypt_1(l_keyAsString) {
        this.jinit_JObject_0()
        this.initFields_BasicCrypt()
        l_key := NullUtil.getInstance_0().f_NULL_BYTE_ARRAY
        try {
            l_key := TsUtil.getInstance_0().getByteArray_1(l_keyAsString)
        } catch Any as jcaughtN67037e {
            jcaughtN67037 := JR.caught(jcaughtN67037e)
            if (JR.instanceOf(jcaughtN67037, "Exception")) {
                l_e := jcaughtN67037
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, "AbCrypt(alg,key)", l_e)
            } else {
                throw jcaughtN67037
            }
        }
        this.f_key := l_key
        return this
    }
    encrypt_1(l_array) {
        try {
            return this.mutilate_1(l_array)
        } catch Any as jcaughtN67310e {
            jcaughtN67310 := JR.caught(jcaughtN67310e)
            if (JR.instanceOf(jcaughtN67310, "Exception")) {
                l_e := jcaughtN67310
            PreLogUtil.putOE_4("Encrypt Failed", this, "encrypt", l_e)
            return NullUtil.getInstance_0().f_NULL_BYTE_ARRAY
            } else {
                throw jcaughtN67310
            }
        }
    }
    decrypt_1(l_array) {
        try {
            return this.mutilate_1(l_array)
        } catch Any as jcaughtN67527e {
            jcaughtN67527 := JR.caught(jcaughtN67527e)
            if (JR.instanceOf(jcaughtN67527, "Exception")) {
                l_e := jcaughtN67527
            PreLogUtil.putOE_4("decrypt Failed", this, "decrypt", l_e)
            return NullUtil.getInstance_0().f_NULL_BYTE_ARRAY
            } else {
                throw jcaughtN67527
            }
        }
    }
    mutilate_1(l_array) {
        l_value := 0
        l_index := 0
        jforN67767 := true
        while ((jforN67767 ? (jforN67767 := false, true) : (l_index++, true)) && ((l_index < this.f_key.Length))) {
            l_value := this.f_key[l_index + 1]
            l_array := this.f_byteUtil.xor_2(l_array, l_value)
        }
        return l_array
    }
}


