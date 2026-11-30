; Generated Code Do Not Modify
; package views.generic.user

class NewUserView extends UserView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_NewUserView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_NewUserView_1(l_transformInfoInterface) {
        this.jinit_UserView_1(l_transformInfoInterface)
        this.initFields_NewUserView()
        this.f_user := NewUserFactory.getInstance_0()
        return this
    }
    isValid_0() {
        try {
            return true
        } catch Any as jcaughtN70525e {
            jcaughtN70525 := JR.caught(jcaughtN70525e)
            if (JR.instanceOf(jcaughtN70525, "Exception")) {
                l_e := jcaughtN70525
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70525
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Please Contact Administrator")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70760e {
            jcaughtN70760 := JR.caught(jcaughtN70760e)
            if (JR.instanceOf(jcaughtN70760, "Exception")) {
                l_e := jcaughtN70760
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN70760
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


