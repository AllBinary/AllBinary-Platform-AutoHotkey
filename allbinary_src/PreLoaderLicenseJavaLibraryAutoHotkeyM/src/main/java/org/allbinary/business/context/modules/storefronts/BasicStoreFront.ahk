; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefronts

class BasicStoreFront extends JObject {
    static jinterfaces := " BasicStoreFrontInterface "
    f_name := JNull
    f_userName := JNull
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

    initFields_BasicStoreFront() {
    }
    jinit_BasicStoreFront_0() {
        this.jinit_JObject_0()
        this.initFields_BasicStoreFront()
        return this
    }
    jinit_BasicStoreFront_1(l_storeHashMap) {
        this.jinit_JObject_0()
        this.initFields_BasicStoreFront()
        l_storeFrontData := StoreFrontData.getInstance_0()
        this.f_name := l_storeHashMap.get_1(l_storeFrontData.f_NAME)
        this.f_userName := l_storeHashMap.get_1(UserData.f_USERNAME)
        this.f_basketName := l_storeHashMap.get_1(l_storeFrontData.f_NAME)
        this.f_homeHostName := l_storeHashMap.get_1(l_storeFrontData.f_HOMEHOSTNAME)
        this.f_homeHostNamePath := l_storeHashMap.get_1(l_storeFrontData.f_HOMEHOSTNAMEPATH)
        this.f_hostName := l_storeHashMap.get_1(l_storeFrontData.f_HOSTNAME)
        this.f_hostNamePath := l_storeHashMap.get_1(l_storeFrontData.f_HOSTNAMEPATH)
        this.f_testHomeHostName := l_storeHashMap.get_1(l_storeFrontData.f_TESTHOMEHOSTNAME)
        this.f_testHomeHostNamePath := l_storeHashMap.get_1(l_storeFrontData.f_TESTHOMEHOSTNAMEPATH)
        this.f_testHostName := l_storeHashMap.get_1(l_storeFrontData.f_TESTHOSTNAME)
        this.f_testHostNamePath := l_storeHashMap.get_1(l_storeFrontData.f_TESTHOSTNAMEPATH)
        this.f_imagePath := l_storeHashMap.get_1(l_storeFrontData.f_IMAGEPATH)
        this.f_staticPath := l_storeHashMap.get_1(l_storeFrontData.f_STATICPATH)
        this.f_categoryPath := l_storeHashMap.get_1(l_storeFrontData.f_CATEGORYPATH)
        this.f_inventoryControl := l_storeHashMap.get_1(l_storeFrontData.f_INVENTORYCONTROL)
        this.f_subStores := l_storeHashMap.get_1(l_storeFrontData.f_SUBSTORES)
        this.f_tagLocation := l_storeHashMap.get_1(l_storeFrontData.f_TAGLOCATION)
        this.f_packageLocation := l_storeHashMap.get_1(l_storeFrontData.f_PACKAGELOCATION)
        this.f_ftp := l_storeHashMap.get_1(l_storeFrontData.f_FTP)
        this.f_ftpPath := l_storeHashMap.get_1(l_storeFrontData.f_FTPPATH)
        this.f_ftpUserName := l_storeHashMap.get_1(l_storeFrontData.f_FTPUSERNAME)
        this.f_ftpPassword := l_storeHashMap.get_1(l_storeFrontData.f_FTPPASSWORD)
        this.f_testFtp := l_storeHashMap.get_1(l_storeFrontData.f_TESTFTP)
        this.f_testFtpPath := l_storeHashMap.get_1(l_storeFrontData.f_TESTFTPPATH)
        this.f_testFtpUserName := l_storeHashMap.get_1(l_storeFrontData.f_TESTFTPUSERNAME)
        this.f_testFtpPassword := l_storeHashMap.get_1(l_storeFrontData.f_TESTFTPPASSWORD)
        this.f_timeCreated := l_storeHashMap.get_1(EntryData.getInstance_0().f_TIMECREATED)
        this.f_lastModified := l_storeHashMap.get_1(EntryData.getInstance_0().f_LASTMODIFIED)
        return this
    }
    getTestHtmlPath_0() {
        return (URLGLOBALS.getTestHtmlPath_0() + this.getCurrentHostNamePath_0())
    }
    getCurrentHostName_0() {
        l_location := JNull
        if (URLGLOBALS.isTestingMode_0()) {
            l_location := this.getTestHostName_0()
        } else {
            l_location := this.getHostName_0()
        }
        return l_location
    }
    getCurrentHostNamePath_0() {
        l_location := JNull
        if (URLGLOBALS.isTestingMode_0()) {
            l_location := this.getTestHostNamePath_0()
        } else {
            l_location := this.getHostNamePath_0()
        }
        return l_location
    }
    getCurrentHomeHostName_0() {
        l_location := JNull
        if (URLGLOBALS.isTestingMode_0()) {
            l_location := this.getTestHomeHostName_0()
        } else {
            l_location := this.getHomeHostName_0()
        }
        return l_location
    }
    getCurrentHomeHostNamePath_0() {
        l_location := JNull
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
    getUserName_0() {
        return this.f_userName
    }
    getBasketName_0() {
        return this.f_basketName
    }
    getHomeHostName_0() {
        return this.f_homeHostName
    }
    getHomeHostNamePath_0() {
        return this.f_homeHostNamePath
    }
    getHostName_0() {
        return this.f_hostName
    }
    getHostNamePath_0() {
        return this.f_hostNamePath
    }
    getTestHomeHostName_0() {
        return this.f_testHomeHostName
    }
    getTestHomeHostNamePath_0() {
        return this.f_testHomeHostNamePath
    }
    getTestHostName_0() {
        return this.f_testHostName
    }
    getTestHostNamePath_0() {
        return this.f_testHostNamePath
    }
    getStaticPath_0() {
        return this.f_staticPath
    }
    getCategoryPath_0() {
        return this.f_categoryPath
    }
    getInventoryControl_0() {
        return this.f_inventoryControl
    }
    getSubStores_0() {
        try {
            l_tokenizer := Tokenizer().jinit_Tokenizer_1(CommonSeps.getInstance_0().f_SEMICOLON)
            l_subStoreVector := l_tokenizer.getTokensFromString_2(this.f_subStores, BasicArrayListD().jinit_BasicArrayListD_0())
            return l_subStoreVector
        } catch Any as jcaughtN72340e {
            jcaughtN72340 := JR.caught(jcaughtN72340e)
            if (JR.instanceOf(jcaughtN72340, "Exception")) {
                l_e := jcaughtN72340
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN72340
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
        return this.f_ftpPath
    }
    getTestFtpPath_0() {
        return this.f_testFtpPath
    }
    getTimeCreated_0() {
        return this.f_timeCreated
    }
    getLastModified_0() {
        return this.f_lastModified
    }
}


