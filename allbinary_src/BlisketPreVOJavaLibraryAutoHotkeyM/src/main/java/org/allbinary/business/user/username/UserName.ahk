; Generated Code Do Not Modify
; package org.allbinary.business.user.username

class UserName extends JObject {
    f_logUtil := JNull
    f_userName := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "UserName")
            return
        UserName.f_instance := UserName().jinit_UserName_0()
    }

    initFields_UserName() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return UserName.f_instance
    }
    jinit_UserName_0() {
        this.jinit_JObject_0()
        this.initFields_UserName()
        return this
    }
    jinit_UserName_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_UserName()
        this.f_userName := l_hashMap.get_1(UserData.f_USERNAME)
        return this
    }
    isValid_0() {
        try {
            return this.isValid_1(this.f_userName)
        } catch Any as jcaughtN69095e {
            jcaughtN69095 := JR.caught(jcaughtN69095e)
            if (JR.instanceOf(jcaughtN69095, "Exception")) {
                l_e := jcaughtN69095
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, "isUserNameValid()", l_e)
            }
            return false
            } else {
                throw jcaughtN69095
            }
        }
    }
    get_0() {
        return this.f_userName
    }
    isValid_1(l_aUserName) {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            l_booleanFactory := BooleanFactory.getInstance_0()
            l_valid := l_booleanFactory.f_TRUE
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VALIDATION)) {
                this.f_logUtil.putF_3(("UserName: " . l_aUserName), this, l_commonStrings.f_IS_VALID)
            }
            if ((!StringValidationUtil.getInstance_0().isValidRequired_3(l_aUserName, 5, UserData.f_MAXLEN))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VALIDATION)) {
                    this.f_logUtil.putF_3("UserName is invalid", this, l_commonStrings.f_IS_VALID)
                }
                l_valid := l_booleanFactory.f_FALSE
            }
            return l_valid
        } catch Any as jcaughtN69424e {
            jcaughtN69424 := JR.caught(jcaughtN69424e)
            if (JR.instanceOf(jcaughtN69424, "Exception")) {
                l_e := jcaughtN69424
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, l_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN69424
            }
        }
    }
    static getValidationInfo_1(l_aUserName) {
        if ((!StringValidationUtil.getInstance_0().isValidRequired_3(l_aUserName, 5, UserData.f_MAXLEN))) {
            return "Please enter a User Name with more than 5 characters.<br/>"
        }
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
}


