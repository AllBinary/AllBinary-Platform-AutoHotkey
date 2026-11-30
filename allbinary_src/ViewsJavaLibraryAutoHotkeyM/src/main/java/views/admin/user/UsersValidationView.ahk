; Generated Code Do Not Modify
; package views.admin.user

class UsersValidationView extends UsersView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_UsersValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_UsersValidationView_1(l_transformInfoInterface) {
        this.jinit_UsersView_1(l_transformInfoInterface)
        this.initFields_UsersValidationView()
        l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
        l_role := l_httpTransformInfoInterface.getPropertiesHashMap_0().get_1(UserRoleData.f_NAME.toString_0())
        l_userRole := UserRoleB.getRole_1(l_role)
        this.f_userVector := UserEntityFactory.getInstance_0().getUsersWithRole_1(l_userRole)
        return this
    }
    isValid_0() {
        try {
            if ((this.f_userVector.size_0() > 0)) {
                return true
            } else {
                return false
            }
        } catch Any as jcaughtN71458e {
            jcaughtN71458 := JR.caught(jcaughtN71458e)
            if (JR.instanceOf(jcaughtN71458, "Exception")) {
                l_e := jcaughtN71458
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN71458
            }
        }
    }
    validationInfo_0() {
        try {
            return "No Users"
        } catch Any as jcaughtN71759e {
            jcaughtN71759 := JR.caught(jcaughtN71759e)
            if (JR.instanceOf(jcaughtN71759, "Exception")) {
                l_e := jcaughtN71759
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN71759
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


