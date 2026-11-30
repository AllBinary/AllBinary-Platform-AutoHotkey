; Generated Code Do Not Modify
; package admin.taghelpers

class AuthenticationHelper extends TagHelper {
    f_logUtil := JNull
    f_weblisketSession := JNull
    f_authenticated := JNull
    f_sessionUserName := JNull
    f_role := JNull
    f_timeout := JNull
    f_attemptsInteger := JNull

    initFields_AuthenticationHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AuthenticationHelper_2_HashMap_PageContext(l_hashMap, l_pageContext) {
        this.jinit_AuthenticationHelper_2(l_hashMap, l_pageContext.getRequest_0())
        return this
    }
    jinit_AuthenticationHelper_2_HashMap_HttpServletRequest(l_hashMap, l_httpServletRequest) {
        this.jinit_TagHelper_0()
        this.initFields_AuthenticationHelper()
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_httpServletRequest)
        this.getFormData_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATION)) {
            this.f_logUtil.putF_3(this.outputSessionInfo_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    getFormData_0() {
        this.f_authenticated := this.f_weblisketSession.getAuthentication_0()
        this.f_sessionUserName := this.f_weblisketSession.getUserName_0()
        this.f_role := this.f_weblisketSession.getRole_0()
        this.f_attemptsInteger := this.f_weblisketSession.getAttempts_0()
        this.f_timeout := this.f_weblisketSession.getTimeout_0()
    }
    invalidateSession_0() {
        try {
            this.f_weblisketSession.clear_0()
            return TagSupport.f_EVAL_BODY_INCLUDE
        } catch Any as jcaughtN73283e {
            jcaughtN73283 := JR.caught(jcaughtN73283e)
            if (JR.instanceOf(jcaughtN73283, "Exception")) {
                l_e := jcaughtN73283
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATIONERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "invalidateSession()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN73283
            }
        }
    }
    isSessionOld_0() {
        if ((this.f_role != JNull)) {
            l_timeCreated := this.f_weblisketSession.getCreationTime_0()
            l_sessionTimout := this.f_role.getSessionTimeout_0()
            l_calendar := Calendar.getInstance_0()
            l_timeFirst := (l_calendar.getTimeInMillis_0() - l_sessionTimout)
            if ((l_timeFirst > l_timeCreated)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATION)) {
                    l_stringBuffer := StringMaker().jinit_StringMaker_0()
                    l_stringBuffer.append_1("Session Is Old - Timeout: ")
                    l_stringBuffer.appendlong_1(l_sessionTimout)
                    l_stringBuffer.append_1(" Eval: ")
                    l_stringBuffer.appendlong_1(l_timeFirst)
                    l_stringBuffer.append_1(" > ")
                    l_stringBuffer.appendlong_1(l_timeCreated)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "isSessionOld()")
                }
                return true
            }
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATION)) {
                this.f_logUtil.putF_3("Role Is Not In Session", this, "isSessionOld()")
            }
        }
        return this.isRarelyUsedSession_0()
    }
    isRarelyUsedSession_0() {
        if ((this.f_role != JNull)) {
            l_timeCreated := this.f_weblisketSession.getCreationTime_0()
            l_lastAccess := this.f_weblisketSession.getLastAccessedTime_0()
            l_inactivityAllowed := this.f_role.getSessionInactivityTimeout_0()
            l_calendar := Calendar.getInstance_0()
            l_timeFirst := (l_calendar.getTimeInMillis_0() - l_lastAccess)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATION)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Session Is Rarely Used - Timeout: ")
                l_stringBuffer.appendlong_1(l_lastAccess)
                l_stringBuffer.append_1(" Eval: ")
                l_stringBuffer.appendlong_1(l_timeFirst)
                l_stringBuffer.append_1(" > ")
                l_stringBuffer.appendlong_1(l_inactivityAllowed)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "isRarelyUsedSession()")
            }
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATION)) {
                this.f_logUtil.putF_3("Role Is Not In Session", this, "isRarelyUsedSession()")
            }
        }
        return false
    }
    validRole_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Trying New login<p/>")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN75031e {
            jcaughtN75031 := JR.caught(jcaughtN75031e)
            if (JR.instanceOf(jcaughtN75031, "Exception")) {
                l_e := jcaughtN75031
            l_error := "Failed to set valid role"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATIONERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "validRole()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75031
            }
        }
    }
    invalidRole_0() {
        try {
            this.f_weblisketSession.setAuthenticated_1(false)
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Sorry your username and password is invalid on this page. ")
            l_stringBuffer.append_1("Trying New login<p/>")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN75359e {
            jcaughtN75359 := JR.caught(jcaughtN75359e)
            if (JR.instanceOf(jcaughtN75359, "Exception")) {
                l_e := jcaughtN75359
            l_error := "Failed to set role invalid"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATIONERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "invalidRole()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75359
            }
        }
    }
    isAuthenticated_0() {
        if (BooleanUtil.getInstance_0().getFromString_1(this.f_authenticated)) {
            return true
        } else {
            return false
        }
    }
    isAuthenticationSessionValid_1(l_roles) {
        try {
            if ((this.f_role != JNull)) {
                if (this.isAuthenticated_0()) {
                    if ((this.f_sessionUserName != JNull)) {
                        l_basicUserRole := this.f_role.getBasicUserRole_0()
                        l_basicUserRoleArray := l_roles.toArray_0()
                        l_size := l_basicUserRoleArray.Length
                        l_index := 0
                        jforN76184 := true
                        while ((jforN76184 ? (jforN76184 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                            l_mustBeOfRole := l_basicUserRoleArray[l_index + 1]
                            if (l_basicUserRole.equals_1(l_mustBeOfRole)) {
                                if (l_basicUserRole.equals_1(UserRoleFactory.getInstance_0().f_CUSTOMER)) {
                                    l_userEntityInterface := UserEntityFactory.getInstance_0()
                                    l_userInterface := l_userEntityInterface.getUser_1(this.f_sessionUserName)
                                    if ((!l_userInterface.isSessionValid_0().booleanValue_0())) {
                                        return false
                                    }
                                }
                                return true
                            }
                        }
                    }
                    return false
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATION)) {
                    this.f_logUtil.putF_3("Role Is Not In Session", this, "isAuthenticationSessionValid()")
                }
            }
            return false
        } catch Any as jcaughtN75850e {
            jcaughtN75850 := JR.caught(jcaughtN75850e)
            if (JR.instanceOf(jcaughtN75850, "Exception")) {
                l_e := jcaughtN75850
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATIONERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isAuthenticatedSessionValid()", l_e)
            }
            return false
            } else {
                throw jcaughtN75850
            }
        }
    }
    nextAttempt_0() {
        if (((this.f_attemptsInteger != JNull) && (this.f_attemptsInteger.intValue_0() > 0))) {
            this.f_weblisketSession.setAttempts_1(JR.i32(this.f_attemptsInteger.intValue_0() + 1))
        } else {
            this.f_weblisketSession.setAttempts_1(1)
        }
    }
    processIfNewLogin_2(l_userName, l_password) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATIONERROR)) {
                this.f_logUtil.putF_3(("Starting: " . l_userName), this, "processIfNewLogin()")
            }
            if (((((l_userName != JNull) && (l_userName.compareTo_1(StringUtil.getInstance_0().f_EMPTY_STRING) != 0)) && (l_password != JNull)) && (l_password.compareTo_1(StringUtil.getInstance_0().f_EMPTY_STRING) != 0))) {
                l_login := JNull
                l_userEntityInterface := UserEntityFactory.getInstance_0()
                l_login := l_userEntityInterface.login_2(l_userName, l_password)
                if ((l_login.compareTo_1(GLOBALS2.f_LOGINSUCCESS) == 0)) {
                    l_userInterface := l_userEntityInterface.getUser_1(l_userName)
                    if (l_userInterface.isSessionValid_0().booleanValue_0()) {
                        this.f_weblisketSession.setAttempts_1(0)
                        return true
                    }
                }
                this.nextAttempt_0()
                return false
            }
            this.nextAttempt_0()
            return false
        } catch Any as jcaughtN77079e {
            jcaughtN77079 := JR.caught(jcaughtN77079e)
            if (JR.instanceOf(jcaughtN77079, "Exception")) {
                l_e := jcaughtN77079
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATIONERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "processIfNewLogin()", l_e)
            }
            return false
            } else {
                throw jcaughtN77079
            }
        }
    }
    processInvalidation_0() {
        try {
            if (BooleanUtil.getInstance_0().getFromString_1(this.f_timeout)) {
                this.invalidateSession_0()
                return true
            }
            if (true) {
                this.f_weblisketSession.setTimeout_1(BooleanFactory.getInstance_0().f_TRUE_STRING)
                return false
            }
        } catch Any as jcaughtN78014e {
            jcaughtN78014 := JR.caught(jcaughtN78014e)
            if (JR.instanceOf(jcaughtN78014, "Exception")) {
                l_e := jcaughtN78014
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATIONERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "processInvalidation()", l_e)
            }
            return false
            } else {
                throw jcaughtN78014
            }
        }
    }
    outputSessionInfo_0() {
        try {
            l_calendar := Calendar.getInstance_0()
            l_timeCreated := this.f_weblisketSession.getCreationTime_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_lastAccess := this.f_weblisketSession.getLastAccessedTime_0()
            l_stringBuffer.append_1((("Time Since Last Access: " . JR.str(((l_calendar.getTimeInMillis_0() - l_lastAccess)))) . "<br/>`n"))
            if ((this.f_role != JNull)) {
                l_stringBuffer.append_1("Auth: ")
                l_stringBuffer.append_1(this.f_authenticated)
                l_stringBuffer.append_1(" UserName: ")
                l_stringBuffer.append_1(this.f_sessionUserName)
                l_stringBuffer.append_1(" Role: ")
                l_stringBuffer.append_1(this.f_role.toString_0())
                l_stringBuffer.append_1("<br/>`n")
                l_stringBuffer.append_1("Time Left: ")
                l_stringBuffer.appendlong_1(((this.f_role.getSessionTimeout_0() - ((l_calendar.getTimeInMillis_0() - l_timeCreated)))))
                l_stringBuffer.append_1("<br/>`n")
                l_stringBuffer.append_1("Inactivity Time Allowed: ")
                l_stringBuffer.appendlong_1(this.f_role.getSessionTimeout_0())
                l_stringBuffer.append_1("<br/>`n")
                l_stringBuffer.append_1("Inactivity Time Allowed: ")
                l_stringBuffer.appendlong_1(this.f_role.getSessionInactivityTimeout_0())
                l_stringBuffer.append_1("<br/>`n")
            } else {
                l_stringBuffer.append_1("Role Is Not Set<br/>`n")
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN78390e {
            jcaughtN78390 := JR.caught(jcaughtN78390e)
            if (JR.instanceOf(jcaughtN78390, "Exception")) {
                l_e := jcaughtN78390
            return "Error"
            } else {
                throw jcaughtN78390
            }
        }
    }
    getRole_0() {
        return this.f_role
    }
    jinit_AuthenticationHelper_2(a1, a2) {
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "PageContext"))
            return this.jinit_AuthenticationHelper_2_HashMap_PageContext(a1, a2)
        if (JR.isA(a1, "HashMap") && JR.isA(a2, "HttpServletRequest"))
            return this.jinit_AuthenticationHelper_2_HashMap_HttpServletRequest(a1, a2)
        return this.jinit_AuthenticationHelper_2_HashMap_PageContext(a1, a2)
    }
}


