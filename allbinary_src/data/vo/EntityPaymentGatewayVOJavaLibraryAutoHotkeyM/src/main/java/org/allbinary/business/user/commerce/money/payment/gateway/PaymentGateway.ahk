; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway

class PaymentGateway extends JObject {
    static jinterfaces := " PaymentGatewayInterface "
    f_storeName := JNull
    f_name := JNull
    f_enable := JNull
    f_paymentMethod := JNull
    f_mode := JNull
    f_testProtocol := JNull
    f_testServer := JNull
    f_testPort := JNull
    f_testPath := JNull
    f_serverProtocol := JNull
    f_server := JNull
    f_serverPort := JNull
    f_serverPath := JNull
    f_timeout := JNull
    f_userName := JNull
    f_password := JNull
    f_proxyProtocol := JNull
    f_proxyServer := JNull
    f_proxyPort := JNull
    f_proxyPath := JNull
    f_proxyUserName := JNull
    f_proxyPassword := JNull
    f_proxyTimeout := JNull
    f_special1 := JNull
    f_special2 := JNull
    f_special3 := JNull
    f_special4 := JNull
    f_special5 := JNull
    f_special6 := JNull
    f_special7 := JNull
    f_special8 := JNull
    f_special9 := JNull
    f_lastModified := JNull
    f_timeEntered := JNull

