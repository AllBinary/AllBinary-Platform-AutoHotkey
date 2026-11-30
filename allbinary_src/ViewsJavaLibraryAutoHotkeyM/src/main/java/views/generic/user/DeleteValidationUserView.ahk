; Generated Code Do Not Modify
; package views.generic.user

class DeleteValidationUserView extends UserView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_userName := JNull

    initFields_DeleteValidationUserView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_DeleteValidationUserView_1(l_transformInfoInterface) {
        this.jinit_UserView_1(l_transformInfoInterface)
        this.initFields_DeleteValidationUserView()
        l_httpServletRequest := this.getPageContext_0().getRequest_0()
        l_hashMap := RequestParams().jinit_RequestParams_1(l_httpServletRequest).toHashMap_0()
        this.f_userName := UserName().jinit_UserName_1(l_hashMap).get_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("User Name: " . this.f_userName), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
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
            return true
        } catch Any as jcaughtN71877e {
            jcaughtN71877 := JR.caught(jcaughtN71877e)
            if (JR.instanceOf(jcaughtN71877, "Exception")) {
                l_e := jcaughtN71877
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71877
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((JR.eq(UserName.getInstance_0().isValid_1(this.f_userName), true))) {
                this.f_user := UserEntityFactory.getInstance_0().getUser_1(this.f_userName)
                if ((this.f_user == JNull)) {
                    l_stringBuffer.append_1("User does not exist.<br />")
                }
            } else {
                l_stringBuffer.append_1("User Name is not valid.<br />")
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN72303e {
            jcaughtN72303 := JR.caught(jcaughtN72303e)
            if (JR.instanceOf(jcaughtN72303, "Exception")) {
                l_e := jcaughtN72303
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN72303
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


