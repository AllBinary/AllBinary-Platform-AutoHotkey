; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.crypt.jcehelper

class BaseSecretComposite extends JObject {
    static f_NULL_SECRET_COMPOSITE := JNull

    static __New() {
        if (this.Prototype.__Class != "BaseSecretComposite")
            return
        BaseSecretComposite.f_NULL_SECRET_COMPOSITE := BaseSecretComposite().jinit_BaseSecretComposite_0()
    }

    initFields_BaseSecretComposite() {
    }

    jinit_BaseSecretComposite_0() {
        this.jinit_JObject_0()
        this.initFields_BaseSecretComposite()
        return this
    }
    encrypt_1(l_array) {
        return NullUtil.getInstance_0().f_NULL_BYTE_ARRAY
    }
    decrypt_1(l_array) {
        return NullUtil.getInstance_0().f_NULL_BYTE_ARRAY
    }
}


