; Generated Code Do Not Modify
; package views.generic.user

class UsersValidationView extends UsersView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_UsersValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UsersValidationView_1(l_transformInfoInterface) {
        this.jinit_UsersView_1(l_transformInfoInterface)
        this.initFields_UsersValidationView()
        this.f_userVector := UserEntityFactory.getInstance_0().getCustomers_0()
        return this
    }
    isValid_0() {
        try {
            if ((this.f_userVector.size_0() > 0)) {
                return true
            } else {
                return false
            }
        } catch Any as jcaughtN70916e {
            jcaughtN70916 := JR.caught(jcaughtN70916e)
            if (JR.instanceOf(jcaughtN70916, "Exception")) {
                l_e := jcaughtN70916
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70916
            }
        }
    }
    validationInfo_0() {
        try {
            return "No Users"
        } catch Any as jcaughtN71217e {
            jcaughtN71217 := JR.caught(jcaughtN71217e)
            if (JR.instanceOf(jcaughtN71217, "Exception")) {
                l_e := jcaughtN71217
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN71217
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


