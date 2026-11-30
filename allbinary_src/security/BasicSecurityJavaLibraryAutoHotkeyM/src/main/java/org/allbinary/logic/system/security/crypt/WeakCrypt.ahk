; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.crypt

class WeakCrypt extends JObject {
    f_tsUtil := JNull
    f_abCrypt := JNull
    static f_keys := JNull
    static f_KEYMAX := 0

    static __New() {
        if (this.Prototype.__Class != "WeakCrypt")
            return
        WeakCrypt.f_keys := ["qwres6qewrupoi1132790jfahleavi89398", "143uk32lngf8675gt1tv9214uvt924ut9u9", "12kvjlvlkv11445v12951v512v9m51295v1", "gampipoiupg4g43y5u238tu2485u20u0932", "a93u5uu02s2d2g3259u4395u409u093u9vu", "nlkxzj90je3mln9l8l89qjf0j3v50j23r9j", "2lk5fn5j23nr8f0233vq35n23jn58vhy843", "9q24334m598t092tkn2iv0982456n425j9g", "5m9uvmt9436243m5v34g09d43i52ki35g99", "n123lr1iubiu2br32lv32rbu23b32ub2rlb", "va0u0iovji2ojpvj2oij22poiu4ov2uv28v", "bkk80gn2v9uc902340ut209pcup0u09utc9", "mn32m32neee23c42fn32nf3mf2n3fn2m3fm", "zcxpozo3423voizupovsijevnv3n33o33n3", "v0345324thv93h03893893vh893v8h3vhzz", "v8na898v8wyef9ty39yv98yaw39yeeyf8ye", "45zd36d34jg09434hfshp8uj9sy8s7cyr78", "b098yy0908vdvh983b2lb327980a76s5e5e", "v90y9v9p8y3r98pagsdgsagyr6y3985yhfh", "vblkzhhzp8yvzi8u4t9856456zy3rv8a388", "da7696023rgf28dssfa98asd879hg32hewe", "afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf", "4gijvqo8vq984hv984hj5j3511h832hf833"]
        WeakCrypt.f_KEYMAX := WeakCrypt.f_keys.Length
    }

    initFields_WeakCrypt() {
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_abCrypt := AbCrypt().jinit_AbCrypt_1(KeySpecFactory.getInstance_0().f_DES)
    }
    jinit_WeakCrypt_1(l_key) {
        this.jinit_JObject_0()
        this.initFields_WeakCrypt()
        try {
            this.f_abCrypt.init_1(WeakCrypt.f_keys[l_key + 1])
        } catch Any as jcaughtN67347e {
            jcaughtN67347 := JR.caught(jcaughtN67347e)
            if (JR.instanceOf(jcaughtN67347, "Exception")) {
                l_e := jcaughtN67347
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.putOE_4(l_commonStrings.f_EXCEPTION, this, "SuperCrypt(key)", l_e)
            } else {
                throw jcaughtN67347
            }
        }
        return this
    }
    encrypt_1(l_value) {
        try {
            l_crypted := this.f_abCrypt.encrypt_1(this.f_tsUtil.getByteArray_1(l_value))
            return DatabaseEncoder.encode_1(l_crypted)
        } catch Any as jcaughtN67594e {
            jcaughtN67594 := JR.caught(jcaughtN67594e)
            if (JR.instanceOf(jcaughtN67594, "Exception")) {
                l_e := jcaughtN67594
            PreLogUtil.putOE_4("Encrypt Failed", this, "encrypt", l_e)
            return StringUtil.getInstance_0().f_EMPTY_STRING
            } else {
                throw jcaughtN67594
            }
        }
    }
    decrypt_1(l_value) {
        try {
            l_decrypted := this.f_abCrypt.decrypt_1(DatabaseEncoder.decode_1(l_value))
            return JString.newString_1(l_decrypted)
        } catch Any as jcaughtN67887e {
            jcaughtN67887 := JR.caught(jcaughtN67887e)
            if (JR.instanceOf(jcaughtN67887, "Exception")) {
                l_e := jcaughtN67887
            PreLogUtil.putOE_4("decrypt Failed", this, "decrypt", l_e)
            return StringUtil.getInstance_0().f_EMPTY_STRING
            } else {
                throw jcaughtN67887
            }
        }
    }
}


