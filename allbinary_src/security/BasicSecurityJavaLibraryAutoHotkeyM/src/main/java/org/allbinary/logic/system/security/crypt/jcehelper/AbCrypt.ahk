; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.crypt.jcehelper

class AbCrypt extends JObject {
    static jinterfaces := " CryptInterface "
    f_tsUtil := JNull
    f_secretComposite := JNull
    f_algorithm := JNull

    initFields_AbCrypt() {
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_secretComposite := BaseSecretComposite.f_NULL_SECRET_COMPOSITE
    }
    jinit_AbCrypt_1(l_algorithm) {
        this.jinit_JObject_0()
        this.initFields_AbCrypt()
        this.f_algorithm := l_algorithm
        return this
    }
    init_1(l_keyAsString) {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            try {
                Security.addProvider_1(BouncyCastleProvider().jinit_BouncyCastleProvider_0())
            } catch Any as jcaughtN67525e {
                jcaughtN67525 := JR.caught(jcaughtN67525e)
                if (JR.instanceOf(jcaughtN67525, "Exception")) {
                    l_e := jcaughtN67525
                PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_INIT, l_e)
                } else {
                    throw jcaughtN67525
                }
            }
            l_key := this.f_tsUtil.getByteArray_1(l_keyAsString)
            l_keySpec := KeySpecFactory.getInstance_0().getInstance_2(this.f_algorithm, l_key)
            l_keyFactory := SecretKeyFactory.getInstance_1(this.f_algorithm)
            l_secretKey := l_keyFactory.generateSecret_1(l_keySpec)
            l_cipher := Cipher.getInstance_1(this.f_algorithm)
            this.f_secretComposite := SecretComposite().jinit_SecretComposite_3(l_secretKey, l_cipher, l_key)
        } catch Any as jcaughtN67517e {
            jcaughtN67517 := JR.caught(jcaughtN67517e)
            if (JR.instanceOf(jcaughtN67517, "Exception")) {
                l_e := jcaughtN67517
            PreLogUtil.putOE_4("init Failed", this, l_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN67517
            }
        }
    }
    encrypt_1(l_array) {
        try {
            return this.f_secretComposite.encrypt_1(l_array)
        } catch Any as jcaughtN68210e {
            jcaughtN68210 := JR.caught(jcaughtN68210e)
            if (JR.instanceOf(jcaughtN68210, "Exception")) {
                l_e := jcaughtN68210
            PreLogUtil.putOE_4("Encrypt Failed", this, "encrypt", l_e)
            return NullUtil.getInstance_0().f_NULL_BYTE_ARRAY
            } else {
                throw jcaughtN68210
            }
        }
    }
    decrypt_1(l_array) {
        try {
            return this.f_secretComposite.decrypt_1(l_array)
        } catch Any as jcaughtN68435e {
            jcaughtN68435 := JR.caught(jcaughtN68435e)
            if (JR.instanceOf(jcaughtN68435, "Exception")) {
                l_e := jcaughtN68435
            PreLogUtil.putOE_4("decrypt Failed", this, "decrypt", l_e)
            return NullUtil.getInstance_0().f_NULL_BYTE_ARRAY
            } else {
                throw jcaughtN68435
            }
        }
    }
}


