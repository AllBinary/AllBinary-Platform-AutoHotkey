; Generated Code Do Not Modify
; package admin.tags

class AuthenticationTag extends CustomTagSupport {
    f_logUtil := JNull
    f_command := JNull
    f_userName := JNull
    f_password := JNull
    f_newPassword := JNull
    f_roles := JNull
    f_propertiesHashMap := JNull

    initFields_AuthenticationTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AuthenticationTag_0() {
        this.jinit_CustomTagSupport_0()
        this.initFields_AuthenticationTag()
        l_stringUtil := StringUtil.getInstance_0()
        this.f_userName := l_stringUtil.f_EMPTY_STRING
        this.f_password := l_stringUtil.f_EMPTY_STRING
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
    changePassword_0() {
        try {
            l_anyType := AuthenticationRequestHelperFactory().jinit_AuthenticationRequestHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("changePassword", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result.booleanValue_0()
        } catch Any as jcaughtN72236e {
            jcaughtN72236 := JR.caught(jcaughtN72236e)
            if (JR.instanceOf(jcaughtN72236, "LicensingException")) {
                l_e := jcaughtN72236
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN72236, "Exception")) {
                l_e := jcaughtN72236
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "changePassword()", l_e)
            }
            return false
            } else {
                throw jcaughtN72236
            }
        }
    }
    newPassword_0() {
        try {
            l_anyType := AuthenticationRequestHelperFactory().jinit_AuthenticationRequestHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("newPassword", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result.booleanValue_0()
        } catch Any as jcaughtN72743e {
            jcaughtN72743 := JR.caught(jcaughtN72743e)
            if (JR.instanceOf(jcaughtN72743, "LicensingException")) {
                l_e := jcaughtN72743
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN72743, "Exception")) {
                l_e := jcaughtN72743
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "newPassword()", l_e)
            }
            return false
            } else {
                throw jcaughtN72743
            }
        }
    }
    invalidateSession_0() {
        try {
            l_anyType := AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("invalidateSession", JNull)
            l_resultInteger := l_method.invoke_2(l_anyType, JNull)
            return l_resultInteger.intValue_0()
        } catch Any as jcaughtN73250e {
            jcaughtN73250 := JR.caught(jcaughtN73250e)
            if (JR.instanceOf(jcaughtN73250, "LicensingException")) {
                l_e := jcaughtN73250
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN73250, "Exception")) {
                l_e := jcaughtN73250
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "invalidateSession()", l_e)
            }
            return TagSupport.f_SKIP_BODY
            } else {
                throw jcaughtN73250
            }
        }
    }
    isSessionOld_0() {
        try {
            l_anyType := AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_method := l_helperClass.getMethod_2("isSessionOld", JNull)
            l_resultBoolean := l_method.invoke_2(l_anyType, JNull)
            return l_resultBoolean.booleanValue_0()
        } catch Any as jcaughtN73769e {
            jcaughtN73769 := JR.caught(jcaughtN73769e)
            if (JR.instanceOf(jcaughtN73769, "LicensingException")) {
                l_e := jcaughtN73769
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN73769, "Exception")) {
                l_e := jcaughtN73769
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isSessionOld()", l_e)
            }
            return false
            } else {
                throw jcaughtN73769
            }
        }
    }
    isRoleValid_0() {
        try {
            l_anyType := AuthenticationRequestHelperFactory().jinit_AuthenticationRequestHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_methodParams := [JR.getClass(this.f_userName), JR.getClass(this.f_password), JR.getClass(this.f_roles)]
            l_method := l_addressHelperClass.getMethod_2("isRoleValid", l_methodParams)
            l_methodArgs := [this.f_userName, this.f_password, this.f_roles]
            l_resultBoolean := l_method.invoke_2(l_anyType, l_methodArgs)
            return l_resultBoolean.booleanValue_0()
        } catch Any as jcaughtN74276e {
            jcaughtN74276 := JR.caught(jcaughtN74276e)
            if (JR.instanceOf(jcaughtN74276, "LicensingException")) {
                l_e := jcaughtN74276
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN74276, "Exception")) {
                l_e := jcaughtN74276
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isRoleValid()", l_e)
            }
            return false
            } else {
                throw jcaughtN74276
            }
        }
    }
    validRole_0() {
        try {
            l_anyType := AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("validRole", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN74961e {
            jcaughtN74961 := JR.caught(jcaughtN74961e)
            if (JR.instanceOf(jcaughtN74961, "LicensingException")) {
                l_e := jcaughtN74961
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN74961, "Exception")) {
                l_e := jcaughtN74961
            l_error := "Failed to set valid role"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "validRole()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN74961
            }
        }
    }
    invalidRole_0() {
        try {
            l_anyType := AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("invalidRole", JNull)
            l_result := l_method.invoke_2(l_anyType, JNull)
            return l_result
        } catch Any as jcaughtN75499e {
            jcaughtN75499 := JR.caught(jcaughtN75499e)
            if (JR.instanceOf(jcaughtN75499, "LicensingException")) {
                l_e := jcaughtN75499
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN75499, "Exception")) {
                l_e := jcaughtN75499
            l_error := "Failed to set role invalid"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "invalidRole()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75499
            }
        }
    }
    isAuthenticationSessionValid_0() {
        try {
            l_anyType := AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_methodParams := [JR.getClass(this.f_roles)]
            l_method := l_addressHelperClass.getMethod_2("isAuthenticationSessionValid", l_methodParams)
            l_methodArgs := [this.f_roles]
            l_resultBoolean := l_method.invoke_2(l_anyType, l_methodArgs)
            return l_resultBoolean.booleanValue_0()
        } catch Any as jcaughtN76037e {
            jcaughtN76037 := JR.caught(jcaughtN76037e)
            if (JR.instanceOf(jcaughtN76037, "LicensingException")) {
                l_e := jcaughtN76037
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN76037, "Exception")) {
                l_e := jcaughtN76037
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isAuthenticationSessionValid()", l_e)
            }
            return false
            } else {
                throw jcaughtN76037
            }
        }
    }
    processIfNewLogin_0() {
        try {
            l_anyType := AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_helperClass := JR.getClass(l_anyType)
            l_methodParams := [JR.getClass(this.f_userName), JR.getClass(this.f_password)]
            l_method := l_helperClass.getMethod_2("processIfNewLogin", l_methodParams)
            l_methodArgs := [this.f_userName, this.f_password]
            l_resultBoolean := l_method.invoke_2(l_anyType, l_methodArgs)
            return l_resultBoolean.booleanValue_0()
        } catch Any as jcaughtN76662e {
            jcaughtN76662 := JR.caught(jcaughtN76662e)
            if (JR.instanceOf(jcaughtN76662, "LicensingException")) {
                l_e := jcaughtN76662
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN76662, "Exception")) {
                l_e := jcaughtN76662
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "processIfNewLogin()", l_e)
            }
            return false
            } else {
                throw jcaughtN76662
            }
        }
    }
    processInvalidation_0() {
        try {
            l_anyType := AuthenticationHelperFactory().jinit_AuthenticationHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_addressHelperClass := JR.getClass(l_anyType)
            l_method := l_addressHelperClass.getMethod_2("processInvalidation", JNull)
            l_resultBoolean := l_method.invoke_2(l_anyType, JNull)
            return l_resultBoolean.booleanValue_0()
        } catch Any as jcaughtN77317e {
            jcaughtN77317 := JR.caught(jcaughtN77317e)
            if (JR.instanceOf(jcaughtN77317, "LicensingException")) {
                l_e := jcaughtN77317
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN77317, "Exception")) {
                l_e := jcaughtN77317
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isSetToInvalidate()", l_e)
            }
            return false
            } else {
                throw jcaughtN77317
            }
        }
    }
    doStartTag_0() {
        try {
            l_stringUtil := StringUtil.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                l_request := this.f_pageContext.getRequest_0()
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1(" Request URI: ")
                l_stringBuffer.append_1(l_request.getRequestURI_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_tagStrings.f_DO_START_TAG)
            }
            if ((this.f_command != JNull)) {
                this.f_propertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
                if ((this.f_command.compareTo_1(GLOBALS2.f_NEWPASSWORD) == 0)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                        this.f_logUtil.putF_3("New Password", this, this.f_tagStrings.f_DO_START_TAG)
                    }
                    if ((!this.newPassword_0())) {
                        this.f_pageContext.getOut_0().print_1("New Password Request Failed.<p/>")
                        return JR.getStatic(AuthenticationTag, "f_EVAL_BODY_INCLUDE")
                    } else {
                        this.f_pageContext.getOut_0().print_1("New Password Was Sent.<p/>")
                        return JR.getStatic(AuthenticationTag, "f_SKIP_BODY")
                    }
                } else if ((this.f_command.compareTo_1(GLOBALS2.f_CHANGEPASSWORD) == 0)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                        this.f_logUtil.putF_3("Change Password", this, this.f_tagStrings.f_DO_START_TAG)
                    }
                    if ((!this.changePassword_0())) {
                        this.f_pageContext.getOut_0().print_1("Password Change Attempt Failed.<p/>")
                        return JR.getStatic(AuthenticationTag, "f_EVAL_BODY_INCLUDE")
                    } else {
                        this.f_pageContext.getOut_0().print_1("Password Changed Successfully.<p/>")
                        return JR.getStatic(AuthenticationTag, "f_SKIP_BODY")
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
                                return JR.getStatic(AuthenticationTag, "f_EVAL_BODY_INCLUDE")
                            } else {
                                return JR.getStatic(AuthenticationTag, "f_SKIP_BODY")
                            }
                        } else {
                            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                                this.f_logUtil.putF_3("Role is not valid - Processing new login", this, this.f_tagStrings.f_DO_START_TAG)
                            }
                            this.f_pageContext.getOut_0().print_1(this.invalidRole_0())
                            if ((this.f_command.compareTo_1(GLOBALS2.f_PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return JR.getStatic(AuthenticationTag, "f_SKIP_BODY")
                            } else {
                                return JR.getStatic(AuthenticationTag, "f_EVAL_BODY_INCLUDE")
                            }
                        }
                    } else {
                        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                            this.f_logUtil.putF_3("Invalid Login", this, this.f_tagStrings.f_DO_START_TAG)
                        }
                        if (((((this.f_userName != JNull) && (this.f_userName.compareTo_1(l_stringUtil.f_EMPTY_STRING) != 0)) && (this.f_password != JNull)) && (this.f_password.compareTo_1(l_stringUtil.f_EMPTY_STRING) != 0))) {
                            this.f_pageContext.getOut_0().print_1("Sorry your username and/or password is invalid.<p/>")
                        }
                    }
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Major authentication error - userName: ").append_1(this.f_userName).append_1(" Password: ").append_1(this.f_password).append_1(" Command: ").append_1(this.f_command).toString_0(), this, this.f_tagStrings.f_DO_START_TAG)
                    }
                    if ((this.f_command.compareTo_1(GLOBALS2.f_PROCESSBODYIFAUTHENTICATED) == 0)) {
                        return TagSupport.f_SKIP_BODY
                    } else {
                        return TagSupport.f_EVAL_BODY_INCLUDE
                    }
                }
            }
            return JR.getStatic(AuthenticationTag, "f_SKIP_BODY")
        } catch Any as jcaughtN77824e {
            jcaughtN77824 := JR.caught(jcaughtN77824e)
            if (JR.instanceOf(jcaughtN77824, "LicensingException")) {
                l_e := jcaughtN77824
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(AuthenticationTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN77824, "Exception")) {
                l_e := jcaughtN77824
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(AuthenticationTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN77824
            }
        }
    }
}


