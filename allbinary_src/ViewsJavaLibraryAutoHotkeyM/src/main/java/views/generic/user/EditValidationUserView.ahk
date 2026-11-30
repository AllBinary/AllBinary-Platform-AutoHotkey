; Generated Code Do Not Modify
; package views.generic.user

class EditValidationUserView extends UserView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_userName := JNull

    initFields_EditValidationUserView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_EditValidationUserView_1(l_transformInfoInterface) {
        this.jinit_UserView_1(l_transformInfoInterface)
        this.initFields_EditValidationUserView()
        this.f_userName := this.getWeblisketSession_0().getUserName_0()
        return this
    }
    isValid_0() {
        try {
            if ((JR.eq(UserName.getInstance_0().isValid_1(this.f_userName), true))) {
                this.f_user := UserEntityFactory.getInstance_0().getUser_1(this.f_userName)
                if ((this.f_user == JNull)) {
                    return false
                }
            } else {
                return false
            }
            return this.f_user.isValid_0()
        } catch Any as jcaughtN71380e {
            jcaughtN71380 := JR.caught(jcaughtN71380e)
            if (JR.instanceOf(jcaughtN71380, "Exception")) {
                l_e := jcaughtN71380
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71380
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if (UserName.getInstance_0().isValid_1(this.f_userName).booleanValue_0()) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("User Name is valid", this, "validationInfo()")
                }
                this.f_user := UserEntityFactory.getInstance_0().getUser_1(this.f_userName)
                if ((this.f_user == JNull)) {
                    l_stringBuffer.append_1("User does not exist.<br />")
                    return l_stringBuffer.toString_0()
                }
            } else {
                l_stringBuffer.append_1("User Name is not valid.<br />")
                return l_stringBuffer.toString_0()
            }
            if ((JR.eq(this.f_user.isValid_0(), false))) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("User exists but is invalid - Probably manually modified", this, "validationInfo()")
                }
                l_stringBuffer.append_1("User data is not valid - Please call administrator.<br />")
                l_stringBuffer.append_1(this.f_user.validationInfo_0())
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71816e {
            jcaughtN71816 := JR.caught(jcaughtN71816e)
            if (JR.instanceOf(jcaughtN71816, "Exception")) {
                l_e := jcaughtN71816
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN71816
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


