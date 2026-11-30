; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.crypt.jcehelper

class SecretComposite extends BaseSecretComposite {
    f_byteUtil := JNull
    f_cipher := JNull
    f_secretKey := JNull
    f_key := JNull

    initFields_SecretComposite() {
        this.f_byteUtil := ByteUtil.getInstance_0()
    }
    jinit_SecretComposite_3(l_secretKey, l_cipher, l_key) {
        this.jinit_BaseSecretComposite_0()
        this.initFields_SecretComposite()
        this.f_secretKey := l_secretKey
        this.f_cipher := l_cipher
        this.f_key := l_key
        return this
    }
    encrypt_1(l_array) {
        l_array := this.mutilate_1(l_array)
        this.f_cipher.init_2(Cipher.f_ENCRYPT_MODE, this.f_secretKey)
        return this.f_cipher.doFinal_1(l_array)
    }
    decrypt_1(l_array) {
        this.f_cipher.init_2(Cipher.f_DECRYPT_MODE, this.f_secretKey)
        return this.mutilate_1(this.f_cipher.doFinal_1(l_array))
    }
    mutilate_1(l_array) {
        l_index := 0
        jforN66851 := true
        while ((jforN66851 ? (jforN66851 := false, true) : (l_index++, true)) && ((l_index < this.f_key.Length))) {
            l_value := this.f_key[l_index + 1]
            if (((l_value < 8) && (l_value > 0))) {
                l_array := this.f_byteUtil.xorByte_2(l_array, l_value)
            }
        }
        return l_array
    }
}


