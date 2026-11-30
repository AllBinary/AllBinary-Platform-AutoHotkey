; Generated Code Do Not Modify
; package admin.taghelpers

class AuthenticationRequestHelper extends TagHelper {
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_weblisketSession := JNull
    f_request := JNull

    initFields_AuthenticationRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_AuthenticationRequestHelper_2_HashMap_PageContext(l_hashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_AuthenticationRequestHelper()
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
        this.f_request := l_pageContext.getRequest_0()
        return this
    }
    jinit_AuthenticationRequestHelper_2_HashMap_HttpServletRequest(l_hashMap, l_httpServletRequest) {
        this.jinit_TagHelper_0()
        this.initFields_AuthenticationRequestHelper()
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_httpServletRequest)
        this.f_request := l_httpServletRequest
        return this
    }
    generateNewPassword_0() {
        if (((this.f_weblisketSession != JNull) && (this.f_weblisketSession.getId_0() != JNull))) {
            l_startIndex := this.f_weblisketSession.getId_0().length_0()
            if ((l_startIndex >= 8)) {
                return this.f_weblisketSession.getId_0().substring_1(JR.i32(l_startIndex - 8))
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("Error Generating New Password"))
            }
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("No Session Available For Generating New Password"))
        }
    }
    newPassword_0() {
        try {
            l_userName := this.f_request.getParameter_1(WeblisketSessionData.f_REMOVABLEUSERNAME)
            l_email := this.f_request.getParameter_1(UserData.f_MAINEMAIL)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                this.f_logUtil.putF_3(("Generating New Password For: " . l_userName), this, "newPassword()")
            }
            l_userEntityInterface := UserEntityFactory.getInstance_0()
            l_userInterface := l_userEntityInterface.getUser_1(l_userName)
            if ((l_userInterface.getMainEmail_0().compareTo_1(l_email) != 0)) {
                if (((l_userInterface.getSecondaryEmail_0() != JNull) && (l_userInterface.getSecondaryEmail_0().compareTo_1(l_email) != 0))) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                        this.f_logUtil.putF_3("Requested Email Is Not In User Profile", this, "newPassword()")
                    }
                    return false
                }
            }
            l_newPassword := this.generateNewPassword_0()
            l_userInterface.setPassword_1(l_newPassword)
            l_newPasswordHashMap := l_userInterface.toPasswordHashMap_0()
            UserEntityFactory.getInstance_0().update_2(l_userName, l_newPasswordHashMap)
            NewPasswordEmail().jinit_NewPasswordEmail_3(this.f_abeClientInformation, l_userInterface, l_newPassword).process_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                this.f_logUtil.putF_3(("Generated New Password For: " . l_userName), this, "newPassword()")
            }
            return true
        } catch Any as jcaughtN73214e {
            jcaughtN73214 := JR.caught(jcaughtN73214e)
            if (JR.instanceOf(jcaughtN73214, "Exception")) {
                l_e := jcaughtN73214
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "newPassword()", l_e)
            }
            return false
            } else {
                throw jcaughtN73214
            }
        }
    }
    changePassword_0() {
        try {
            l_userName := this.f_request.getParameter_1(WeblisketSessionData.f_REMOVABLEUSERNAME)
            l_passwordString := this.f_request.getParameter_1(WeblisketSessionData.f_REMOVABLEPASSWORD)
            l_newPassword := this.f_request.getParameter_1(WeblisketSessionData.f_REMOVABLENEWPASSWORD)
            l_newReenteredPassword := this.f_request.getParameter_1(WeblisketSessionData.f_REMOVABLEREENTERNEWPASSWORD)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                this.f_logUtil.putF_3(("Changing Password For User: " . l_userName), this, "changePassword()")
            }
            l_password := Password().jinit_Password_1(l_newPassword)
            if ((!l_password.isValid_0().booleanValue_0())) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                    this.f_logUtil.putF_3("New Password Is Not Valid", this, "changePassword()")
                }
                return false
            }
            if ((l_newPassword.compareTo_1(l_newReenteredPassword) != 0)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                    this.f_logUtil.putF_3("New Password Fields Do Not Match", this, "changePassword()")
                }
                return false
            }
            l_sessionPassword := this.f_weblisketSession.getPassword_0()
            l_userEntityInterface := UserEntityFactory.getInstance_0()
            l_userInterface := l_userEntityInterface.getUser_1(l_userName)
            l_login := l_userEntityInterface.login_2(l_userName, l_passwordString)
            if ((l_login.compareTo_1(GLOBALS2.f_LOGINSUCCESS) == 0)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                    this.f_logUtil.putF_3("Authentication Successful", this, "changePassword()")
                }
                l_newPasswordHashMap := l_password.toHashMap_1(JNull)
                UserEntityFactory.getInstance_0().update_2(l_userName, l_newPasswordHashMap)
                NewPasswordEmail().jinit_NewPasswordEmail_3(this.f_abeClientInformation, l_userInterface, l_newPassword).process_0()
                return true
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                this.f_logUtil.putF_3("Authentication Failed", this, "changePassword()")
            }
            return false
        } catch Any as jcaughtN74383e {
            jcaughtN74383 := JR.caught(jcaughtN74383e)
            if (JR.instanceOf(jcaughtN74383, "Exception")) {
                l_e := jcaughtN74383
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4("Authentication Failed", this, "changePassword()", l_e)
            }
            return false
            } else {
                throw jcaughtN74383
            }
        }
    }
    isRoleValid_3(l_userName, l_password, l_roles) {
        try {
            l_userEntityInterface := UserEntityFactory.getInstance_0()
            l_userInterface := l_userEntityInterface.getUser_1(l_userName)
            if ((l_userInterface.getRole_0() == JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                    this.f_logUtil.putF_3(((("Role is null: " . JR.str(l_userInterface.getRole_0())) . " Valid Roles: ") . l_roles.toString_0()), this, "isRoleValid()")
                }
                return false
            }
            l_basicUserRoleArray := l_roles.toArray_0()
            l_size := l_basicUserRoleArray.Length
            l_index := 0
            jforN76397 := true
            while ((jforN76397 ? (jforN76397 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_nextRole := l_basicUserRoleArray[l_index + 1]
                if (l_userInterface.getRole_0().getBasicUserRole_0().equals_1(l_nextRole)) {
                    l_userInterface.validateSession_1(this.f_weblisketSession)
                    this.f_request.removeAttribute_1(WeblisketSessionData.f_REMOVABLEUSERNAME)
                    this.f_request.removeAttribute_1(WeblisketSessionData.f_REMOVABLEPASSWORD)
                    return true
                }
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPER)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Role is not valid: ")
                l_stringBuffer.append_1(l_userInterface.getRole_0().toString_0())
                l_stringBuffer.append_1(" Valid Roles: ")
                l_stringBuffer.append_1(l_roles.toString_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "isRoleValid()")
            }
            return false
        } catch Any as jcaughtN75986e {
            jcaughtN75986 := JR.caught(jcaughtN75986e)
            if (JR.instanceOf(jcaughtN75986, "Exception")) {
                l_e := jcaughtN75986
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isRoleValid()", l_e)
            }
            return false
            } else {
                throw jcaughtN75986
            }
        }
    }
    jinit_AuthenticationRequestHelper_2(a1, a2) {
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "PageContext"))
            return this.jinit_AuthenticationRequestHelper_2_HashMap_PageContext(a1, a2)
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "HttpServletRequest"))
            return this.jinit_AuthenticationRequestHelper_2_HashMap_HttpServletRequest(a1, a2)
        return this.jinit_AuthenticationRequestHelper_2_HashMap_PageContext(a1, a2)
    }
}


