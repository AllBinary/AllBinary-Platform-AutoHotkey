; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.crypt.jcehelper

class AbBasicCrypt extends JObject {
    static jinterfaces := " CryptInterface "
    f_cipher := JNull
    f_secretKey := JNull
    f_algorithm := JNull
    f_key := JNull

    initFields_AbBasicCrypt() {
    }
    jinit_AbBasicCrypt_2(l_algorithm, l_key) {
        this.jinit_JObject_0()
        this.initFields_AbBasicCrypt()
        try {
            this.f_algorithm := l_algorithm
            this.f_key := l_key.getBytes_0()
            this.init_0()
        } catch Any as jcaughtN66772e {
            jcaughtN66772 := JR.caught(jcaughtN66772e)
            if (JR.instanceOf(jcaughtN66772, "Exception")) {
                l_e := jcaughtN66772
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, "AbCrypt(alg,key)", l_e)
            } else {
                throw jcaughtN66772
            }
        }
        return this
    }
    init_0() {
        try {
            l_sunJce := SunJCE().jinit_SunJCE_0()
            Security.addProvider_1(l_sunJce)
            l_keySpec := KeySpecFactory.getInstance_0().getInstance_2(this.f_algorithm, this.f_key)
            l_keyFactory := SecretKeyFactory.getInstance_1(this.f_algorithm)
            this.f_secretKey := l_keyFactory.generateSecret_1(l_keySpec)
            this.f_cipher := Cipher.getInstance_1(this.f_algorithm)
        } catch Any as jcaughtN67061e {
            jcaughtN67061 := JR.caught(jcaughtN67061e)
            if (JR.instanceOf(jcaughtN67061, "Exception")) {
                l_e := jcaughtN67061
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4("init Failed", this, l_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN67061
            }
        }
    }
    encrypt_1(l_array) {
        try {
            this.f_cipher.init_2(Cipher.f_ENCRYPT_MODE, this.f_secretKey)
            l_ivArray := this.f_secretKey.getEncoded_0()
            l_encrypted := this.f_cipher.doFinal_1(l_array)
            l_result := JR.newArray(JR.i32(l_ivArray.Length + l_encrypted.Length), 0)
            PreLogUtil.put_3(("ivArray Length: " . JR.str(l_ivArray.Length)), this, "encrypt")
            l_index := 0
            jforN67839 := true
            while ((jforN67839 ? (jforN67839 := false, true) : (l_index++, true)) && ((l_index < l_ivArray.Length))) {
                l_result[l_index + 1] := l_ivArray[l_index + 1]
            }
            l_index := 0
            jforN67974 := true
            while ((jforN67974 ? (jforN67974 := false, true) : (l_index++, true)) && ((l_index < l_encrypted.Length))) {
                l_result[JR.i32(l_index + l_ivArray.Length) + 1] := l_encrypted[l_index + 1]
            }
            return l_result
        } catch Any as jcaughtN67537e {
            jcaughtN67537 := JR.caught(jcaughtN67537e)
            if (JR.instanceOf(jcaughtN67537, "Exception")) {
                l_e := jcaughtN67537
            PreLogUtil.putOE_4("Encrypt Failed", this, "encrypt", l_e)
            return JNull
            } else {
                throw jcaughtN67537
            }
        }
    }
    decrypt_1(l_array) {
        try {
            this.f_cipher.init_2(Cipher.f_DECRYPT_MODE, this.f_secretKey)
            l_ivArray := JR.newArray(8, 0)
            l_index := 0
            jforN68387 := true
            while ((jforN68387 ? (jforN68387 := false, true) : (l_index++, true)) && ((l_index < 8))) {
                l_ivArray[l_index + 1] := l_array[l_index + 1]
            }
            PreLogUtil.put_3(("ivArray Length: " . JR.str(l_ivArray.Length)), this, "encrypt")
            l_result := JR.newArray(JR.i32(l_array.Length - l_ivArray.Length), 0)
            l_index := l_ivArray.Length
            jforN68649 := true
            while ((jforN68649 ? (jforN68649 := false, true) : (l_index++, true)) && ((l_index < l_array.Length))) {
                l_result[JR.i32(l_index - l_ivArray.Length) + 1] := l_array[l_index + 1]
            }
            l_decrypted := this.f_cipher.doFinal_1(l_result)
            return l_result
        } catch Any as jcaughtN68282e {
            jcaughtN68282 := JR.caught(jcaughtN68282e)
            if (JR.instanceOf(jcaughtN68282, "Exception")) {
                l_e := jcaughtN68282
            PreLogUtil.putOE_4("decrypt Failed", this, "decrypt", l_e)
            return JNull
            } else {
                throw jcaughtN68282
            }
        }
    }
}


