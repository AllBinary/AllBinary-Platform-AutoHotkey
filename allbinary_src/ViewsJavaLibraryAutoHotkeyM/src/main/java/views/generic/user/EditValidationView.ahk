; Generated Code Do Not Modify
; package views.generic.user

class EditValidationView extends UserView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_EditValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EditValidationView_1(l_transformInfoInterface) {
        this.jinit_UserView_1(l_transformInfoInterface)
        this.initFields_EditValidationView()
        return this
    }
    isValid_0() {
        try {
            if ((JR.eq(UserName.getInstance_0().isValid_1(this.getWeblisketSession_0().getUserName_0()), false))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Failed to validate username", this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            this.f_user := UserEntityFactory.getInstance_0().getUser_1(this.getWeblisketSession_0().getUserName_0())
            if ((this.f_user == JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("User does not exist", this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            if ((JR.eq(this.f_user.isValid_0(), false))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("User exists but is invalid - Probably manually modified", this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            return true
        } catch Any as jcaughtN72140e {
            jcaughtN72140 := JR.caught(jcaughtN72140e)
            if (JR.instanceOf(jcaughtN72140, "Exception")) {
                l_e := jcaughtN72140
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN72140
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((JR.eq(UserName.getInstance_0().isValid_1(this.getWeblisketSession_0().getUserName_0()), false))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("Failed to validate username", this, "validationInfo()")
                }
                l_stringBuffer.append_1("Session User Name is not valid - Your session data has been logged!")
            }
            if ((this.f_user == JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("User does not exist", this, this.f_commonStrings.f_IS_VALID)
                }
                l_stringBuffer.append_1("User profile does not exist - Your session data has been logged!")
            }
            if ((JR.eq(this.f_user.isValid_0(), false))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("User exists but is invalid - Probably manually modified", this, this.f_commonStrings.f_IS_VALID)
                }
                l_stringBuffer.append_1(this.f_user.validationInfo_0())
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN73002e {
            jcaughtN73002 := JR.caught(jcaughtN73002e)
            if (JR.instanceOf(jcaughtN73002, "Exception")) {
                l_e := jcaughtN73002
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN73002
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


