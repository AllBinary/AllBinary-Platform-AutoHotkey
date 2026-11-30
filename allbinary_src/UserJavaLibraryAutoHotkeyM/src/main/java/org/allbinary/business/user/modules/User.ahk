; Generated Code Do Not Modify
; package org.allbinary.business.user.modules

class User extends JObject {
    static jinterfaces := " UserInterface "
    f_logUtil := JNull
    f_userName := JNull
    f_prefixName := JNull
    f_firstName := JNull
    f_lastName := JNull
    f_middleName := JNull
    f_suffixName := JNull
    f_company := JNull
    f_positionAtCompany := JNull
    f_mainEmail := JNull
    f_secondaryEmail := JNull
    f_homePhone := JNull
    f_cellPhone := JNull
    f_workPhone := JNull
    f_otherContact := JNull
    f_electronicDevice := JNull
    f_fax := JNull
    f_role := JNull
    f_encryption := JNull
    f_secret := JNull
    f_password := JNull
    f_enable := JNull
    f_permissions := JNull
    f_userConfigurationInterface := JNull

    initFields_User() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_User_0() {
        this.jinit_JObject_0()
        this.initFields_User()
        this.f_userConfigurationInterface := UserConfigurationInterfaceFactory.getInstance_0()
        this.f_password := Password().jinit_Password_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        return this
    }
    jinit_User_1_HttpServletRequest(l_request) {
        this.jinit_JObject_0()
        this.initFields_User()
        this.getFormData_1(RequestParams().jinit_RequestParams_1(l_request).toHashMap_0())
        this.f_userConfigurationInterface := UserConfigurationInterfaceFactory.getInstance_1(this.getRole_0())
        return this
    }
    jinit_User_1_HashMap(l_userHashMap) {
        this.jinit_JObject_0()
        this.initFields_User()
        this.getFormData_1(l_userHashMap)
        this.f_userConfigurationInterface := UserConfigurationInterfaceFactory.getInstance_1(this.getRole_0())
        return this
    }
    getFormData_1(l_userHashMap) {
        this.f_userName := UserName().jinit_UserName_1(l_userHashMap).get_0()
        l_stringUtil := StringUtil.getInstance_0()
        l_passwordString := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_PASSWORD))
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if ((l_stringValidationUtil.isEmpty_1(this.f_userName) && l_stringValidationUtil.isEmpty_1(l_passwordString))) {
            this.f_userName := l_stringUtil.getNonNull_1(l_userHashMap.get_1(WeblisketSessionData.f_REMOVABLEUSERNAME))
            l_passwordString := l_stringUtil.getNonNull_1(l_userHashMap.get_1(WeblisketSessionData.f_REMOVABLEPASSWORD))
        }
        l_encryption := l_stringUtil.getNonNull_1(l_userHashMap.get_1(EntryData.getInstance_0().f_ENCRYPTION))
        l_secret := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_SECRET))
        this.f_password := Password().jinit_Password_1(l_passwordString)
        this.f_prefixName := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_PREFIXNAME))
        this.f_firstName := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_FIRSTNAME))
        this.f_lastName := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_LASTNAME))
        this.f_middleName := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_MIDDLENAME))
        this.f_suffixName := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_SUFFIXNAME))
        this.f_company := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_COMPANY))
        this.f_positionAtCompany := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_POSITIONATCOMPANY))
        this.f_mainEmail := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_MAINEMAIL))
        this.f_secondaryEmail := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_SECONDARYEMAIL))
        this.f_homePhone := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_HOMEPHONE))
        this.f_cellPhone := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_CELLPHONE))
        this.f_workPhone := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_WORKPHONE))
        this.f_otherContact := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_OTHERCONTACT))
        this.f_electronicDevice := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_ELECTRONICDEVICE))
        this.f_fax := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_FAX))
        this.f_role := UserRoleB.getRole_1(l_userHashMap.get_1(UserRoleData.f_NAME.toString_0()))
        this.f_permissions := l_stringUtil.getNonNull_1(l_userHashMap.get_1(UserData.f_PERMISSIONS))
        if (((!l_stringValidationUtil.isEmpty_1(this.f_permissions)) && (this.f_permissions.compareTo_1(StoreFrontData.getInstance_0().f_NAME) == 0))) {
            this.f_permissions := l_stringUtil.getNonNull_1(l_userHashMap.get_1(StoreFrontData.getInstance_0().f_NAME))
        } else if ((this.f_permissions == JNull)) {
            this.f_permissions := "No Permissions"
        }
        this.f_enable := l_stringUtil.getNonNull_1(l_userHashMap.get_1(EntryData.getInstance_0().f_ENABLE))
    }
    isValid_0() {
        try {
            l_valid := true
            if ((!UserName.getInstance_0().isValid_1(this.f_userName).booleanValue_0())) {
                l_valid := false
            }
            if ((!this.f_password.isValid_0().booleanValue_0())) {
                l_valid := false
            }
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_firstName, 1, UserData.f_MAXLEN))) {
                l_valid := false
            }
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_lastName, 1, UserData.f_MAXLEN))) {
                l_valid := false
            }
            if (((!l_stringValidationUtil.isValidRequired_3(this.f_mainEmail, 1, UserData.f_MAXLEN)) || (this.f_mainEmail.indexOf_1("@") == JR.i32(-(1))))) {
                l_valid := false
            }
            return l_valid
        } catch Any as jcaughtN79453e {
            jcaughtN79453 := JR.caught(jcaughtN79453e)
            if (JR.instanceOf(jcaughtN79453, "Exception")) {
                l_e := jcaughtN79453
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VALIDATIONERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4("Failed to validate form", this, l_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN79453
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(UserName.getValidationInfo_1(this.f_userName))
            l_stringBuffer.append_1(this.f_password.getValidationInfo_0())
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_firstName, 1, UserData.f_MAXLEN))) {
                l_stringBuffer.append_1("Please enter a valid First Name.<br />")
            }
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_lastName, 1, UserData.f_MAXLEN))) {
                l_stringBuffer.append_1("Please enter a valid Last Name.<br />")
            }
            if (((!l_stringValidationUtil.isValidRequired_3(this.f_mainEmail, 1, UserData.f_MAXLEN)) || (this.f_mainEmail.indexOf_1("@") == JR.i32(-(1))))) {
                l_stringBuffer.append_1("Please enter a valid email address.<br />")
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN80333e {
            jcaughtN80333 := JR.caught(jcaughtN80333e)
            if (JR.instanceOf(jcaughtN80333, "Exception")) {
                l_e := jcaughtN80333
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN80333
            }
        }
    }
    setUserName_1(l_value) {
        this.f_userName := l_value
    }
    setPrefixName_1(l_value) {
        this.f_prefixName := l_value
    }
    setFirstName_1(l_value) {
        this.f_firstName := l_value
    }
    setLastName_1(l_value) {
        this.f_lastName := l_value
    }
    setMiddleName_1(l_value) {
        this.f_middleName := l_value
    }
    setSuffixName_1(l_value) {
        this.f_suffixName := l_value
    }
    setCompany_1(l_value) {
        this.f_company := l_value
    }
    setPositionAtCompany_1(l_value) {
        this.f_positionAtCompany := l_value
    }
    setMainEmail_1(l_value) {
        this.f_mainEmail := l_value
    }
    setSecondaryEmail_1(l_value) {
        this.f_secondaryEmail := l_value
    }
    setHomePhone_1(l_value) {
        this.f_homePhone := l_value
    }
    setCellPhone_1(l_value) {
        this.f_cellPhone := l_value
    }
    setWorkPhone_1(l_value) {
        this.f_workPhone := l_value
    }
    setOtherContact_1(l_value) {
        this.f_otherContact := l_value
    }
    setElectronicContact_1(l_value) {
        this.f_electronicDevice := l_value
    }
    setFax_1(l_value) {
        this.f_fax := l_value
    }
    setRole_1(l_role) {
        this.f_role := l_role
    }
    setPermissions_1(l_value) {
        this.f_permissions := l_value
    }
    setEncryption_1(l_value) {
        this.f_encryption := l_value
    }
    setSecret_1(l_value) {
        this.f_secret := l_value
    }
    setPassword_1(l_value) {
        this.f_password.set_1(l_value)
    }
    enable_0() {
        this.setEnable_1("Yes")
    }
    disable_0() {
        this.setEnable_1("No")
    }
    setEnable_1(l_enable) {
        this.f_enable := l_enable
    }
    getUserName_0() {
        return this.f_userName
    }
    getPrefixName_0() {
        return this.f_prefixName
    }
    getFirstName_0() {
        return this.f_firstName
    }
    getLastName_0() {
        return this.f_lastName
    }
    getMiddleName_0() {
        return this.f_middleName
    }
    getSuffixName_0() {
        return this.f_suffixName
    }
    getCompany_0() {
        return this.f_company
    }
    getPositionAtCompany_0() {
        return this.f_positionAtCompany
    }
    getMainEmail_0() {
        return this.f_mainEmail
    }
    getSecondaryEmail_0() {
        return this.f_secondaryEmail
    }
    getHomePhone_0() {
        return this.f_homePhone
    }
    getCellPhone_0() {
        return this.f_cellPhone
    }
    getWorkPhone_0() {
        return this.f_workPhone
    }
    getOtherContact_0() {
        return this.f_otherContact
    }
    getElectronicContact_0() {
        return this.f_electronicDevice
    }
    getFax_0() {
        return this.f_fax
    }
    getRole_0() {
        return this.f_role
    }
    getPermissions_0() {
        return this.f_permissions
    }
    getEncryption_0() {
        return this.f_encryption
    }
    getSecret_0() {
        return this.f_secret
    }
    getPassword_0() {
        return this.f_password.get_0()
    }
    toVector_0() {
        l_values := BasicArrayListD().jinit_BasicArrayListD_0()
        l_values.add_1(this.f_userName)
        l_values.add_1(this.f_prefixName)
        l_values.add_1(this.f_firstName)
        l_values.add_1(this.f_lastName)
        l_values.add_1(this.f_middleName)
        l_values.add_1(this.f_suffixName)
        l_values.add_1(this.f_company)
        l_values.add_1(this.f_positionAtCompany)
        l_values.add_1(this.f_mainEmail)
        l_values.add_1(this.f_secondaryEmail)
        l_values.add_1(this.f_homePhone)
        l_values.add_1(this.f_cellPhone)
        l_values.add_1(this.f_workPhone)
        l_values.add_1(this.f_otherContact)
        l_values.add_1(this.f_electronicDevice)
        l_values.add_1(this.f_fax)
        l_values.add_1(this.getRole_0().toString_0())
        l_userConfigurationDomDocumentMapping := UserConfigurationDomDocumentMapping().jinit_UserConfigurationDomDocumentMapping_1(this.getUserConfigurationInterface_0())
        l_values.add_1(l_userConfigurationDomDocumentMapping.toDomDocumentString_0())
        l_values.add_1(this.f_permissions)
        l_values.addAllList_1(this.f_password.toVector_1(this.f_secret))
        l_values.add_1(this.f_enable)
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_values.add_1(l_time)
        l_values.add_1(l_time)
        return l_values
    }
    toHashMap_0() {
        l_values := StdUtil.getInstance_0().createHashMap_0()
        l_values.put_2(UserData.f_USERNAME, this.f_userName)
        l_values.put_2(UserData.f_PREFIXNAME, this.f_prefixName)
        l_values.put_2(UserData.f_FIRSTNAME, this.f_firstName)
        l_values.put_2(UserData.f_LASTNAME, this.f_lastName)
        l_values.put_2(UserData.f_MIDDLENAME, this.f_middleName)
        l_values.put_2(UserData.f_SUFFIXNAME, this.f_suffixName)
        l_values.put_2(UserData.f_COMPANY, this.f_company)
        l_values.put_2(UserData.f_POSITIONATCOMPANY, this.f_positionAtCompany)
        l_values.put_2(UserData.f_MAINEMAIL, this.f_mainEmail)
        l_values.put_2(UserData.f_SECONDARYEMAIL, this.f_secondaryEmail)
        l_values.put_2(UserData.f_HOMEPHONE, this.f_homePhone)
        l_values.put_2(UserData.f_CELLPHONE, this.f_cellPhone)
        l_values.put_2(UserData.f_WORKPHONE, this.f_workPhone)
        l_values.put_2(UserData.f_OTHERCONTACT, this.f_otherContact)
        l_values.put_2(UserData.f_ELECTRONICDEVICE, this.f_electronicDevice)
        l_values.put_2(UserData.f_FAX, this.f_fax)
        if ((this.getRole_0() != JNull)) {
            l_values.put_2(UserRoleData.f_NAME.toString_0(), this.getRole_0().toString_0())
        }
        l_userConfigurationDomDocumentMapping := UserConfigurationDomDocumentMapping().jinit_UserConfigurationDomDocumentMapping_1(this.getUserConfigurationInterface_0())
        l_values.put_2(UserData.f_CONFIGURATION, l_userConfigurationDomDocumentMapping.toDomDocumentString_0())
        l_values.put_2(UserData.f_PERMISSIONS, this.f_permissions)
        l_values.putAll_1(this.f_password.toHashMap_1(this.f_secret))
        l_values.put_2(EntryData.getInstance_0().f_ENABLE, this.f_enable)
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_values.put_2(EntryData.getInstance_0().f_LASTMODIFIED, l_time)
        return l_values
    }
    toPasswordHashMap_0() {
        return this.f_password.toHashMap_1(this.f_secret)
    }
    validateSession_1(l_weblisketSession) {
        l_weblisketSession.setAuthenticated_0()
        l_weblisketSession.setRole_1(this.getRole_0())
        l_weblisketSession.setUserName_1(this.getUserName_0())
    }
    updateSession_1(l_weblisketSession) {
    }
    isSessionValid_0() {
        return true
    }
    getKey_0() {
        return this.f_userName
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    getUserConfigurationInterface_0() {
        return this.f_userConfigurationInterface
    }
    setUserConfigurationInterface_1(l_userConfigurationInterface) {
        this.f_userConfigurationInterface := l_userConfigurationInterface
    }
    jinit_User_1(a1) {
        if (JR.isA(a1, "HttpServletRequest"))
            return this.jinit_User_1_HttpServletRequest(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_User_1_HashMap(a1)
        return this.jinit_User_1_HttpServletRequest(a1)
    }
}


