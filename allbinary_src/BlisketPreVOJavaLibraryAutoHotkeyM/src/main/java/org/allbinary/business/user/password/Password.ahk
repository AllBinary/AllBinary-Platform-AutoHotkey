; Generated Code Do Not Modify
; package org.allbinary.business.user.password

class Password extends JObject {
    f_logUtil := JNull
    f_password := JNull

    initFields_Password() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_Password_1(l_password) {
        this.jinit_JObject_0()
        this.initFields_Password()
        this.f_password := l_password
        return this
    }
    set_1(l_value) {
        this.f_password := l_value
    }
    get_0() {
        return this.f_password
    }
    isValid_0() {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            l_valid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VALIDATION)) {
                this.f_logUtil.putF_3(("Password: " . this.f_password), this, l_commonStrings.f_IS_VALID)
            }
            if ((!StringValidationUtil.getInstance_0().isValidRequired_3(this.f_password, 6, UserData.f_MAXLEN))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VALIDATION)) {
                    this.f_logUtil.putF_3("Password is invalid", this, l_commonStrings.f_IS_VALID)
                }
                l_valid := false
            }
            return l_valid
        } catch Any as jcaughtN70707e {
            jcaughtN70707 := JR.caught(jcaughtN70707e)
            if (JR.instanceOf(jcaughtN70707, "Exception")) {
                l_e := jcaughtN70707
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VALIDATIONERROR)) {
                this.f_logUtil.put_4("Failed to validate form", "Password", l_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70707
            }
        }
    }
    getValidationInfo_0() {
        if ((!StringValidationUtil.getInstance_0().isValidRequired_3(this.f_password, 6, UserData.f_MAXLEN))) {
            return "Please enter a Password with more than 6 characters.<br />"
        }
        l_stringUtil := StringUtil.getInstance_0()
        return l_stringUtil.f_EMPTY_STRING
    }
    toVector_1(l_secret) {
        this.f_password := StringUtil.getInstance_0().getNonNull_1(this.f_password)
        l_random := JRandom().jinit_JRandom_0().nextInt_1(SuperCrypt.f_KEYMAX)
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(l_random.toString_0())
        l_vector.add_1(l_secret)
        l_vector.add_1(SuperCrypt().jinit_SuperCrypt_1(l_random).encrypt_1(this.f_password))
        return l_vector
    }
    toHashMap_1(l_secret) {
        this.f_password := StringUtil.getInstance_0().getNonNull_1(this.f_password)
        l_values := StdUtil.getInstance_0().createHashMap_0()
        l_random := JRandom().jinit_JRandom_0().nextInt_1(SuperCrypt.f_KEYMAX)
        l_values.put_2(EntryData.getInstance_0().f_ENCRYPTION, l_random.toString_0())
        l_values.put_2(UserData.f_SECRET, l_secret)
        l_values.put_2(UserData.f_PASSWORD, SuperCrypt().jinit_SuperCrypt_1(l_random).encrypt_1(this.f_password))
        return l_values
    }
}


