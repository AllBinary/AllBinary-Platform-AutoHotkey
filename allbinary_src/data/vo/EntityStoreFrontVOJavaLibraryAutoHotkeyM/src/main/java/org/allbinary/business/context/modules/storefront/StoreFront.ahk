; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront

class StoreFront extends JObject {
    static jinterfaces := " StoreFrontInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_directory := JNull
    f_stringUtil := JNull
    f_abPathUtil := JNull
    f_name := JNull
    f_basketName := JNull
    f_homeHostName := JNull
    f_homeHostNamePath := JNull
    f_hostName := JNull
    f_hostNamePath := JNull
    f_testHomeHostName := JNull
    f_testHomeHostNamePath := JNull
    f_testHostName := JNull
    f_testHostNamePath := JNull
    f_imagePath := JNull
    f_staticPath := JNull
    f_categoryPath := JNull
    f_inventoryControl := JNull
    f_contextConfigurationInterface := JNull
    f_subStores := JNull
    f_tagLocation := JNull
    f_packageLocation := JNull
    f_ftp := JNull
    f_ftpPath := JNull
    f_ftpUserName := JNull
    f_ftpPassword := JNull
    f_testFtp := JNull
    f_testFtpPath := JNull
    f_testFtpUserName := JNull
    f_testFtpPassword := JNull
    f_timeCreated := JNull
    f_lastModified := JNull
    f_MINCHAR := 0
    f_MINSTORENAMELENGTH := 0
    f_MAXCHAR := 0
    f_EMPTY_STRING := JNull
    f_ONE_EMPTY_STRING_ARRAY := JNull
    static f_RESOURCES := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreFront")
            return
        StoreFront.f_RESOURCES := (" Resources" . AbPathData.getInstance_0().f_SEPARATOR)
    }

    initFields_StoreFront() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_directory := Directory.getInstance_0()
        this.f_stringUtil := StringUtil.getInstance_0()
        this.f_abPathUtil := AbPathUtil.getInstance_0()
        this.f_name := this.f_stringUtil.f_EMPTY_STRING
        this.f_basketName := this.f_stringUtil.f_EMPTY_STRING
        this.f_homeHostName := this.f_stringUtil.f_EMPTY_STRING
        this.f_homeHostNamePath := this.f_abPathUtil.f_NO_ABPATH
        this.f_hostName := this.f_stringUtil.f_EMPTY_STRING
        this.f_hostNamePath := this.f_abPathUtil.f_NO_ABPATH
        this.f_testHomeHostName := this.f_stringUtil.f_EMPTY_STRING
        this.f_testHomeHostNamePath := this.f_abPathUtil.f_NO_ABPATH
        this.f_testHostName := this.f_stringUtil.f_EMPTY_STRING
        this.f_testHostNamePath := this.f_abPathUtil.f_NO_ABPATH
        this.f_imagePath := this.f_abPathUtil.f_NO_ABPATH
        this.f_staticPath := this.f_abPathUtil.f_NO_ABPATH
        this.f_categoryPath := this.f_abPathUtil.f_NO_ABPATH
        this.f_inventoryControl := this.f_stringUtil.f_EMPTY_STRING
        this.f_subStores := this.f_stringUtil.f_EMPTY_STRING
        this.f_tagLocation := this.f_stringUtil.f_EMPTY_STRING
        this.f_packageLocation := this.f_stringUtil.f_EMPTY_STRING
        this.f_ftp := this.f_stringUtil.f_EMPTY_STRING
        this.f_ftpPath := this.f_abPathUtil.f_NO_ABPATH
        this.f_ftpUserName := this.f_stringUtil.f_EMPTY_STRING
        this.f_ftpPassword := this.f_stringUtil.f_EMPTY_STRING
        this.f_testFtp := this.f_stringUtil.f_EMPTY_STRING
        this.f_testFtpPath := this.f_abPathUtil.f_NO_ABPATH
        this.f_testFtpUserName := this.f_stringUtil.f_EMPTY_STRING
        this.f_testFtpPassword := this.f_stringUtil.f_EMPTY_STRING
        this.f_timeCreated := this.f_stringUtil.f_EMPTY_STRING
        this.f_lastModified := this.f_stringUtil.f_EMPTY_STRING
        this.f_MINCHAR := 0
        this.f_MINSTORENAMELENGTH := 1
        this.f_MAXCHAR := 255
        this.f_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_ONE_EMPTY_STRING_ARRAY := StringUtil.getInstance_0().f_ONE_EMPTY_STRING_ARRAY
    }
    jinit_StoreFront_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFront()
        this.f_contextConfigurationInterface := ContextConfiguration().jinit_ContextConfiguration_0()
        return this
    }
    jinit_StoreFront_1_HttpServletRequest(l_request) {
        this.jinit_JObject_0()
        this.initFields_StoreFront()
        this.getFormData_1(RequestParams().jinit_RequestParams_1(l_request).toHashMap_0())
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_EMAILLOGGING)) {
            this.f_logUtil.putF_3("TWB- needs update for adding and updating context configuration - currently defaults to admin context config", this, "StoreFront")
        }
        this.setContextConfigurationInterface_1(ContextConfigurationInterfaceFactory.getInstance_0().getInstance_1("Admin"))
        return this
    }
    jinit_StoreFront_1_HashMap(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_StoreFront()
        this.getFormData_1(l_hashMap)
        l_domDocumentString := l_hashMap.get_1(StoreFrontData.getInstance_0().f_CONFIGURATION)
        if ((l_domDocumentString == JNull)) {
            l_document := DomDocumentHelper.create_1(l_domDocumentString)
            this.setContextConfigurationInterface_1(ContextConfigurationInterfaceFactory.getInstance_0().getInstance_1(l_document))
        }
        return this
    }
    isColumn_1(l_columnName) {
        if (((l_columnName.compareTo_1(StoreFrontData.getInstance_0().f_NAME) == 0) || (l_columnName.compareTo_1(UserData.f_MAINEMAIL) == 0))) {
            return true
        } else {
            return false
        }
    }
    createPath_2(l_key, l_hashMap) {
        return AbPath().jinit_AbPath_2(this.create_3(this.f_EMPTY_STRING, l_key, l_hashMap), StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    createPath_3(l_append, l_key, l_hashMap) {
        return AbPath().jinit_AbPath_2(this.create_3(l_append, l_key, l_hashMap), StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    get_2(l_key, l_hashMap) {
        return this.create_3(this.f_EMPTY_STRING, l_key, l_hashMap)
    }
    create_3(l_append, l_key, l_hashMap) {
        l_path := l_hashMap.get_1(l_key)
        if (StringValidationUtil.getInstance_0().isEmpty_1(l_path)) {
            return this.f_EMPTY_STRING
        } else {
            if (this.isColumn_1(l_path)) {
                return (JR.str(l_hashMap.get_1(l_path)) . l_append)
            } else {
                return l_path
            }
        }
    }
    getFormData_1(l_storeHashMap) {
        l_storeFrontData := StoreFrontData.getInstance_0()
        this.f_name := l_storeHashMap.get_1(l_storeFrontData.f_NAME)
        this.f_basketName := l_storeHashMap.get_1(l_storeFrontData.f_NAME)
        this.f_homeHostName := l_storeHashMap.get_1(l_storeFrontData.f_HOMEHOSTNAME)
        this.f_homeHostNamePath := this.createPath_2(l_storeFrontData.f_HOMEHOSTNAMEPATH, l_storeHashMap)
        this.f_hostName := l_storeHashMap.get_1(l_storeFrontData.f_HOSTNAME)
        this.f_hostNamePath := this.createPath_2(l_storeFrontData.f_HOSTNAMEPATH, l_storeHashMap)
        this.f_testHomeHostName := l_storeHashMap.get_1(l_storeFrontData.f_TESTHOMEHOSTNAME)
        this.f_testHomeHostNamePath := this.createPath_2(l_storeFrontData.f_TESTHOMEHOSTNAMEPATH, l_storeHashMap)
        this.f_testHostName := l_storeHashMap.get_1(l_storeFrontData.f_TESTHOSTNAME)
        this.f_testHostNamePath := this.createPath_2(l_storeFrontData.f_TESTHOSTNAMEPATH, l_storeHashMap)
        this.f_imagePath := this.createPath_3(StoreFront.f_RESOURCES, l_storeFrontData.f_IMAGEPATH, l_storeHashMap)
        this.f_staticPath := this.createPath_3((" Products" . AbPathData.getInstance_0().f_SEPARATOR), l_storeFrontData.f_STATICPATH, l_storeHashMap)
        this.f_categoryPath := this.createPath_3(StoreFront.f_RESOURCES, l_storeFrontData.f_CATEGORYPATH, l_storeHashMap)
        this.f_inventoryControl := l_storeHashMap.get_1(l_storeFrontData.f_INVENTORYCONTROL)
        this.f_subStores := l_storeHashMap.get_1(l_storeFrontData.f_SUBSTORES)
        this.f_tagLocation := l_storeHashMap.get_1(l_storeFrontData.f_TAGLOCATION)
        this.f_packageLocation := l_storeHashMap.get_1(l_storeFrontData.f_PACKAGELOCATION)
        this.f_ftp := l_storeHashMap.get_1(l_storeFrontData.f_FTP)
        this.f_ftpPath := this.createPath_2(l_storeFrontData.f_FTPPATH, l_storeHashMap)
        this.f_ftpUserName := l_storeHashMap.get_1(l_storeFrontData.f_FTPUSERNAME)
        this.f_ftpPassword := l_storeHashMap.get_1(l_storeFrontData.f_FTPPASSWORD)
        this.f_testFtp := l_storeHashMap.get_1(l_storeFrontData.f_TESTFTP)
        this.f_testFtpPath := this.createPath_2(l_storeFrontData.f_TESTFTPPATH, l_storeHashMap)
        this.f_testFtpUserName := l_storeHashMap.get_1(l_storeFrontData.f_TESTFTPUSERNAME)
        this.f_testFtpPassword := l_storeHashMap.get_1(l_storeFrontData.f_TESTFTPPASSWORD)
        this.f_timeCreated := l_storeHashMap.get_1(EntryData.getInstance_0().f_TIMECREATED)
        this.f_lastModified := l_storeHashMap.get_1(EntryData.getInstance_0().f_LASTMODIFIED)
    }
    isNameValid_0() {
        if ((!StringValidationUtil.getInstance_0().isValidRequired_3(this.f_name, this.f_MINSTORENAMELENGTH, this.f_MAXCHAR))) {
            return false
        } else {
            l_isEscapedCharactersContained := false
            l_storeNameEscaped := StringEscapeUtils.escapeHtml3_1(this.f_name)
            if ((this.f_name.compareTo_1(l_storeNameEscaped) != 0)) {
                l_isEscapedCharactersContained := true
            }
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            l_isSpacesContained := false
            if (l_stringValidationUtil.containsSpaces_1(this.f_name)) {
                l_isSpacesContained := true
            }
            if ((l_isSpacesContained || l_isEscapedCharactersContained)) {
                l_hashMap := SpecialCharacterUtil.getHashMap_0()
                l_hashMap.put_2([CommonSeps.getInstance_0().f_SPACE], this.f_ONE_EMPTY_STRING_ARRAY)
                this.f_name := Replace().jinit_Replace_1(l_hashMap).all_1(this.f_name)
            }
        }
        return true
    }
    isValid_0() {
        l_valid := true
        l_valid := this.isNameValid_0()
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_basketName, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_homeHostName, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_homeHostNamePath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_hostName, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_hostNamePath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testHomeHostName, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testHomeHostNamePath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testHostName, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testHostNamePath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_imagePath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_staticPath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_categoryPath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_inventoryControl, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_subStores, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_tagLocation, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_packageLocation, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_ftp, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_ftpPath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_ftpUserName, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_ftpPassword, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testFtp, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testFtpPath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testFtpUserName, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testFtpPassword, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_valid := false
        }
        if ((l_valid.booleanValue_0() == true)) {
            return true
        } else {
            return false
        }
    }
    nameValidationInfo_0() {
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if ((!l_stringValidationUtil.isValidRequired_3(this.f_name, this.f_MINCHAR, this.f_MAXCHAR))) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Name is invalid. Must be < ")
            l_stringBuffer.appendint_1(this.f_MAXCHAR)
            l_stringBuffer.append_1(" and > 0 characters.<br>")
            return l_stringBuffer.toString_0()
        }
        return this.f_EMPTY_STRING
    }
    validationInfo_0() {
        try {
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.nameValidationInfo_0())
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_basketName, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1("Basket name is invalid. Must be < ")
                l_stringBuffer.appendint_1(this.f_MAXCHAR)
                l_stringBuffer.append_1(" and > 0 characters.<br>")
            }
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_homeHostName, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1("Home host name is invalid. Must be < ")
                l_stringBuffer.appendint_1(this.f_MAXCHAR)
                l_stringBuffer.append_1(" and > 0 characters.<br>")
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_homeHostNamePath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1("Home host name path is invalid. Must be < ")
                l_stringBuffer.appendint_1(this.f_MAXCHAR)
                l_stringBuffer.append_1(" and > 0 characters.<br>")
            }
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_hostName, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1("Host name is invalid. Must be < ")
                l_stringBuffer.appendint_1(this.f_MAXCHAR)
                l_stringBuffer.append_1(" and > 0 characters.<br>")
            }
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_hostNamePath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1("Host name path is invalid. Must be < ")
                l_stringBuffer.appendint_1(this.f_MAXCHAR)
                l_stringBuffer.append_1(" and > 0 characters.<br>")
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testHomeHostName, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Test home host name is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testHomeHostNamePath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Test home host name path is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testHostName, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Test host name is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testHostNamePath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Test host name path is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_imagePath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Image path is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_staticPath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Static path is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_categoryPath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Category path is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_inventoryControl, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Inventory control is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_subStores, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Sub stores is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_tagLocation, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Tag location is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidRequired_3(this.f_packageLocation, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Package location is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_ftp, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Ftp is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_ftpPath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Ftp path is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_ftpUserName, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Ftp username is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_ftpPassword, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Ftp password is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testFtp, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Test ftp is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testFtpPath.toString_0(), this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Test ftp Path is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testFtpUserName, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Test ftp username is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            if ((!l_stringValidationUtil.isValidNotRequired_3(this.f_testFtpPassword, this.f_MINCHAR, this.f_MAXCHAR))) {
                l_stringBuffer.append_1((("Test ftp password is invalid. Must be < " . JR.str(this.f_MAXCHAR)) . " and > 0 characters.<br>"))
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN84165e {
            jcaughtN84165 := JR.caught(jcaughtN84165e)
            if (JR.instanceOf(jcaughtN84165, "Exception")) {
                l_e := jcaughtN84165
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN84165
            }
        }
    }
    getTestHtmlPath_0() {
        return (URLGLOBALS.getTestHtmlPath_0() + this.getCurrentHostNamePath_0())
    }
    getCurrentHostName_0() {
        l_location := this.f_EMPTY_STRING
        if (URLGLOBALS.isTestingMode_0()) {
            l_location := this.getTestHostName_0()
        } else {
            l_location := this.getHostName_0()
        }
        return l_location
    }
    getCurrentHostNamePath_0() {
        l_location := this.f_EMPTY_STRING
        if (URLGLOBALS.isTestingMode_0()) {
            l_location := this.getTestHostNamePath_0()
        } else {
            l_location := this.getHostNamePath_0()
        }
        return l_location
    }
    getCurrentHomeHostName_0() {
        l_location := this.f_EMPTY_STRING
        if (URLGLOBALS.isTestingMode_0()) {
            l_location := this.getTestHomeHostName_0()
        } else {
            l_location := this.getHomeHostName_0()
        }
        return l_location
    }
    getCurrentHomeHostNamePath_0() {
        l_location := this.f_EMPTY_STRING
        if (URLGLOBALS.isTestingMode_0()) {
            l_location := this.getTestHomeHostNamePath_0()
        } else {
            l_location := this.getHomeHostNamePath_0()
        }
        return l_location
    }
    getName_0() {
        return this.f_name
    }
    getBasketName_0() {
        return this.f_basketName
    }
    getHomeHostName_0() {
        return this.f_homeHostName
    }
    getHomeHostNamePath_0() {
        return this.f_homeHostNamePath.toString_0()
    }
    getHostName_0() {
        return this.f_hostName
    }
    getHostNamePath_0() {
        return this.f_hostNamePath.toString_0()
    }
    getTestHomeHostName_0() {
        return this.f_testHomeHostName
    }
    getTestHomeHostNamePath_0() {
        return this.f_testHomeHostNamePath.toString_0()
    }
    getTestHostName_0() {
        return this.f_testHostName
    }
    getTestHostNamePath_0() {
        return this.f_testHostNamePath.toString_0()
    }
    getStaticPath_0() {
        return this.f_staticPath.toString_0()
    }
    getCategoryPath_0() {
        return this.f_categoryPath.toString_0()
    }
    getInventoryControl_0() {
        return this.f_inventoryControl
    }
    getSubStores_0() {
        try {
            l_tokenizer := Tokenizer().jinit_Tokenizer_1(CommonSeps.getInstance_0().f_SEMICOLON)
            l_subStoreVector := l_tokenizer.getTokensFromString_2(this.f_subStores, BasicArrayListD().jinit_BasicArrayListD_0())
            return l_subStoreVector
        } catch Any as jcaughtN89072e {
            jcaughtN89072 := JR.caught(jcaughtN89072e)
            if (JR.instanceOf(jcaughtN89072, "Exception")) {
                l_e := jcaughtN89072
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN89072
            }
        }
    }
    getTagLocation_0() {
        return this.f_tagLocation
    }
    getPackageLocation_0() {
        return this.f_packageLocation
    }
    getFtp_0() {
        return this.f_ftp
    }
    getFtpUserName_0() {
        return this.f_ftpUserName
    }
    getFtpPassword_0() {
        return this.f_ftpPassword
    }
    getTestFtp_0() {
        return this.f_testFtp
    }
    getTestFtpUserName_0() {
        return this.f_testFtpUserName
    }
    getTestFtpPassword_0() {
        return this.f_testFtpPassword
    }
    getFtpPath_0() {
        return this.f_ftpPath.toString_0()
    }
    getTestFtpPath_0() {
        return this.f_testFtpPath.toString_0()
    }
    getTimeCreated_0() {
        return this.f_timeCreated
    }
    getLastModified_0() {
        return this.f_lastModified
    }
    setName_1(l_value) {
        this.f_name := l_value
    }
    setBasketName_1(l_value) {
        this.f_basketName := l_value
    }
    setHomeHostName_1(l_value) {
        this.f_homeHostName := l_value
    }
    setHomeHostNamePath_1(l_value) {
        this.f_homeHostNamePath := AbPath().jinit_AbPath_2(l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    setHostName_1(l_value) {
        this.f_hostName := l_value
    }
    setHostNamePath_1(l_value) {
        this.f_hostNamePath := AbPath().jinit_AbPath_2(l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    setTestHomeHostName_1(l_value) {
        this.f_testHomeHostName := l_value
    }
    setTestHomeHostNamePath_1(l_value) {
        this.f_testHomeHostNamePath := AbPath().jinit_AbPath_2(l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    setTestHostName_1(l_value) {
        this.f_testHostName := l_value
    }
    setTestHostNamePath_1(l_value) {
        this.f_testHostNamePath := AbPath().jinit_AbPath_2(l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    setImagePath_1(l_value) {
        this.f_imagePath := AbPath().jinit_AbPath_2(l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    setStaticPath_1(l_value) {
        this.f_staticPath := AbPath().jinit_AbPath_2(l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    setCategoryPath_1(l_value) {
        this.f_categoryPath := AbPath().jinit_AbPath_2(l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    setSubStores_1(l_value) {
        this.f_subStores := l_value
    }
    setTagLocation_1(l_value) {
        this.f_tagLocation := l_value
    }
    setPackageLocation_1(l_value) {
        this.f_packageLocation := l_value
    }
    setInventoryControl_1(l_value) {
        this.f_inventoryControl := l_value
    }
    getPackageLocation_1(l_value) {
        this.f_packageLocation := l_value
    }
    setFtp_1(l_value) {
        this.f_ftp := l_value
    }
    setFtpUserName_1(l_value) {
        this.f_ftpUserName := l_value
    }
    setFtpPassword_1(l_value) {
        this.f_ftpPassword := l_value
    }
    setTestFtp_1(l_value) {
        this.f_testFtp := l_value
    }
    setTestFtpUserName_1(l_value) {
        this.f_testFtpUserName := l_value
    }
    setTestFtpPassword_1(l_value) {
        this.f_testFtpPassword := l_value
    }
    setTimeCreated_1(l_value) {
        this.f_timeCreated := l_value
    }
    setLastModified_1(l_value) {
        this.f_lastModified := l_value
    }
    setFtpPath_1(l_value) {
        this.f_ftpPath := AbPath().jinit_AbPath_2(l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    setTestFtpPath_1(l_value) {
        this.f_testFtpPath := AbPath().jinit_AbPath_2(l_value, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    createDirectories_0() {
        l_storeAbPath := AbPath().jinit_AbPath_2((URLGLOBALS.getWebappPath_0() . JR.str(this.getCurrentHomeHostNamePath_0())), StringUtil.getInstance_0().f_EMPTY_STRING)
        if ((!this.f_directory.create_1(l_storeAbPath))) {
            return false
        }
        if ((!this.f_directory.create_1(AbPath().jinit_AbPath_2((l_storeAbPath + this.getCategoryPath_0()), StringUtil.getInstance_0().f_EMPTY_STRING)))) {
            return false
        }
        if ((!this.f_directory.create_1(AbPath().jinit_AbPath_2((l_storeAbPath + this.getStaticPath_0()), StringUtil.getInstance_0().f_EMPTY_STRING)))) {
            return false
        }
        return true
    }
    install_2(l_current, l_total) {
        try {
            if ((!this.createDirectories_0())) {
                throw JR.throwable(Exception().jinit_Exception_1("Unable to create store directories"))
            }
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
            l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
            l_viewPath := l_stringBuffer.toString_0()
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(l_viewPath)
            l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_INSTALLPATH)
            l_fromDirectoryAbPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(l_viewPath)
            l_stringBuffer.append_1("special")
            l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
            l_fromSpecialDirectoryAbPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(l_viewPath)
            l_stringBuffer.append_1(this.getName_0())
            l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
            l_toDirectoryAbPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
            if ((l_current == 0)) {
                if ((!this.f_directory.create_1(l_toDirectoryAbPath))) {
                    throw JR.throwable(Exception().jinit_Exception_1(("Unable to create store view directory: " . l_toDirectoryAbPath.toString_0())))
                }
            }
            l_viewTotal := JR.idiv((JR.i32(l_total * 85)), 100)
            l_installTotal := JR.idiv((JR.i32(l_total * 93)), 100)
            if ((l_current < l_viewTotal)) {
                l_file := AbFile.createAbFileFromAbPath_1(l_fromSpecialDirectoryAbPath)
                if (l_file.isDirectory_0()) {
                    l_halfViewTotal := JR.idiv(l_viewTotal, 2)
                    if ((l_current < l_halfViewTotal)) {
                        this.installViews_4(l_fromSpecialDirectoryAbPath, l_toDirectoryAbPath, l_current, l_halfViewTotal)
                    } else if ((l_current < l_viewTotal)) {
                        this.installViews_4(l_fromDirectoryAbPath, l_toDirectoryAbPath, JR.i32(l_current - l_halfViewTotal), JR.i32(l_viewTotal - l_halfViewTotal))
                    }
                } else {
                    this.installViews_4(l_fromDirectoryAbPath, l_toDirectoryAbPath, l_current, l_viewTotal)
                }
            } else if ((l_current < l_installTotal)) {
                this.installResources_3(l_fromDirectoryAbPath, JR.i32(l_current - l_viewTotal), JR.i32(l_installTotal - l_viewTotal))
            } else {
                this.installMedia_3(l_fromDirectoryAbPath, JR.i32(l_current - l_installTotal), JR.i32(l_total - l_installTotal))
            }
        } catch Any as jcaughtN92857e {
            jcaughtN92857 := JR.caught(jcaughtN92857e)
            if (JR.instanceOf(jcaughtN92857, "Exception")) {
                l_e := jcaughtN92857
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "install()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN92857
            }
        }
    }
    installViews_4(l_fromDirectoryAbPath, l_toDirectoryAbPath, l_current, l_total) {
        FileUtil.getInstance_0().copyDirectoryPortion_6(l_fromDirectoryAbPath, l_toDirectoryAbPath, true, false, l_current, l_total)
    }
    installResources_3(l_fromDirectoryAbPath, l_current, l_total) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_fromDirectoryAbPath.toString_0())
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_stringBuffer.append_1("Resources")
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_installCategoryAbPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        l_stringBuffer.append_1(this.getCurrentHomeHostNamePath_0())
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_stringBuffer.append_1(this.getCategoryPath_0())
        l_categoryAbPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
        FileUtil.getInstance_0().copyDirectoryPortion_6(l_installCategoryAbPath, l_categoryAbPath, true, false, l_current, l_total)
    }
    installMedia_3(l_fromDirectoryAbPath, l_current, l_total) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_fromDirectoryAbPath.toString_0())
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_TEMPLATEPATH)
        l_stringBuffer.append_1("images")
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_viewStoreImagesDirectoryAbPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
        l_storeAbPath := AbPath().jinit_AbPath_2((URLGLOBALS.getWebappPath_0() . JR.str(this.getCurrentHomeHostNamePath_0())), StringUtil.getInstance_0().f_EMPTY_STRING)
        FileUtil.getInstance_0().copyDirectoryPortion_6(l_viewStoreImagesDirectoryAbPath, l_storeAbPath, true, false, l_current, l_total)
    }
    toVector_0() {
        l_dataVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_dataVector.add_1(this.f_name)
        l_dataVector.add_1(this.f_homeHostName)
        l_dataVector.add_1(this.f_homeHostNamePath.toString_0())
        l_dataVector.add_1(this.f_hostName)
        l_dataVector.add_1(this.f_hostNamePath.toString_0())
        l_dataVector.add_1(this.f_testHomeHostName)
        l_dataVector.add_1(this.f_testHomeHostNamePath.toString_0())
        l_dataVector.add_1(this.f_testHostName)
        l_dataVector.add_1(this.f_testHostNamePath.toString_0())
        l_dataVector.add_1(this.f_imagePath.toString_0())
        l_dataVector.add_1(this.f_staticPath.toString_0())
        l_dataVector.add_1(this.f_categoryPath.toString_0())
        l_dataVector.add_1(this.f_inventoryControl)
        l_contextConfigurationDomDocumentMapping := ContextConfigurationDomDocumentMapping().jinit_ContextConfigurationDomDocumentMapping_1(this.getContextConfigurationInterface_0())
        l_dataVector.add_1(l_contextConfigurationDomDocumentMapping.toDomDocumentString_0())
        l_dataVector.add_1(this.f_subStores)
        l_dataVector.add_1(this.f_tagLocation)
        l_dataVector.add_1(this.f_packageLocation)
        l_dataVector.add_1(this.f_ftp)
        l_dataVector.add_1(this.f_ftpPath.toString_0())
        l_dataVector.add_1(this.f_ftpUserName)
        l_dataVector.add_1(this.f_ftpPassword)
        l_dataVector.add_1(this.f_testFtp)
        l_dataVector.add_1(this.f_testFtpPath.toString_0())
        l_dataVector.add_1(this.f_testFtpUserName)
        l_dataVector.add_1(this.f_testFtpPassword)
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_dataVector.add_1(l_time)
        l_dataVector.add_1(l_time)
        return l_dataVector
    }
    toHashMap_0() {
        l_storeFrontData := StoreFrontData.getInstance_0()
        l_dataHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_dataHashMap.put_2(l_storeFrontData.f_NAME, this.f_name)
        l_dataHashMap.put_2(l_storeFrontData.f_HOMEHOSTNAME, this.f_homeHostName)
        l_dataHashMap.put_2(l_storeFrontData.f_HOMEHOSTNAMEPATH, this.f_homeHostNamePath.toString_0())
        l_dataHashMap.put_2(l_storeFrontData.f_HOSTNAME, this.f_hostName)
        l_dataHashMap.put_2(l_storeFrontData.f_HOSTNAMEPATH, this.f_hostNamePath.toString_0())
        l_dataHashMap.put_2(l_storeFrontData.f_TESTHOMEHOSTNAME, this.f_testHomeHostName)
        l_dataHashMap.put_2(l_storeFrontData.f_TESTHOMEHOSTNAMEPATH, this.f_testHomeHostNamePath.toString_0())
        l_dataHashMap.put_2(l_storeFrontData.f_TESTHOSTNAME, this.f_testHostName)
        l_dataHashMap.put_2(l_storeFrontData.f_TESTHOSTNAMEPATH, this.f_testHostNamePath.toString_0())
        l_dataHashMap.put_2(l_storeFrontData.f_IMAGEPATH, this.f_imagePath.toString_0())
        l_dataHashMap.put_2(l_storeFrontData.f_STATICPATH, this.f_staticPath.toString_0())
        l_dataHashMap.put_2(l_storeFrontData.f_CATEGORYPATH, this.f_categoryPath.toString_0())
        l_dataHashMap.put_2(l_storeFrontData.f_INVENTORYCONTROL, this.f_inventoryControl)
        l_contextConfigurationDomDocumentMapping := ContextConfigurationDomDocumentMapping().jinit_ContextConfigurationDomDocumentMapping_1(this.getContextConfigurationInterface_0())
        l_dataHashMap.put_2(l_storeFrontData.f_CONFIGURATION, l_contextConfigurationDomDocumentMapping.toDomDocumentString_0())
        l_dataHashMap.put_2(l_storeFrontData.f_SUBSTORES, this.f_subStores)
        l_dataHashMap.put_2(l_storeFrontData.f_TAGLOCATION, this.f_tagLocation)
        l_dataHashMap.put_2(l_storeFrontData.f_PACKAGELOCATION, this.f_packageLocation)
        l_dataHashMap.put_2(l_storeFrontData.f_FTP, this.f_ftp)
        l_dataHashMap.put_2(l_storeFrontData.f_FTPPATH, this.f_ftpPath.toString_0())
        l_dataHashMap.put_2(l_storeFrontData.f_FTPUSERNAME, this.f_ftpUserName)
        l_dataHashMap.put_2(l_storeFrontData.f_FTPPASSWORD, this.f_ftpPassword)
        l_dataHashMap.put_2(l_storeFrontData.f_TESTFTP, this.f_testFtp)
        l_dataHashMap.put_2(l_storeFrontData.f_TESTFTPPATH, this.f_testFtpPath.toString_0())
        l_dataHashMap.put_2(l_storeFrontData.f_TESTFTPUSERNAME, this.f_testFtpUserName)
        l_dataHashMap.put_2(l_storeFrontData.f_TESTFTPPASSWORD, this.f_testFtpPassword)
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_dataHashMap.put_2(EntryData.getInstance_0().f_LASTMODIFIED, l_time)
        return l_dataHashMap
    }
    getKey_0() {
        return this.getName_0()
    }
    getContextConfigurationInterface_0() {
        return this.f_contextConfigurationInterface
    }
    setContextConfigurationInterface_1(l_contextConfigurationInterface) {
        this.f_contextConfigurationInterface := l_contextConfigurationInterface
    }
    jinit_StoreFront_1(a1) {
        if (JR.isA(a1, "HttpServletRequest"))
            return this.jinit_StoreFront_1_HttpServletRequest(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_StoreFront_1_HashMap(a1)
        return this.jinit_StoreFront_1_HttpServletRequest(a1)
    }
}