    initFields_PaymentGateway() {
    }
    jinit_PaymentGateway_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_PaymentGateway()
        this.getFormData_1(l_hashMap)
        return this
    }
    getFormData_1(l_hashMap) {
        l_stringUtil := StringUtil.getInstance_0()
        l_empty := l_stringUtil.f_EMPTY_STRING
        this.f_storeName := l_hashMap.get_1(StoreFrontData.getInstance_0().f_NAME.toString_0())
        this.f_name := l_hashMap.get_1(PaymentGatewayData.f_NAME.toString_0())
        this.f_enable := l_stringUtil.getNonNull_1(l_hashMap.get_1(EntryData.getInstance_0().f_ENABLE.toString_0()))
        this.f_paymentMethod := l_stringUtil.getNonNull_1(l_hashMap.get_1(PaymentData.f_METHOD.toString_0()))
        this.f_mode := l_stringUtil.getNonNull_1(l_hashMap.get_1(PaymentGatewayData.f_MODE.toString_0()))
        this.f_testProtocol := l_stringUtil.getNonNull_1(l_hashMap.get_1(PaymentGatewayData.f_TESTPROTOCOL.toString_0()))
        this.f_testServer := l_stringUtil.getNonNull_1(l_hashMap.get_1(PaymentGatewayData.f_TESTSERVER.toString_0()))
        this.f_testPort := l_stringUtil.getNonNull_1(l_hashMap.get_1(PaymentGatewayData.f_TESTPORT.toString_0()))
        this.f_testPath := l_hashMap.get_1(PaymentGatewayData.f_TESTPATH.toString_0())
        if ((this.f_testPath == JNull)) {
            this.f_testPath := l_empty
        }
        this.f_serverProtocol := l_hashMap.get_1(PaymentGatewayData.f_SERVERPROTOCOL.toString_0())
        if ((this.f_serverProtocol == JNull)) {
            this.f_serverProtocol := l_empty
        }
        this.f_server := l_hashMap.get_1(PaymentGatewayData.f_SERVER.toString_0())
        if ((this.f_server == JNull)) {
            this.f_server := l_empty
        }
        this.f_serverPort := l_hashMap.get_1(PaymentGatewayData.f_SERVERPORT.toString_0())
        if ((this.f_serverPort == JNull)) {
            this.f_serverPort := l_empty
        }
        this.f_serverPath := l_hashMap.get_1(PaymentGatewayData.f_SERVERPATH.toString_0())
        if ((this.f_serverPath == JNull)) {
            this.f_serverPath := l_empty
        }
        this.f_userName := l_hashMap.get_1(UserData.f_USERNAME.toString_0())
        if ((this.f_userName == JNull)) {
            this.f_userName := l_empty
        }
        this.f_password := l_hashMap.get_1(UserData.f_PASSWORD.toString_0())
        if ((this.f_password == JNull)) {
            this.f_password := l_empty
        }
        this.f_timeout := l_hashMap.get_1(PaymentGatewayData.f_TIMEOUT.toString_0())
        if ((this.f_timeout == JNull)) {
            this.f_timeout := l_empty
        }
        this.f_proxyProtocol := l_hashMap.get_1(PaymentGatewayData.f_PROXYPROTOCOL.toString_0())
        if ((this.f_proxyProtocol == JNull)) {
            this.f_proxyProtocol := l_empty
        }
        this.f_proxyServer := l_hashMap.get_1(PaymentGatewayData.f_PROXYSERVER.toString_0())
        if ((this.f_proxyServer == JNull)) {
            this.f_proxyServer := l_empty
        }
        this.f_proxyPort := l_hashMap.get_1(PaymentGatewayData.f_PROXYPORT.toString_0())
        if ((this.f_proxyPort == JNull)) {
            this.f_proxyPort := l_empty
        }
        this.f_proxyPath := l_hashMap.get_1(PaymentGatewayData.f_PROXYPATH.toString_0())
        if ((this.f_proxyPath == JNull)) {
            this.f_proxyPath := l_empty
        }
        this.f_proxyUserName := l_hashMap.get_1(PaymentGatewayData.f_PROXYUSERNAME.toString_0())
        if ((this.f_proxyUserName == JNull)) {
            this.f_proxyUserName := l_empty
        }
        this.f_proxyPassword := l_hashMap.get_1(PaymentGatewayData.f_PROXYPASSWORD.toString_0())
        if ((this.f_proxyPassword == JNull)) {
            this.f_proxyPassword := l_empty
        }
        this.f_proxyTimeout := l_hashMap.get_1(PaymentGatewayData.f_PROXYTIMEOUT.toString_0())
        if ((this.f_proxyTimeout == JNull)) {
            this.f_proxyTimeout := l_empty
        }
        this.f_special1 := l_hashMap.get_1(PaymentGatewayData.f_SPECIAL1.toString_0())
        if ((this.f_special1 == JNull)) {
            this.f_special1 := l_empty
        }
        this.f_special2 := l_hashMap.get_1(PaymentGatewayData.f_SPECIAL2.toString_0())
        if ((this.f_special2 == JNull)) {
            this.f_special2 := l_empty
        }
        this.f_special3 := l_hashMap.get_1(PaymentGatewayData.f_SPECIAL3.toString_0())
        if ((this.f_special3 == JNull)) {
            this.f_special3 := l_empty
        }
        this.f_special4 := l_hashMap.get_1(PaymentGatewayData.f_SPECIAL4.toString_0())
        if ((this.f_special4 == JNull)) {
            this.f_special4 := l_empty
        }
        this.f_special5 := l_hashMap.get_1(PaymentGatewayData.f_SPECIAL5.toString_0())
        if ((this.f_special5 == JNull)) {
            this.f_special5 := l_empty
        }
        this.f_special6 := l_hashMap.get_1(PaymentGatewayData.f_SPECIAL6.toString_0())
        if ((this.f_special6 == JNull)) {
            this.f_special6 := l_empty
        }
        this.f_special7 := l_hashMap.get_1(PaymentGatewayData.f_SPECIAL7.toString_0())
        if ((this.f_special7 == JNull)) {
            this.f_special7 := l_empty
        }
        this.f_special8 := l_hashMap.get_1(PaymentGatewayData.f_SPECIAL8.toString_0())
        if ((this.f_special8 == JNull)) {
            this.f_special8 := l_empty
        }
        this.f_special9 := l_hashMap.get_1(PaymentGatewayData.f_SPECIAL9.toString_0())
        if ((this.f_special9 == JNull)) {
            this.f_special9 := l_empty
        }
        this.f_lastModified := l_hashMap.get_1(EntryData.getInstance_0().f_LASTMODIFIED.toString_0())
        if ((this.f_lastModified == JNull)) {
            this.f_lastModified := l_empty
        }
        this.f_timeEntered := l_hashMap.get_1(EntryData.getInstance_0().f_TIMECREATED.toString_0())
        if ((this.f_timeEntered == JNull)) {
            this.f_timeEntered := l_empty
        }
    }
    getStoreName_0() {
        return this.f_storeName
    }
    getName_0() {
        return this.f_name
    }
    getEnable_0() {
        return this.f_enable
    }
    getPaymentMethod_0() {
        return this.f_paymentMethod
    }
    getMode_0() {
        return this.f_mode
    }
    getTestProtocol_0() {
        return this.f_testProtocol
    }
    getTestServer_0() {
        return this.f_testServer
    }
    getTestPort_0() {
        return this.f_testPort
    }
    getTestPath_0() {
        return this.f_testPath
    }
    getServerProtocol_0() {
        return this.f_serverProtocol
    }
    getServer_0() {
        return this.f_server
    }
    getServerPort_0() {
        return this.f_serverPort
    }
    getServerPath_0() {
        return this.f_serverPath
    }
    getUserName_0() {
        return this.f_userName
    }
    getPassword_0() {
        return this.f_password
    }
    getProxyProtocol_0() {
        return this.f_proxyProtocol
    }
    getProxyServer_0() {
        return this.f_proxyServer
    }
    getProxyPath_0() {
        return this.f_proxyPath
    }
    getProxyPort_0() {
        return this.f_proxyPort
    }
    getProxyUserName_0() {
        return this.f_proxyUserName
    }
    getProxyPassword_0() {
        return this.f_proxyPassword
    }
    getTimeout_0() {
        return this.f_timeout
    }
    getProxyTimeout_0() {
        return this.f_proxyTimeout
    }
    getSpecial1_0() {
        return this.f_special1
    }
    getSpecial2_0() {
        return this.f_special2
    }
    getSpecial3_0() {
        return this.f_special3
    }
    getSpecial4_0() {
        return this.f_special4
    }
    getSpecial5_0() {
        return this.f_special5
    }
    getSpecial6_0() {
        return this.f_special6
    }
    getSpecial7_0() {
        return this.f_special7
    }
    getSpecial8_0() {
        return this.f_special8
    }
    getSpecial9_0() {
        return this.f_special9
    }
    getLastModified_0() {
        return this.f_lastModified
    }
    getTimeEntered_0() {
        return this.f_timeEntered
    }
    setEnable_1(l_value) {
        this.f_enable := l_value
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
    }
    setName_1(l_value) {
        this.f_name := l_value
    }
    setPaymentMethod_1(l_value) {
        this.f_paymentMethod := l_value
    }
    setMode_1(l_value) {
        this.f_mode := l_value
    }
    setTestProtocol_1(l_value) {
        this.f_testProtocol := l_value
    }
    setTestServer_1(l_value) {
        this.f_testServer := l_value
    }
    setTestPort_1(l_value) {
        this.f_testPort := l_value
    }
    setTestPath_1(l_value) {
        this.f_testPath := l_value
    }
    setServerProtocol_1(l_value) {
        this.f_serverProtocol := l_value
    }
    setServer_1(l_value) {
        this.f_server := l_value
    }
    setServerPort_1(l_value) {
        this.f_serverPort := l_value
    }
    setServerPath_1(l_value) {
        this.f_serverPath := l_value
    }
    setTimeout_1(l_value) {
        this.f_timeout := l_value
    }
    setUserName_1(l_value) {
        this.f_userName := l_value
    }
    setPassword_1(l_value) {
        this.f_password := l_value
    }
    setProxyProtocol_1(l_value) {
        this.f_proxyProtocol := l_value
    }
    setProxyServer_1(l_value) {
        this.f_proxyServer := l_value
    }
    setProxyPort_1(l_value) {
        this.f_proxyPort := l_value
    }
    setProxyPath_1(l_value) {
        this.f_proxyPath := l_value
    }
    setProxyUserName_1(l_value) {
        this.f_proxyUserName := l_value
    }
    setProxyPassword_1(l_value) {
        this.f_proxyPassword := l_value
    }
    setProxyTimeout_1(l_value) {
        this.f_proxyTimeout := l_value
    }
    setSpecial1_1(l_value) {
        this.f_special1 := l_value
    }
    setSpecial2_1(l_value) {
        this.f_special2 := l_value
    }
    setSpecial3_1(l_value) {
        this.f_special3 := l_value
    }
    setSpecial4_1(l_value) {
        this.f_special4 := l_value
    }
    setSpecial5_1(l_value) {
        this.f_special5 := l_value
    }
    setSpecial6_1(l_value) {
        this.f_special6 := l_value
    }
    setSpecial7_1(l_value) {
        this.f_special7 := l_value
    }
    setSpecial8_1(l_value) {
        this.f_special8 := l_value
    }
    setSpecial9_1(l_value) {
        this.f_special9 := l_value
    }
    setLastModified_1(l_value) {
        this.f_lastModified := l_value
    }
    setTimeEntered_1(l_value) {
        this.f_timeEntered := l_value
    }
    toHashMap_0() {
        return this.toHashMap_1(true)
    }
    toHashMap_1(l_isEncrypted) {
        l_paymentGatewayHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_paymentGatewayHashMap.put_2(EntryData.getInstance_0().f_ENABLE, this.f_enable)
        l_paymentGatewayHashMap.put_2(StoreFrontData.getInstance_0().f_NAME.toString_0(), this.f_storeName)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_NAME.toString_0(), this.getName_0())
        l_paymentGatewayHashMap.put_2(PaymentData.f_METHOD.toString_0(), this.f_paymentMethod)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_MODE.toString_0(), this.f_mode)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_TESTPROTOCOL.toString_0(), this.f_testProtocol)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_TESTSERVER.toString_0(), this.f_testServer)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_TESTPORT.toString_0(), this.f_testPort)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_TESTPATH.toString_0(), this.f_testPath)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SERVERPROTOCOL.toString_0(), this.f_serverProtocol)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SERVER.toString_0(), this.f_server)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SERVERPORT.toString_0(), this.f_serverPort)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SERVERPATH.toString_0(), this.f_serverPath)
        if (l_isEncrypted) {
            l_superCrypt := SuperCrypt().jinit_SuperCrypt_1(PaymentGatewayData.f_CRYPTNUM)
            l_paymentGatewayHashMap.put_2(UserData.f_USERNAME.toString_0(), l_superCrypt.encrypt_1(this.f_userName))
            l_paymentGatewayHashMap.put_2(UserData.f_PASSWORD.toString_0(), l_superCrypt.encrypt_1(this.f_password))
        } else {
            l_paymentGatewayHashMap.put_2(UserData.f_USERNAME.toString_0(), this.f_userName)
            l_paymentGatewayHashMap.put_2(UserData.f_PASSWORD.toString_0(), this.f_password)
        }
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_TIMEOUT.toString_0(), this.f_timeout)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_PROXYPROTOCOL.toString_0(), this.f_proxyProtocol)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_PROXYSERVER.toString_0(), this.f_proxyServer)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_PROXYPORT.toString_0(), this.f_proxyPort)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_PROXYPATH.toString_0(), this.f_proxyPath)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_PROXYUSERNAME.toString_0(), this.f_proxyUserName)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_PROXYPASSWORD.toString_0(), this.f_proxyPassword)
        l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_PROXYTIMEOUT.toString_0(), this.f_proxyTimeout)
        if (l_isEncrypted) {
            l_superCrypt := SuperCrypt().jinit_SuperCrypt_1(PaymentGatewayData.f_CRYPTNUM)
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL1.toString_0(), l_superCrypt.encrypt_1(this.f_special1))
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL2.toString_0(), l_superCrypt.encrypt_1(this.f_special2))
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL3.toString_0(), l_superCrypt.encrypt_1(this.f_special3))
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL4.toString_0(), l_superCrypt.encrypt_1(this.f_special4))
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL5.toString_0(), l_superCrypt.encrypt_1(this.f_special5))
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL6.toString_0(), l_superCrypt.encrypt_1(this.f_special6))
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL7.toString_0(), l_superCrypt.encrypt_1(this.f_special7))
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL8.toString_0(), l_superCrypt.encrypt_1(this.f_special8))
        } else {
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL1.toString_0(), this.f_special1)
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL2.toString_0(), this.f_special2)
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL3.toString_0(), this.f_special3)
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL4.toString_0(), this.f_special4)
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL5.toString_0(), this.f_special5)
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL6.toString_0(), this.f_special6)
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL7.toString_0(), this.f_special7)
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL8.toString_0(), this.f_special8)
            l_paymentGatewayHashMap.put_2(PaymentGatewayData.f_SPECIAL9.toString_0(), this.f_special9)
        }
        l_paymentGatewayHashMap.put_2(EntryData.getInstance_0().f_LASTMODIFIED.toString_0(), this.f_lastModified)
        return l_paymentGatewayHashMap
    }
    toVector_0() {
        return this.toVector_1(true)
    }
    toVector_1(l_isEncrypted) {
        l_updateVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_updateVector.add_1(this.f_enable)
        l_updateVector.add_1(this.f_storeName)
        l_updateVector.add_1(this.getName_0())
        l_updateVector.add_1(this.f_paymentMethod)
        l_updateVector.add_1(this.f_mode)
        l_updateVector.add_1(this.f_testProtocol)
        l_updateVector.add_1(this.f_testServer)
        l_updateVector.add_1(this.f_testPort)
        l_updateVector.add_1(this.f_testPath)
        l_updateVector.add_1(this.f_serverProtocol)
        l_updateVector.add_1(this.f_server)
        l_updateVector.add_1(this.f_serverPort)
        l_updateVector.add_1(this.f_serverPath)
        if (l_isEncrypted) {
            l_superCrypt := SuperCrypt().jinit_SuperCrypt_1(PaymentGatewayData.f_CRYPTNUM)
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_userName))
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_password))
        } else {
            l_updateVector.add_1(this.f_userName)
            l_updateVector.add_1(this.f_password)
        }
        l_updateVector.add_1(this.f_timeout)
        l_updateVector.add_1(this.f_proxyProtocol)
        l_updateVector.add_1(this.f_proxyServer)
        l_updateVector.add_1(this.f_proxyPort)
        l_updateVector.add_1(this.f_proxyPath)
        l_updateVector.add_1(this.f_proxyUserName)
        l_updateVector.add_1(this.f_proxyPassword)
        l_updateVector.add_1(this.f_proxyTimeout)
        if (l_isEncrypted) {
            l_superCrypt := SuperCrypt().jinit_SuperCrypt_1(PaymentGatewayData.f_CRYPTNUM)
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_special1))
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_special2))
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_special3))
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_special4))
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_special5))
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_special6))
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_special7))
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_special8))
            l_updateVector.add_1(l_superCrypt.encrypt_1(this.f_special9))
        } else {
            l_updateVector.add_1(this.f_special1)
            l_updateVector.add_1(this.f_special2)
            l_updateVector.add_1(this.f_special3)
            l_updateVector.add_1(this.f_special4)
            l_updateVector.add_1(this.f_special5)
            l_updateVector.add_1(this.f_special6)
            l_updateVector.add_1(this.f_special7)
            l_updateVector.add_1(this.f_special8)
            l_updateVector.add_1(this.f_special9)
        }
        return l_updateVector
    }
    getKey_0() {
        return PaymentGatewayPrimaryKey().jinit_PaymentGatewayPrimaryKey_2(this.getStoreName_0(), this.getName_0())
    }
}


