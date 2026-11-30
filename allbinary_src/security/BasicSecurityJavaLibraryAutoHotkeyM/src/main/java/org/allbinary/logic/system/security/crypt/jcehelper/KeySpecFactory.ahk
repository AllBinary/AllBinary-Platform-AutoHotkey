; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.crypt.jcehelper

class KeySpecFactory extends JObject {
    f_DES := JNull
    f_DESEDE := JNull
    f_BLOWFISH := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "KeySpecFactory")
            return
        KeySpecFactory.f_instance := KeySpecFactory().jinit_KeySpecFactory_0()
    }

    initFields_KeySpecFactory() {
        this.f_DES := "DES"
        this.f_DESEDE := "DESede"
        this.f_BLOWFISH := "Blowfish"
    }
    static getInstance_0() {
        return KeySpecFactory.f_instance
    }
    jinit_KeySpecFactory_0() {
        this.jinit_JObject_0()
        this.initFields_KeySpecFactory()
        return this
    }
    getInstance_2(l_algorithm, l_keyData) {
        try {
            l_tsUtil := TsUtil.getInstance_0()
            if ((l_tsUtil.compareTo_2(l_algorithm, this.f_DES) == 0)) {
                return DESKeySpec().jinit_DESKeySpec_1(l_keyData)
            } else if ((l_tsUtil.compareTo_2(l_algorithm, this.f_DESEDE) == 0)) {
                return DESedeKeySpec().jinit_DESedeKeySpec_1(l_keyData)
            } else {
                throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            }
        } catch Any as jcaughtN66867e {
            jcaughtN66867 := JR.caught(jcaughtN66867e)
            if (JR.instanceOf(jcaughtN66867, "Exception")) {
                l_e := jcaughtN66867
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            } else {
                throw jcaughtN66867
            }
        }
    }
}


