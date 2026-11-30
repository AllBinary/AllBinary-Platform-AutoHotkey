; Generated Code Do Not Modify
; package views.generic.user

class AddValidationUserView extends HttpStoreComponentView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_user := JNull

    initFields_AddValidationUserView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AddValidationUserView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_AddValidationUserView()
        this.f_user := NewUserFactory.getInstance_1(l_transformInfoInterface)
        return this
    }
    isValid_0() {
        try {
            if ((UserEntityFactory.getInstance_0().getUser_1(this.f_user.getUserName_0()) != JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("User already in existance.", this, this.f_commonStrings.f_IS_VALID)
                }
                return false
            }
            if ((JR.eq(this.f_user.isValid_0(), false))) {
                return false
            }
            return true
        } catch Any as jcaughtN71565e {
            jcaughtN71565 := JR.caught(jcaughtN71565e)
            if (JR.instanceOf(jcaughtN71565, "Exception")) {
                l_e := jcaughtN71565
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71565
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((UserEntityFactory.getInstance_0().getUser_1(this.f_user.getUserName_0()) != JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3("User already exists", this, "validationInfo()")
                }
                l_stringBuffer.append_1("The User Name you selected is already in use.<br/>  Please select another User Name.<br />")
            }
            if ((JR.eq(this.f_user.isValid_0(), false))) {
                l_stringBuffer.append_1(this.f_user.validationInfo_0())
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN72070e {
            jcaughtN72070 := JR.caught(jcaughtN72070e)
            if (JR.instanceOf(jcaughtN72070, "Exception")) {
                l_e := jcaughtN72070
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN72070
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    view_0() {
        return ValidationOnlyTempUtil.getInstance_0().view_1(this)
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


