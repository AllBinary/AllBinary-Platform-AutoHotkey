; Generated Code Do Not Modify
; package admin.tags

class FileAuthenticationTag extends CustomTagSupport {
    f_logUtil := JNull
    f_attemptsInteger := JNull
    f_weblisketSession := JNull
    f_request := JNull
    f_command := JNull
    f_userName := JNull
    f_password := JNull
    f_newPassword := JNull
    f_authenticated := JNull
    f_sessionUserName := JNull
    f_role := JNull
    f_timeout := JNull
    f_roles := JNull

    initFields_FileAuthenticationTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_FileAuthenticationTag_0() {
        this.jinit_CustomTagSupport_0()
        this.initFields_FileAuthenticationTag()
        return this
    }
    setCommand_1(l_command) {
        this.f_command := l_command
    }
    setUserName_1(l_userName) {
        this.f_userName := l_userName
    }
    setPassword_1(l_value) {
        this.f_password := l_value
    }
    setNewPassword_1(l_value) {
        this.f_newPassword := l_value
    }
    setRoles_1(l_values) {
        this.f_roles := l_values
    }
    makeSessionValid_2(l_storedRole, l_userName) {
        this.f_weblisketSession.setAuthenticated_0()
        this.f_weblisketSession.setRole_1(l_storedRole)
        this.f_weblisketSession.setUserName_1(l_userName)
        this.f_request.removeAttribute_1(WeblisketSessionData.f_REMOVABLEUSERNAME)
        this.f_request.removeAttribute_1(WeblisketSessionData.f_REMOVABLEPASSWORD)
    }
    getFormData_0() {
        this.f_authenticated := this.f_weblisketSession.getAuthentication_0()
        this.f_sessionUserName := this.f_weblisketSession.getUserName_0()
        this.f_role := this.f_weblisketSession.getRole_0()
        this.f_attemptsInteger := this.f_weblisketSession.getAttempts_0()
        this.f_timeout := this.f_weblisketSession.getTimeout_0()
    }
    nextAttempt_0() {
        if (((this.f_attemptsInteger != JNull) && (this.f_attemptsInteger.intValue_0() > 0))) {
            this.f_weblisketSession.setAttempts_1(JR.i32(this.f_attemptsInteger.intValue_0() + 1))
        } else {
            this.f_weblisketSession.setAttempts_1(1)
        }
    }
    changePassword_0() {
        try {
            l_userName := this.f_request.getParameter_1(WeblisketSessionData.f_REMOVABLEUSERNAME)
            l_password := this.f_request.getParameter_1(WeblisketSessionData.f_REMOVABLEPASSWORD)
            l_newPassword := this.f_request.getParameter_1(WeblisketSessionData.f_REMOVABLENEWPASSWORD)
            l_newReenteredPassword := this.f_request.getParameter_1(WeblisketSessionData.f_REMOVABLEREENTERNEWPASSWORD)
            if ((l_newPassword.compareTo_1(l_newReenteredPassword) != 0)) {
                return false
            }
            l_installerInfo := InstallerInfo().jinit_InstallerInfo_0()
            if (l_installerInfo.isValid_2(l_userName, l_password)) {
                l_installerInfo.setPassword_1(l_newPassword)
                l_installerInfo.write_0()
                this.f_weblisketSession.setUserName_1(l_userName)
                this.f_weblisketSession.setPassword_1(l_newPassword)
                return true
            }
            return false
        } catch Any as jcaughtN72352e {
            jcaughtN72352 := JR.caught(jcaughtN72352e)
            if (JR.instanceOf(jcaughtN72352, "LicensingException")) {
                l_e := jcaughtN72352
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN72352, "Exception")) {
                l_e := jcaughtN72352
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "invalidateSession()", l_e)
            }
            return false
            } else {
                throw jcaughtN72352
            }
        }
    }
    invalidateSession_0() {
        try {
            this.f_weblisketSession.clear_0()
            return TagSupport.f_EVAL_BODY_INCLUDE.intValue_0()
        } catch Any as jcaughtN73145e {
            jcaughtN73145 := JR.caught(jcaughtN73145e)
            if (JR.instanceOf(jcaughtN73145, "Exception")) {
                l_e := jcaughtN73145
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "invalidateSession()", l_e)
            }
            return TagSupport.f_SKIP_BODY
            } else {
                throw jcaughtN73145
            }
        }
    }
    isSessionOld_0() {
        try {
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
                    return true.booleanValue_0()
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATION)) {
                    this.f_logUtil.putF_3("Role Is Not In Session", this, "isSessionOld()")
                }
            }
            return this.isRarelyUsedSession_0().booleanValue_0()
        } catch Any as jcaughtN73422e {
            jcaughtN73422 := JR.caught(jcaughtN73422e)
            if (JR.instanceOf(jcaughtN73422, "Exception")) {
                l_e := jcaughtN73422
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isSessionOld()", l_e)
            }
            return false
            } else {
                throw jcaughtN73422
            }
        }
    }
    isRarelyUsedSession_0() {
        if ((this.f_role != JNull)) {
            l_timeCreated := this.f_weblisketSession.getCreationTime_0()
            l_lastAccess := this.f_weblisketSession.getLastAccessedTime_0()
            l_timePassed := this.f_role.getSessionInactivityTimeout_0()
            l_calendar := Calendar.getInstance_0()
            l_timeFirst := (l_calendar.getTimeInMillis_0() - l_lastAccess)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATION)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Session Is Rarely Used - Timeout: ")
                l_stringBuffer.appendlong_1(l_lastAccess)
                l_stringBuffer.append_1(" Eval: ")
                l_stringBuffer.appendlong_1(l_timeFirst)
                l_stringBuffer.append_1(" > ")
                l_stringBuffer.appendlong_1(l_timePassed)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "isRarelyUsedSession()")
            }
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_AUTHENTICATION)) {
                this.f_logUtil.putF_3("Role Is Not In Session", this, "isRarelyUsedSession()")
            }
        }
        return false
    }
    isRoleValid_0() {
        try {
            this.makeSessionValid_2(BasicUserRoleFactory.getInstance_0().f_INSTALLER, this.f_userName)
            return true.booleanValue_0()
        } catch Any as jcaughtN75090e {
            jcaughtN75090 := JR.caught(jcaughtN75090e)
            if (JR.instanceOf(jcaughtN75090, "Exception")) {
                l_e := jcaughtN75090
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isRoleValid()", l_e)
            }
            return false
            } else {
                throw jcaughtN75090
            }
        }
    }
    validRole_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Trying New login<p>")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN75378e {
            jcaughtN75378 := JR.caught(jcaughtN75378e)
            if (JR.instanceOf(jcaughtN75378, "Exception")) {
                l_e := jcaughtN75378
            l_error := "Failed to set valid role"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "validRole()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75378
            }
        }
    }
    invalidRole_0() {
        try {
            this.f_weblisketSession.setAuthenticated_1(false)
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Sorry your username and password is invalid on this page.")
            l_stringBuffer.append_1("Trying New login<p>")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN75717e {
            jcaughtN75717 := JR.caught(jcaughtN75717e)
            if (JR.instanceOf(jcaughtN75717, "Exception")) {
                l_e := jcaughtN75717
            l_error := "Failed to set role invalid"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "invalidRole()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75717
            }
        }
    }
    isAuthenticationSessionValid_0() {
        try {
            if (BooleanUtil.getInstance_0().getFromString_1(this.f_authenticated)) {
                l_size := this.f_roles.size_0()
                l_index := 0
                jforN76216 := true
                while ((jforN76216 ? (jforN76216 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    l_mustBeOfRole := this.f_roles.get_1(l_index)
                    if (((this.f_sessionUserName != JNull) && this.f_role.equals_1(l_mustBeOfRole))) {
                        return true.booleanValue_0()
                    }
                }
                return false.booleanValue_0()
            }
            return false.booleanValue_0()
        } catch Any as jcaughtN76109e {
            jcaughtN76109 := JR.caught(jcaughtN76109e)
            if (JR.instanceOf(jcaughtN76109, "Exception")) {
                l_e := jcaughtN76109
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isAuthenticationSessionValid()", l_e)
            }
            return false
            } else {
                throw jcaughtN76109
            }
        }
    }
    processIfNewLogin_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.putF_3(((("Starting for User: " . this.f_userName) . " Attempt: ") . JR.str(this.f_weblisketSession.getAttempts_0())), this, "processIfNewLogin()")
            }
            if (((((this.f_userName != JNull) && (this.f_userName.compareTo_1(StringUtil.getInstance_0().f_EMPTY_STRING) != 0)) && (this.f_password != JNull)) && (this.f_password.compareTo_1(StringUtil.getInstance_0().f_EMPTY_STRING) != 0))) {
                l_login := JNull
                l_installerInfo := InstallerInfo().jinit_InstallerInfo_0()
                if (l_installerInfo.isValid_2(this.f_userName, this.f_password)) {
                    l_login := GLOBALS2.f_LOGINSUCCESS
                } else {
                    l_login := GLOBALS2.f_LOGINFAILED
                }
                if ((l_login.compareTo_1(GLOBALS2.f_LOGINSUCCESS) == 0)) {
                    this.f_weblisketSession.setAttempts_1(0)
                    return true.booleanValue_0()
                }
                this.nextAttempt_0()
                return false.booleanValue_0()
            }
            this.nextAttempt_0()
            return false.booleanValue_0()
        } catch Any as jcaughtN76717e {
            jcaughtN76717 := JR.caught(jcaughtN76717e)
            if (JR.instanceOf(jcaughtN76717, "Exception")) {
                l_e := jcaughtN76717
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "processIfNewLogin()", l_e)
            }
            return false
            } else {
                throw jcaughtN76717
            }
        }
    }
    processInvalidation_0() {
        try {
            if (BooleanUtil.getInstance_0().getFromString_1(this.f_timeout)) {
                this.invalidateSession_0()
                return true.booleanValue_0()
            }
            if (true) {
                this.f_weblisketSession.setTimeout_1(BooleanFactory.getInstance_0().f_TRUE_STRING)
                return false.booleanValue_0()
            }
        } catch Any as jcaughtN77662e {
            jcaughtN77662 := JR.caught(jcaughtN77662e)
            if (JR.instanceOf(jcaughtN77662, "Exception")) {
                l_e := jcaughtN77662
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isSetToInvalidate()", l_e)
            }
            return false
            } else {
                throw jcaughtN77662
            }
        }
    }
    doStartTag_0() {
        try {
            l_stringUtil := StringUtil.getInstance_0()
            this.f_request := this.f_pageContext.getRequest_0()
            this.f_weblisketSession := BasicWeblisketSession().jinit_BasicWeblisketSession_1(this.f_pageContext)
            this.getFormData_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3("Started", this, this.f_tagStrings.f_DO_START_TAG)
            }
            if ((this.f_command != JNull)) {
                if ((this.f_command.compareTo_1(GLOBALS2.f_CHANGEPASSWORD) == 0)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                        this.f_logUtil.putF_3("Change Password", this, this.f_tagStrings.f_DO_START_TAG)
                    }
                    if ((!this.changePassword_0())) {
                        this.f_pageContext.getOut_0().print_1("Password Change Attempt Failed.<p>")
                        return JR.getStatic(FileAuthenticationTag, "f_EVAL_BODY_INCLUDE")
                    } else {
                        this.f_pageContext.getOut_0().print_1("Password Changed Successfully.<p>")
                        return JR.getStatic(FileAuthenticationTag, "f_SKIP_BODY")
                    }
                } else if ((this.f_command.compareTo_1(WeblisketSessionData.f_INVALIDATESESSION) == 0)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                        this.f_logUtil.putF_3("INVALIDATESESSION", this, this.f_tagStrings.f_DO_START_TAG)
                    }
                    return this.invalidateSession_0()
                } else {
                    if (this.isSessionOld_0()) {
                        if (this.processInvalidation_0()) {
                            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                                this.f_logUtil.putF_3("Processing Invalidation", this, this.f_tagStrings.f_DO_START_TAG)
                            }
                            this.f_pageContext.getOut_0().print_1("Please login again.<p>")
                            if ((this.f_command.compareTo_1(GLOBALS2.f_PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return TagSupport.f_SKIP_BODY
                            } else {
                                return TagSupport.f_EVAL_BODY_INCLUDE
                            }
                        } else {
                            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                                this.f_logUtil.putF_3("Preparing session for invalidation", this, this.f_tagStrings.f_DO_START_TAG)
                            }
                            if ((this.f_command.compareTo_1(GLOBALS2.f_PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return TagSupport.f_SKIP_BODY
                            } else {
                                return TagSupport.f_EVAL_BODY_INCLUDE
                            }
                        }
                    }
                    if (((((((this.f_userName == JNull) || (this.f_userName.compareTo_1(l_stringUtil.f_EMPTY_STRING) == 0))) && (((this.f_password == JNull) || (this.f_password.compareTo_1(l_stringUtil.f_EMPTY_STRING) == 0)))) && (this.f_roles != JNull)) && this.isAuthenticationSessionValid_0())) {
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                            this.f_logUtil.putF_3("Authenticated session is valid", this, this.f_tagStrings.f_DO_START_TAG)
                        }
                        if ((this.f_command.compareTo_1(GLOBALS2.f_PROCESSBODYIFAUTHENTICATED) == 0)) {
                            return TagSupport.f_EVAL_BODY_INCLUDE
                        } else {
                            return TagSupport.f_SKIP_BODY
                        }
                    }
                    if ((((this.f_userName != JNull) && (this.f_password != JNull)) && this.processIfNewLogin_0())) {
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                            this.f_logUtil.putF_3("Processing new login.", this, this.f_tagStrings.f_DO_START_TAG)
                        }
                        if (this.isRoleValid_0()) {
                            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                                this.f_logUtil.putF_3("Role is valid - Processing new login", this, this.f_tagStrings.f_DO_START_TAG)
                            }
                            this.f_pageContext.getOut_0().print_1(this.validRole_0())
                            if ((this.f_command.compareTo_1(GLOBALS2.f_PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return JR.getStatic(FileAuthenticationTag, "f_EVAL_BODY_INCLUDE")
                            } else {
                                return JR.getStatic(FileAuthenticationTag, "f_SKIP_BODY")
                            }
                        } else {
                            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                                this.f_logUtil.putF_3("Role is not valid - Processing new login", this, this.f_tagStrings.f_DO_START_TAG)
                            }
                            this.f_pageContext.getOut_0().print_1(this.invalidRole_0())
                            if ((this.f_command.compareTo_1(GLOBALS2.f_PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return JR.getStatic(FileAuthenticationTag, "f_SKIP_BODY")
                            } else {
                                return JR.getStatic(FileAuthenticationTag, "f_EVAL_BODY_INCLUDE")
                            }
                        }
                    } else {
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                            this.f_logUtil.putF_3("Invalid Login", this, this.f_tagStrings.f_DO_START_TAG)
                        }
                        if (((((this.f_userName != JNull) && (this.f_userName.compareTo_1(StringUtil.getInstance_0().f_EMPTY_STRING) != 0)) && (this.f_password != JNull)) && (this.f_password.compareTo_1(StringUtil.getInstance_0().f_EMPTY_STRING) != 0))) {
                            this.f_pageContext.getOut_0().print_1("Sorry your username and/or password is invalid.<p>")
                        }
                    }
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                        l_stringBuffer := StringMaker().jinit_StringMaker_0()
                        l_stringBuffer.append_1("Major authentication error - userName: ")
                        l_stringBuffer.append_1(this.f_userName)
                        l_stringBuffer.append_1(" Password: ")
                        l_stringBuffer.append_1(this.f_password)
                        l_stringBuffer.append_1(" Command: ")
                        l_stringBuffer.append_1(this.f_command)
                        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_tagStrings.f_DO_START_TAG)
                    }
                    if ((this.f_command.compareTo_1(GLOBALS2.f_PROCESSBODYIFAUTHENTICATED) == 0)) {
                        return TagSupport.f_SKIP_BODY
                    } else {
                        return TagSupport.f_EVAL_BODY_INCLUDE
                    }
                }
            }
            return JR.getStatic(FileAuthenticationTag, "f_SKIP_BODY")
        } catch Any as jcaughtN78053e {
            jcaughtN78053 := JR.caught(jcaughtN78053e)
            if (JR.instanceOf(jcaughtN78053, "LicensingException")) {
                l_e := jcaughtN78053
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(FileAuthenticationTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN78053, "Exception")) {
                l_e := jcaughtN78053
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(FileAuthenticationTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN78053
            }
        }
    }
}


